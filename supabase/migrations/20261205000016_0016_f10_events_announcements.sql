-- 0016 (F10): events, announcements and the impact summary.
-- Clients never touch these tables. Everything goes through SECURITY DEFINER functions with an
-- empty search_path. Errors are plain keys: not_allowed, not_found, limit_reached, invalid_<field>.
-- Announcements are in-app notifications only (SMS is not in v1).

-- ------------------------------------------------------------------ tables
create table public.events (
  id uuid primary key default gen_random_uuid(),
  organizer_id uuid not null references public.users (id),
  title varchar(200) not null check (char_length(title) between 4 and 200),
  description text check (description is null or char_length(description) <= 4000),
  starts_at timestamptz not null,
  ends_at timestamptz not null check (ends_at > starts_at),
  venue varchar(200),
  city varchar(100),
  online_url varchar(500),
  capacity int check (capacity is null or capacity between 1 and 10000),
  cancelled_at timestamptz,
  created_at timestamptz not null default now()
);
create index events_starts_idx on public.events (starts_at);
create index events_organizer_idx on public.events (organizer_id);

create table public.event_registrations (
  id uuid primary key default gen_random_uuid(),
  event_id uuid not null references public.events (id) on delete cascade,
  user_id uuid not null references public.users (id),
  created_at timestamptz not null default now(),
  unique (event_id, user_id)
);
create index event_registrations_user_idx on public.event_registrations (user_id);

create table public.announcements (
  id uuid primary key default gen_random_uuid(),
  author_id uuid not null references public.users (id),
  title varchar(200) not null check (char_length(title) between 3 and 200),
  body text not null check (char_length(body) between 1 and 2000),
  expires_at timestamptz,
  created_at timestamptz not null default now()
);
create index announcements_created_idx on public.announcements (created_at desc);
create index announcements_author_idx on public.announcements (author_id);

alter table public.events enable row level security;
alter table public.event_registrations enable row level security;
alter table public.announcements enable row level security;
-- No grants for clients: nothing is readable or writable except through the functions below.
revoke all on public.events, public.event_registrations, public.announcements from anon, authenticated;
-- Staff may read the base tables (for support); nobody writes them directly.
grant select on public.events, public.event_registrations, public.announcements to authenticated;
create policy events_staff_select on public.events for select to authenticated using (public.is_staff());
create policy event_registrations_staff_select on public.event_registrations for select to authenticated using (public.is_staff());
create policy announcements_staff_select on public.announcements for select to authenticated using (public.is_staff());

-- ------------------------------------------------------------------ checks
create function public.event_check(p_title text, p_desc text, p_start timestamptz, p_end timestamptz,
  p_venue text, p_city text, p_url text, p_cap int, p_creating boolean)
returns void
language plpgsql stable set search_path = ''
as $$
begin
  if p_title is null or char_length(trim(p_title)) not between 4 and 200 then perform public.forum_fail('invalid_title'); end if;
  if p_desc is not null and char_length(p_desc) > 4000 then perform public.forum_fail('invalid_description'); end if;
  if p_start is null or p_end is null or p_end <= p_start then perform public.forum_fail('invalid_time'); end if;
  if p_creating and p_start < now() then perform public.forum_fail('invalid_time'); end if;
  if p_venue is not null and char_length(p_venue) > 200 then perform public.forum_fail('invalid_venue'); end if;
  if p_city is not null and char_length(p_city) > 100 then perform public.forum_fail('invalid_city'); end if;
  if p_url is not null and not public.opp_valid_url(p_url) then perform public.forum_fail('invalid_link'); end if;
  if p_cap is not null and p_cap not between 1 and 10000 then perform public.forum_fail('invalid_capacity'); end if;
end;
$$;
revoke all on function public.event_check(text, text, timestamptz, timestamptz, text, text, text, int, boolean)
  from public, anon, authenticated;

-- ------------------------------------------------------------------ staff: events
create function public.staff_create_event(p_title text, p_description text, p_starts timestamptz, p_ends timestamptz,
  p_venue text, p_city text, p_url text, p_capacity int)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := (select auth.uid()); eid uuid;
begin
  if me is null or not public.is_active_user() or not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  perform public.event_check(p_title, p_description, p_starts, p_ends, p_venue, p_city, p_url, p_capacity, true);
  insert into public.events (organizer_id, title, description, starts_at, ends_at, venue, city, online_url, capacity)
  values (me, trim(p_title), nullif(trim(p_description), ''), p_starts, p_ends, nullif(trim(p_venue), ''),
          nullif(trim(p_city), ''), nullif(trim(p_url), ''), p_capacity)
  returning id into eid;
  perform public.log_audit('event_create', 'event', eid, null);
  return eid;
end;
$$;

create function public.staff_update_event(p_id uuid, p_title text, p_description text, p_starts timestamptz,
  p_ends timestamptz, p_venue text, p_city text, p_url text, p_capacity int)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := (select auth.uid()); going int;
begin
  if me is null or not public.is_active_user() or not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  perform public.event_check(p_title, p_description, p_starts, p_ends, p_venue, p_city, p_url, p_capacity, false);
  if not exists (select 1 from public.events where id = p_id and cancelled_at is null) then perform public.forum_fail('not_found'); end if;
  select count(*) into going from public.event_registrations where event_id = p_id;
  if p_capacity is not null and p_capacity < going then perform public.forum_fail('invalid_capacity'); end if;
  update public.events set title = trim(p_title), description = nullif(trim(p_description), ''), starts_at = p_starts,
    ends_at = p_ends, venue = nullif(trim(p_venue), ''), city = nullif(trim(p_city), ''),
    online_url = nullif(trim(p_url), ''), capacity = p_capacity
  where id = p_id;
  perform public.log_audit('event_update', 'event', p_id, null);
end;
$$;

create function public.staff_cancel_event(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := (select auth.uid()); t text; r record;
begin
  if me is null or not public.is_active_user() or not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  update public.events set cancelled_at = now() where id = p_id and cancelled_at is null returning title into t;
  if not found then perform public.forum_fail('not_found'); end if;
  for r in select user_id from public.event_registrations where event_id = p_id loop
    perform public.notify_pref(r.user_id, 'event_cancelled', 'Event cancelled: ' || t, null, '/events');
  end loop;
  perform public.log_audit('event_cancel', 'event', p_id, null);
end;
$$;

-- ------------------------------------------------------------------ members: events
-- Upcoming (default) or past events. The online link is shown only to people who are going (and staff).
create function public.list_events(p_past boolean default false)
returns table (id uuid, title text, description text, starts_at timestamptz, ends_at timestamptz, venue text,
  city text, online_url text, capacity int, going int, am_going boolean, cancelled boolean)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := (select auth.uid());
begin
  if me is null or not public.is_active_user() then perform public.forum_fail('not_allowed'); end if;
  return query
    select e.id, e.title::text, e.description, e.starts_at, e.ends_at, e.venue::text, e.city::text,
           case when public.is_staff()
                  or exists (select 1 from public.event_registrations g where g.event_id = e.id and g.user_id = me)
                then e.online_url::text end,
           e.capacity,
           (select count(*)::int from public.event_registrations g where g.event_id = e.id),
           exists (select 1 from public.event_registrations g where g.event_id = e.id and g.user_id = me),
           e.cancelled_at is not null
      from public.events e
     where (case when p_past then e.ends_at < now() else e.ends_at >= now() end)
     order by case when p_past then null else e.starts_at end asc, e.starts_at desc
     limit 50;
end;
$$;

create function public.rsvp_event(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := (select auth.uid()); ev public.events%rowtype; going int;
begin
  if me is null or not public.is_active_user() then perform public.forum_fail('not_allowed'); end if;
  select * into ev from public.events where id = p_id for update;
  if not found or ev.cancelled_at is not null or ev.ends_at < now() then perform public.forum_fail('not_found'); end if;
  if exists (select 1 from public.event_registrations where event_id = p_id and user_id = me) then
    perform public.forum_fail('duplicate');
  end if;
  select count(*) into going from public.event_registrations where event_id = p_id;
  if ev.capacity is not null and going >= ev.capacity then perform public.forum_fail('limit_reached'); end if;
  insert into public.event_registrations (event_id, user_id) values (p_id, me);
end;
$$;

create function public.cancel_rsvp(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := (select auth.uid());
begin
  if me is null or not public.is_active_user() then perform public.forum_fail('not_allowed'); end if;
  delete from public.event_registrations where event_id = p_id and user_id = me;
  if not found then perform public.forum_fail('not_found'); end if;
end;
$$;

-- ------------------------------------------------------------------ announcements
create function public.staff_post_announcement(p_title text, p_body text, p_expires timestamptz default null)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := (select auth.uid()); aid uuid; r record;
begin
  if me is null or not public.is_active_user() or not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  if p_title is null or char_length(trim(p_title)) not between 3 and 200 then perform public.forum_fail('invalid_title'); end if;
  if p_body is null or char_length(trim(p_body)) not between 1 and 2000 then perform public.forum_fail('invalid_body'); end if;
  if p_expires is not null and p_expires <= now() then perform public.forum_fail('invalid_time'); end if;
  insert into public.announcements (author_id, title, body, expires_at)
  values (me, trim(p_title), trim(p_body), p_expires) returning id into aid;
  for r in select u.id from public.users u where u.status = 'active' and u.deleted_at is null loop
    perform public.notify_pref(r.id, 'announcement', trim(p_title), left(trim(p_body), 200), '/announcements');
  end loop;
  perform public.log_audit('announcement_post', 'announcement', aid, null);
  return aid;
end;
$$;

create function public.list_announcements()
returns table (id uuid, title text, body text, created_at timestamptz, expires_at timestamptz, author_name text)
language plpgsql stable security definer set search_path = ''
as $$
begin
  if (select auth.uid()) is null or not public.is_active_user() then perform public.forum_fail('not_allowed'); end if;
  return query
    select a.id, a.title::text, a.body, a.created_at, a.expires_at, u.full_name::text
      from public.announcements a join public.users u on u.id = a.author_id
     where a.expires_at is null or a.expires_at > now()
     order by a.created_at desc limit 50;
end;
$$;

create function public.staff_delete_announcement(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if (select auth.uid()) is null or not public.is_active_user() or not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  delete from public.announcements where id = p_id;
  if not found then perform public.forum_fail('not_found'); end if;
  perform public.log_audit('announcement_delete', 'announcement', p_id, null);
end;
$$;

-- ------------------------------------------------------------------ impact dashboard (staff only)
-- Totals only: no names, no per-person rows. Placements count only when verified.
-- ASSUMPTION: totals are shown as they are. A breakdown by batch, department or city (not built)
-- must hide any group smaller than 5, as the design document says.
create function public.impact_summary(p_days int default 30)
returns jsonb
language plpgsql stable security definer set search_path = ''
as $$
declare since timestamptz := now() - make_interval(days => greatest(1, least(coalesce(p_days, 30), 365)));
begin
  if (select auth.uid()) is null or not public.is_active_user() or not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  return jsonb_build_object(
    'days', greatest(1, least(coalesce(p_days, 30), 365)),
    'active_members', (select count(*) from public.users where status = 'active' and deleted_at is null),
    'new_members', (select count(*) from public.users where status = 'active' and deleted_at is null and created_at >= since),
    'verified_placements', (select count(*) from public.placements where is_verified),
    'verified_placements_period', (select count(*) from public.placements where is_verified and verified_at >= since),
    'open_opportunities', (select count(*) from public.opportunities
                            where moderation = 'approved' and closed_at is null
                              and (deadline_at is null or deadline_at > now())),
    'referrals_period', (select count(*) from public.referral_requests where created_at >= since),
    'referrals_by_status', coalesce((select jsonb_object_agg(s, n) from (
        select status::text as s, count(*) as n from public.referral_requests group by status) q), '{}'::jsonb),
    'questions_period', (select count(*) from public.questions where created_at >= since and deleted_at is null),
    'upcoming_events', (select count(*) from public.events where ends_at >= now() and cancelled_at is null),
    'rsvps_period', (select count(*) from public.event_registrations where created_at >= since)
  );
end;
$$;

-- ------------------------------------------------------------------ who may call what
revoke all on function
  public.staff_create_event(text, text, timestamptz, timestamptz, text, text, text, int),
  public.staff_update_event(uuid, text, text, timestamptz, timestamptz, text, text, text, int),
  public.staff_cancel_event(uuid), public.list_events(boolean), public.rsvp_event(uuid), public.cancel_rsvp(uuid),
  public.staff_post_announcement(text, text, timestamptz), public.list_announcements(),
  public.staff_delete_announcement(uuid), public.impact_summary(int)
  from public, anon;
grant execute on function
  public.staff_create_event(text, text, timestamptz, timestamptz, text, text, text, int),
  public.staff_update_event(uuid, text, text, timestamptz, timestamptz, text, text, text, int),
  public.staff_cancel_event(uuid), public.list_events(boolean), public.rsvp_event(uuid), public.cancel_rsvp(uuid),
  public.staff_post_announcement(text, text, timestamptz), public.list_announcements(),
  public.staff_delete_announcement(uuid), public.impact_summary(int)
  to authenticated;
