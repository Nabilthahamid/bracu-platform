-- 0017 (F7, changed by the owner): a student asks an alumnus for a meeting; either person can
-- send time offers; when one offer is accepted the meeting is scheduled. Replaces the slot-booking
-- idea in the first design (to confirm with OCSAR). Clients never write these tables: every move is
-- a SECURITY DEFINER function with an empty search_path. Error keys: not_allowed, not_found,
-- limit_reached, duplicate, invalid_<field>, invalid_transition.

create type public.meeting_status as enum ('requested', 'scheduled', 'completed', 'cancelled', 'declined');

create table public.meeting_requests (
  id uuid primary key default gen_random_uuid(),
  student_id uuid not null references public.users (id),
  alumni_id uuid not null references public.users (id),
  kind text not null check (kind in ('office_hour', 'mock_interview', 'other')),
  topic varchar(200) not null check (char_length(topic) between 4 and 200),
  message varchar(500),
  status public.meeting_status not null default 'requested',
  scheduled_at timestamptz,
  duration_min smallint check (duration_min is null or duration_min between 15 and 120),
  scheduled_note varchar(300),
  reminder_sent_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (student_id <> alumni_id)
);
create index meeting_requests_student_idx on public.meeting_requests (student_id, status);
create index meeting_requests_alumni_idx on public.meeting_requests (alumni_id, status);
create index meeting_requests_due_idx on public.meeting_requests (scheduled_at) where status = 'scheduled';

create table public.meeting_offers (
  id uuid primary key default gen_random_uuid(),
  meeting_id uuid not null references public.meeting_requests (id) on delete cascade,
  proposer_id uuid not null references public.users (id),
  starts_at timestamptz not null,
  duration_min smallint not null check (duration_min between 15 and 120),
  note varchar(300),
  status text not null default 'pending' check (status in ('pending', 'accepted', 'declined', 'withdrawn')),
  created_at timestamptz not null default now()
);
create index meeting_offers_meeting_idx on public.meeting_offers (meeting_id, status);
create index meeting_offers_proposer_idx on public.meeting_offers (proposer_id);

alter table public.meeting_requests enable row level security;
alter table public.meeting_offers enable row level security;
revoke all on public.meeting_requests, public.meeting_offers from anon, authenticated;
-- Participants may read their own rows; nobody writes them directly.
grant select on public.meeting_requests, public.meeting_offers to authenticated;
create policy meeting_requests_participant_select on public.meeting_requests for select to authenticated
  using (student_id = (select auth.uid()) or alumni_id = (select auth.uid()));
create policy meeting_offers_participant_select on public.meeting_offers for select to authenticated
  using (exists (select 1 from public.meeting_requests m
                  where m.id = meeting_id
                    and (m.student_id = (select auth.uid()) or m.alumni_id = (select auth.uid()))));

-- ------------------------------------------------------------------ helpers (not callable by clients)
-- Does this person already have a scheduled meeting that overlaps this time?
create function public.meeting_overlap(p_user uuid, p_start timestamptz, p_minutes int, p_exclude uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.meeting_requests m
     where m.status = 'scheduled' and m.id <> coalesce(p_exclude, '00000000-0000-0000-0000-000000000000'::uuid)
       and (m.student_id = p_user or m.alumni_id = p_user)
       and tstzrange(m.scheduled_at, m.scheduled_at + make_interval(mins => m.duration_min))
        && tstzrange(p_start, p_start + make_interval(mins => p_minutes)));
$$;

-- Validates and stores one offer. At most 3 pending offers per person per meeting.
create function public.meeting_add_offer(p_meeting uuid, p_proposer uuid, p_start timestamptz, p_minutes int, p_note text)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare oid uuid;
begin
  if p_start is null or p_start < now() + interval '15 minutes' or p_start > now() + interval '60 days' then
    perform public.forum_fail('invalid_time');
  end if;
  if p_minutes is null or p_minutes not between 15 and 120 then perform public.forum_fail('invalid_duration'); end if;
  if p_note is not null and char_length(p_note) > 300 then perform public.forum_fail('invalid_note'); end if;
  if (select count(*) from public.meeting_offers
       where meeting_id = p_meeting and proposer_id = p_proposer and status = 'pending') >= 3 then
    perform public.forum_fail('limit_reached');
  end if;
  insert into public.meeting_offers (meeting_id, proposer_id, starts_at, duration_min, note)
  values (p_meeting, p_proposer, p_start, p_minutes, nullif(trim(p_note), ''))
  returning id into oid;
  return oid;
end;
$$;
revoke all on function public.meeting_overlap(uuid, timestamptz, int, uuid),
  public.meeting_add_offer(uuid, uuid, timestamptz, int, text) from public, anon, authenticated;

-- ------------------------------------------------------------------ who can be asked
create function public.meeting_candidates()
returns table (user_id uuid, full_name varchar, headline varchar, topics text[])
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  if not public.user_has_role(me, 'student') then perform public.forum_fail('not_allowed'); end if;
  return query
    select u.id, u.full_name, p.headline, a.topics
      from public.alumni_open_to a
      join public.users u on u.id = a.user_id and u.status = 'active' and u.deleted_at is null
      left join public.profiles p on p.user_id = u.id
     where a.office_hours and u.id <> me and public.user_has_role(u.id, 'alumni')
     order by u.full_name;
end;
$$;

-- ------------------------------------------------------------------ request
-- p_times: optional JSON array (up to 3) of {"starts_at": "...", "duration_min": 30, "note": "..."}.
create function public.request_meeting(p_alumni uuid, p_kind text, p_topic text, p_message text, p_times jsonb default null)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); mid uuid; t jsonb; n int := 0;
begin
  if not public.user_has_role(me, 'student') then perform public.forum_fail('not_allowed'); end if;
  if p_kind is null or p_kind not in ('office_hour', 'mock_interview', 'other') then perform public.forum_fail('invalid_kind'); end if;
  if p_topic is null or char_length(trim(p_topic)) not between 4 and 200 then perform public.forum_fail('invalid_topic'); end if;
  if p_message is not null and char_length(p_message) > 500 then perform public.forum_fail('invalid_message'); end if;
  if p_times is not null and (jsonb_typeof(p_times) <> 'array' or jsonb_array_length(p_times) > 3) then
    perform public.forum_fail('invalid_time');
  end if;
  if p_alumni is null or p_alumni = me or not exists (
       select 1 from public.alumni_open_to a join public.users u on u.id = a.user_id
        where a.user_id = p_alumni and a.office_hours and u.status = 'active' and u.deleted_at is null
          and public.user_has_role(p_alumni, 'alumni')) then
    perform public.forum_fail('invalid_candidate');
  end if;
  if exists (select 1 from public.meeting_requests
              where student_id = me and alumni_id = p_alumni and status in ('requested', 'scheduled')) then
    perform public.forum_fail('duplicate');
  end if;
  if (select count(*) from public.meeting_requests where student_id = me and status in ('requested', 'scheduled')) >= 3 then
    perform public.forum_fail('limit_reached');
  end if;
  insert into public.meeting_requests (student_id, alumni_id, kind, topic, message)
  values (me, p_alumni, p_kind, trim(p_topic), nullif(trim(p_message), '')) returning id into mid;
  for t in select * from jsonb_array_elements(coalesce(p_times, '[]'::jsonb)) loop
    perform public.meeting_add_offer(mid, me, (t ->> 'starts_at')::timestamptz,
      coalesce((t ->> 'duration_min')::int, 30), t ->> 'note');
    n := n + 1;
  end loop;
  perform public.notify_pref(p_alumni, 'meeting_request', 'New meeting request',
    left(trim(p_topic), 200), '/meetings');
  return mid;
end;
$$;

-- ------------------------------------------------------------------ offers
create function public.propose_time(p_meeting uuid, p_starts timestamptz, p_minutes int, p_note text default null)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); m public.meeting_requests%rowtype; oid uuid; other uuid;
begin
  select * into m from public.meeting_requests where id = p_meeting for update;
  if not found or me not in (m.student_id, m.alumni_id) then perform public.forum_fail('not_found'); end if;
  if m.status not in ('requested', 'scheduled') then perform public.forum_fail('invalid_transition'); end if;
  oid := public.meeting_add_offer(p_meeting, me, p_starts, p_minutes, p_note);
  other := case when me = m.student_id then m.alumni_id else m.student_id end;
  perform public.notify_pref(other, 'meeting_offer', 'New time offered for your meeting', left(m.topic, 200), '/meetings');
  return oid;
end;
$$;

create function public.withdraw_offer(p_offer uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  update public.meeting_offers set status = 'withdrawn'
   where id = p_offer and proposer_id = me and status = 'pending';
  if not found then perform public.forum_fail('not_found'); end if;
end;
$$;

create function public.decline_offer(p_offer uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); o public.meeting_offers%rowtype; m public.meeting_requests%rowtype;
begin
  select * into o from public.meeting_offers where id = p_offer for update;
  if not found then perform public.forum_fail('not_found'); end if;
  select * into m from public.meeting_requests where id = o.meeting_id;
  if me not in (m.student_id, m.alumni_id) or o.proposer_id = me then perform public.forum_fail('not_found'); end if;
  if o.status <> 'pending' then perform public.forum_fail('invalid_transition'); end if;
  update public.meeting_offers set status = 'declined' where id = p_offer;
  perform public.notify_pref(o.proposer_id, 'meeting_offer', 'A time you offered was declined', left(m.topic, 200), '/meetings');
end;
$$;

-- The other person accepts one offer: the meeting is scheduled and the other offers are closed.
create function public.accept_offer(p_offer uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); o public.meeting_offers%rowtype; m public.meeting_requests%rowtype;
begin
  select * into o from public.meeting_offers where id = p_offer for update;
  if not found then perform public.forum_fail('not_found'); end if;
  select * into m from public.meeting_requests where id = o.meeting_id for update;
  if me not in (m.student_id, m.alumni_id) or o.proposer_id = me then perform public.forum_fail('not_found'); end if;
  if o.status <> 'pending' or m.status not in ('requested', 'scheduled') then perform public.forum_fail('invalid_transition'); end if;
  if o.starts_at < now() + interval '10 minutes' then perform public.forum_fail('invalid_time'); end if;
  if public.meeting_overlap(m.student_id, o.starts_at, o.duration_min, m.id)
     or public.meeting_overlap(m.alumni_id, o.starts_at, o.duration_min, m.id) then
    perform public.forum_fail('invalid_overlap');
  end if;
  update public.meeting_offers set status = 'accepted' where id = p_offer;
  update public.meeting_offers set status = 'declined'
   where meeting_id = m.id and id <> p_offer and status = 'pending';
  update public.meeting_requests
     set status = 'scheduled', scheduled_at = o.starts_at, duration_min = o.duration_min,
         scheduled_note = o.note, reminder_sent_at = null, updated_at = now()
   where id = m.id;
  perform public.notify_pref(o.proposer_id, 'meeting_scheduled', 'Your meeting is scheduled', left(m.topic, 200), '/meetings');
end;
$$;

-- ------------------------------------------------------------------ status moves
create function public.decline_meeting(p_meeting uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); m public.meeting_requests%rowtype;
begin
  select * into m from public.meeting_requests where id = p_meeting for update;
  if not found or m.alumni_id <> me then perform public.forum_fail('not_found'); end if;
  if m.status <> 'requested' then perform public.forum_fail('invalid_transition'); end if;
  update public.meeting_requests set status = 'declined', updated_at = now() where id = m.id;
  update public.meeting_offers set status = 'withdrawn' where meeting_id = m.id and status = 'pending';
  perform public.notify_pref(m.student_id, 'meeting_declined', 'Your meeting request was declined', left(m.topic, 200), '/meetings');
end;
$$;

create function public.cancel_meeting(p_meeting uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); m public.meeting_requests%rowtype; other uuid;
begin
  select * into m from public.meeting_requests where id = p_meeting for update;
  if not found or me not in (m.student_id, m.alumni_id) then perform public.forum_fail('not_found'); end if;
  if m.status not in ('requested', 'scheduled') then perform public.forum_fail('invalid_transition'); end if;
  update public.meeting_requests set status = 'cancelled', updated_at = now() where id = m.id;
  update public.meeting_offers set status = 'withdrawn' where meeting_id = m.id and status = 'pending';
  other := case when me = m.student_id then m.alumni_id else m.student_id end;
  perform public.notify_pref(other, 'meeting_cancelled', 'A meeting was cancelled', left(m.topic, 200), '/meetings');
end;
$$;

create function public.complete_meeting(p_meeting uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); m public.meeting_requests%rowtype;
begin
  select * into m from public.meeting_requests where id = p_meeting for update;
  if not found or me not in (m.student_id, m.alumni_id) then perform public.forum_fail('not_found'); end if;
  if m.status <> 'scheduled' or m.scheduled_at > now() then perform public.forum_fail('invalid_transition'); end if;
  update public.meeting_requests set status = 'completed', updated_at = now() where id = m.id;
end;
$$;

-- ------------------------------------------------------------------ my meetings
create function public.my_meetings()
returns table (id uuid, my_role text, other_id uuid, other_name varchar, kind text, topic varchar, message varchar,
  status text, scheduled_at timestamptz, duration_min smallint, scheduled_note varchar, created_at timestamptz,
  offers jsonb)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  return query
    select m.id, case when m.student_id = me then 'student' else 'alumni' end,
           u.id, u.full_name, m.kind, m.topic, m.message, m.status::text, m.scheduled_at, m.duration_min,
           m.scheduled_note, m.created_at,
           coalesce((select jsonb_agg(jsonb_build_object(
                       'id', o.id, 'mine', o.proposer_id = me, 'starts_at', o.starts_at,
                       'duration_min', o.duration_min, 'note', o.note, 'status', o.status)
                     order by o.starts_at)
                       from public.meeting_offers o where o.meeting_id = m.id), '[]'::jsonb)
      from public.meeting_requests m
      join public.users u on u.id = case when m.student_id = me then m.alumni_id else m.student_id end
     where me in (m.student_id, m.alumni_id)
     order by case m.status when 'scheduled' then 0 when 'requested' then 1 else 2 end,
              coalesce(m.scheduled_at, m.created_at) desc
     limit 100;
end;
$$;

revoke all on function
  public.meeting_candidates(), public.request_meeting(uuid, text, text, text, jsonb),
  public.propose_time(uuid, timestamptz, int, text), public.withdraw_offer(uuid), public.decline_offer(uuid),
  public.accept_offer(uuid), public.decline_meeting(uuid), public.cancel_meeting(uuid),
  public.complete_meeting(uuid), public.my_meetings() from public, anon;
grant execute on function
  public.meeting_candidates(), public.request_meeting(uuid, text, text, text, jsonb),
  public.propose_time(uuid, timestamptz, int, text), public.withdraw_offer(uuid), public.decline_offer(uuid),
  public.accept_offer(uuid), public.decline_meeting(uuid), public.cancel_meeting(uuid),
  public.complete_meeting(uuid), public.my_meetings() to authenticated;
