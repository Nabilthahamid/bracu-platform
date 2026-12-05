-- 0018 (F7): the one-hour reminder, and the email queue behind it.
-- A scheduled job runs every minute. A meeting that starts within the next hour and has not been
-- reminded gets ONE in-app notification and ONE queued email for each of the two people, and is
-- marked (reminder_sent_at), so nobody is reminded twice. Rescheduling clears the mark.
-- Emails are sent by the small worker in services/mailer, which reads this queue.
-- Reminder emails go to the account email. Whether this needs a separate consent is a point
-- to confirm with a lawyer; each person can switch them off (set_reminder_email).

alter table public.outbound_messages
  add column created_at timestamptz not null default now(),
  add column attempts smallint not null default 0,
  add column claimed_at timestamptz,
  add column last_error text;
create index outbound_messages_queue_idx on public.outbound_messages (status, created_at) where channel = 'email';
create index outbound_messages_user_idx on public.outbound_messages (user_id);

-- ------------------------------------------------------------------ email preference
create function public.get_reminder_email()
returns boolean
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  return not exists (select 1 from public.notification_preferences
                      where user_id = me and type = 'meeting_reminder' and channel = 'email' and enabled = false);
end;
$$;

create function public.set_reminder_email(p_enabled boolean)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  insert into public.notification_preferences (user_id, type, channel, enabled)
  values (me, 'meeting_reminder', 'email', coalesce(p_enabled, true))
  on conflict (user_id, type, channel) do update set enabled = excluded.enabled;
end;
$$;

-- ------------------------------------------------------------------ the reminder job
create function public.send_meeting_reminders()
returns int
language plpgsql security definer set search_path = ''
as $$
declare
  m record; n int := 0; who uuid; other_name text; when_text text;
begin
  for m in
    select r.id, r.student_id, r.alumni_id, r.topic, r.scheduled_at, r.duration_min, r.scheduled_note
      from public.meeting_requests r
     where r.status = 'scheduled' and r.reminder_sent_at is null
       and r.scheduled_at > now() and r.scheduled_at <= now() + interval '1 hour'
       for update skip locked
  loop
    update public.meeting_requests set reminder_sent_at = now() where id = m.id;
    when_text := to_char(m.scheduled_at at time zone 'Asia/Dhaka', 'Dy DD Mon YYYY, HH12:MI AM') || ' (Dhaka time)';
    foreach who in array array[m.student_id, m.alumni_id] loop
      select u.full_name into other_name from public.users u
       where u.id = case when who = m.student_id then m.alumni_id else m.student_id end;
      perform public.notify_pref(who, 'meeting_reminder', 'Your meeting starts in about 1 hour',
        left(m.topic || ' with ' || coalesce(other_name, 'a member') || ', ' || when_text, 500), '/meetings');
      if not exists (select 1 from public.notification_preferences
                      where user_id = who and type = 'meeting_reminder' and channel = 'email' and enabled = false) then
        insert into public.outbound_messages (user_id, channel, template_key, payload)
        values (who, 'email', 'meeting_reminder', jsonb_build_object(
          'topic', m.topic, 'other_name', other_name, 'starts_at', m.scheduled_at,
          'duration_min', m.duration_min, 'note', m.scheduled_note));
      end if;
    end loop;
    n := n + 1;
  end loop;
  return n;
end;
$$;

-- ------------------------------------------------------------------ queue functions for the mail worker
-- A queued email is handed to one worker (skip locked); a claim older than 10 minutes is retried.
create function public.claim_outbound_emails(p_limit int default 20)
returns table (out_id uuid, out_to text, out_template text, out_payload jsonb)
language plpgsql security definer set search_path = ''
as $$
begin
  update public.outbound_messages set status = 'queued'
   where channel = 'email' and status = 'sending' and claimed_at < now() - interval '10 minutes';
  return query
    with c as (
      select om.id from public.outbound_messages om
       where om.channel = 'email' and om.status = 'queued' and om.attempts < 5
       order by om.created_at limit greatest(1, least(coalesce(p_limit, 20), 100))
       for update skip locked)
    update public.outbound_messages om
       set status = 'sending', attempts = om.attempts + 1, claimed_at = now()
      from c
     where om.id = c.id
    returning om.id, (select u.email::text from public.users u where u.id = om.user_id), om.template_key::text, om.payload;
end;
$$;

create function public.mark_outbound(p_id uuid, p_ok boolean, p_error text default null)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  update public.outbound_messages
     set status = case when p_ok then 'sent' when attempts >= 5 then 'failed' else 'queued' end,
         sent_at = case when p_ok then now() else sent_at end,
         last_error = case when p_ok then null else left(p_error, 500) end
   where id = p_id and status = 'sending';
end;
$$;

revoke all on function public.send_meeting_reminders(), public.claim_outbound_emails(int),
  public.mark_outbound(uuid, boolean, text) from public, anon, authenticated;
grant execute on function public.claim_outbound_emails(int), public.mark_outbound(uuid, boolean, text) to service_role;
revoke all on function public.get_reminder_email(), public.set_reminder_email(boolean) from public, anon;
grant execute on function public.get_reminder_email(), public.set_reminder_email(boolean) to authenticated;

-- ------------------------------------------------------------------ the schedule: every minute
create extension if not exists pg_cron with schema pg_catalog;
select cron.schedule('meeting-reminders', '* * * * *', 'select public.send_meeting_reminders()');
