-- 0019 (F7): reminders are in-app notifications only. The email queue and its helpers are removed.
select cron.unschedule('meeting-reminders');
drop function if exists public.claim_outbound_emails(int);
drop function if exists public.mark_outbound(uuid, boolean, text);
drop function if exists public.get_reminder_email();
drop function if exists public.set_reminder_email(boolean);

create or replace function public.send_meeting_reminders()
returns int
language plpgsql security definer set search_path = ''
as $$
declare
  m record; n int := 0; who uuid; other_name text; when_text text;
begin
  for m in
    select r.id, r.student_id, r.alumni_id, r.topic, r.scheduled_at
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
    end loop;
    n := n + 1;
  end loop;
  return n;
end;
$$;
revoke all on function public.send_meeting_reminders() from public, anon, authenticated;

select cron.schedule('meeting-reminders', '* * * * *', 'select public.send_meeting_reminders()');
