-- 0033 (F2 mentor matching, SQL version): a student saves up to 3 goals, sees alumni ranked by a plain
-- score, and asks one for mentoring; the alumnus accepts or declines. No AI: the score is computed here
-- and every reason is shown to both sides. A later AI step could re-rank the same candidates (to confirm
-- with OCSAR). Clients never write these tables: every move is a SECURITY DEFINER function with an empty
-- search_path. Error keys: not_allowed, not_found, limit_reached, duplicate, invalid_<field>,
-- invalid_candidate, invalid_transition, mentor_full.
--
-- Candidate = active alumni, mentoring switched on, profile not private, below their max_mentees.
-- ASSUMPTION score = 0.55 topic words found in the mentor's profile + 0.20 same department
-- + 0.10 batch closeness + 0.15 free mentee spots. ASSUMPTION limits: 3 active goals, 3 open or
-- accepted mentors per student.

create type public.match_status as enum ('requested', 'accepted', 'declined', 'cancelled', 'ended');

create table public.user_goals (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users (id),
  goal_type varchar(30) not null
    check (goal_type in ('ms_abroad', 'software_job', 'research', 'fintech', 'startup', 'other')),
  target_text varchar(255) not null check (char_length(target_text) between 3 and 255),
  target_date date,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);
create index user_goals_user_idx on public.user_goals (user_id, is_active);

create table public.mentor_matches (
  id uuid primary key default gen_random_uuid(),
  student_id uuid not null references public.users (id),
  mentor_id uuid not null references public.users (id),
  goal_id uuid references public.user_goals (id),
  fit_score numeric(5, 4),
  reasons jsonb not null default '[]'::jsonb,
  request_message varchar(500),
  status public.match_status not null default 'requested',
  created_at timestamptz not null default now(),
  responded_at timestamptz,
  updated_at timestamptz not null default now(),
  check (student_id <> mentor_id)
);
create unique index mentor_matches_one_open_idx on public.mentor_matches (student_id, mentor_id)
  where status in ('requested', 'accepted');
create index mentor_matches_student_idx on public.mentor_matches (student_id, status);
create index mentor_matches_mentor_idx on public.mentor_matches (mentor_id, status);

alter table public.user_goals enable row level security;
alter table public.mentor_matches enable row level security;
revoke all on public.user_goals, public.mentor_matches from anon, authenticated;
grant select on public.user_goals, public.mentor_matches to authenticated;
create policy user_goals_own_select on public.user_goals for select to authenticated
  using (user_id = (select auth.uid()));
create policy mentor_matches_participant_select on public.mentor_matches for select to authenticated
  using (student_id = (select auth.uid()) or mentor_id = (select auth.uid()));

-- ------------------------------------------------------------------ helpers (not callable by clients)
-- Can this person be asked for mentoring right now?
create function public.f2_mentor_ok(p_mentor uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.users u
      join public.alumni_open_to o on o.user_id = u.id
      left join public.profiles p on p.user_id = u.id
     where u.id = p_mentor and u.status = 'active' and u.deleted_at is null
       and public.user_has_role(u.id, 'alumni') and coalesce(o.mentoring, false)
       and coalesce(p.visibility::text, 'bracu_only') <> 'private'
       and (select count(*) from public.mentor_matches m
             where m.mentor_id = u.id and m.status = 'accepted') < coalesce(o.max_mentees, 3));
$$;

-- The plain score and the reasons for one student, mentor and goal.
create function public.f2_score(p_student uuid, p_mentor uuid, p_goal uuid)
returns table (score numeric, reasons jsonb)
language plpgsql stable security definer set search_path = ''
as $$
declare
  g record; sp record; mp record;
  stop text[] := array['the','and','for','with','job','get','to','in','of','my','on','at','as','is','be','or','an'];
  tokens text[]; mtext text; w text; hit text[] := array[]::text[];
  topic_part numeric; dept_part numeric := 0; batch_part numeric := 0; cap_part numeric := 0;
  mx int; acc int; diff int; r jsonb := '[]'::jsonb;
begin
  select goal_type, target_text into g from public.user_goals where id = p_goal and user_id = p_student;
  select coalesce(array_agg(distinct x), '{}') into tokens from (
    select t as x from regexp_split_to_table(lower(coalesce(g.target_text, '')), '[^a-z0-9+#]+') t
     where char_length(t) >= 2 and t <> all (stop)
    union
    select unnest(case g.goal_type
      when 'ms_abroad' then array['ms','masters','graduate','phd','abroad','scholarship','admission']
      when 'software_job' then array['software','engineer','developer','backend','frontend','programming']
      when 'research' then array['research','phd','paper','lab','publication']
      when 'fintech' then array['fintech','finance','banking','payments']
      when 'startup' then array['startup','founder','entrepreneur','product']
      else array[]::text[] end)) q;

  select concat_ws(' ', p.headline, array_to_string(o.topics, ' '),
           (select string_agg(s.name, ' ') from public.user_skills us join public.skills s on s.id = us.skill_id
             where us.user_id = p_mentor),
           (select string_agg(we.title, ' ') from public.work_entries we where we.user_id = p_mentor),
           (select string_agg(ee.field, ' ') from public.education_entries ee where ee.user_id = p_mentor))
    into mtext
    from public.alumni_open_to o left join public.profiles p on p.user_id = o.user_id
   where o.user_id = p_mentor;
  mtext := lower(coalesce(mtext, ''));
  foreach w in array tokens loop
    if mtext ~ ('(^|[^a-z0-9])' || regexp_replace(w, '([^a-z0-9])', '\\\1', 'g') || '($|[^a-z0-9])') then
      hit := hit || w;
    end if;
  end loop;
  topic_part := least(1, coalesce(array_length(hit, 1), 0) / 3.0);

  select department_id, batch_year into sp from public.profiles where user_id = p_student;
  select department_id, batch_year into mp from public.profiles where user_id = p_mentor;
  if sp.department_id is not null and sp.department_id = mp.department_id then dept_part := 1; end if;
  if sp.batch_year is not null and mp.batch_year is not null then
    diff := abs(sp.batch_year - mp.batch_year);
    batch_part := greatest(0, 1 - diff / 10.0);
  end if;
  select coalesce(o.max_mentees, 3), (select count(*) from public.mentor_matches m
                                       where m.mentor_id = p_mentor and m.status = 'accepted')
    into mx, acc from public.alumni_open_to o where o.user_id = p_mentor;
  if mx > 0 then cap_part := greatest(0, (mx - acc)::numeric / mx); end if;

  if array_length(hit, 1) > 0 then
    r := r || to_jsonb('Works on: ' || array_to_string(hit[1:3], ', '));
  end if;
  if dept_part = 1 then r := r || to_jsonb('Same department as you'::text); end if;
  if batch_part >= 0.5 and diff is not null then
    r := r || to_jsonb('Batch ' || mp.batch_year || ', close to yours'::text);
  end if;
  if mx - acc > 0 then
    r := r || to_jsonb((mx - acc)::text || ' open mentee spot' || case when mx - acc = 1 then '' else 's' end);
  end if;
  return query select round(0.55 * topic_part + 0.20 * dept_part + 0.10 * batch_part + 0.15 * cap_part, 4), r;
end;
$$;
revoke all on function public.f2_mentor_ok(uuid), public.f2_score(uuid, uuid, uuid)
  from public, anon, authenticated;

-- ------------------------------------------------------------------ goals
create function public.f2_save_goal(p_type text, p_text text, p_date date default null)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); gid uuid;
begin
  if not public.user_has_role(me, 'student') then perform public.forum_fail('not_allowed'); end if;
  if p_type is null or p_type not in ('ms_abroad','software_job','research','fintech','startup','other') then
    perform public.forum_fail('invalid_type');
  end if;
  if p_text is null or char_length(trim(p_text)) not between 3 and 255 then perform public.forum_fail('invalid_text'); end if;
  if p_date is not null and (p_date < current_date or p_date > current_date + interval '10 years') then
    perform public.forum_fail('invalid_date');
  end if;
  if (select count(*) from public.user_goals where user_id = me and is_active) >= 3 then
    perform public.forum_fail('limit_reached');
  end if;
  insert into public.user_goals (user_id, goal_type, target_text, target_date)
  values (me, p_type, trim(p_text), p_date) returning id into gid;
  return gid;
end;
$$;

create function public.f2_remove_goal(p_goal uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  update public.user_goals set is_active = false where id = p_goal and user_id = me and is_active;
  if not found then perform public.forum_fail('not_found'); end if;
end;
$$;

create function public.f2_my_goals()
returns table (id uuid, goal_type varchar, target_text varchar, target_date date, created_at timestamptz)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  return query select g.id, g.goal_type, g.target_text, g.target_date, g.created_at
    from public.user_goals g where g.user_id = me and g.is_active order by g.created_at desc;
end;
$$;

-- ------------------------------------------------------------------ suggestions
create function public.f2_suggest_mentors(p_goal uuid)
returns table (mentor_id uuid, full_name varchar, headline varchar, batch_year smallint,
  score numeric, reasons jsonb, match_id uuid, match_status text)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  if not public.user_has_role(me, 'student') then perform public.forum_fail('not_allowed'); end if;
  if not exists (select 1 from public.user_goals g where g.id = p_goal and g.user_id = me and g.is_active) then
    perform public.forum_fail('not_found');
  end if;
  return query
    select u.id, u.full_name, p.headline, p.batch_year, s.score, s.reasons, m.id, m.status::text
      from public.alumni_open_to o
      join public.users u on u.id = o.user_id
      left join public.profiles p on p.user_id = u.id
      cross join lateral public.f2_score(me, u.id, p_goal) s
      left join lateral (select x.id, x.status from public.mentor_matches x
                          where x.student_id = me and x.mentor_id = u.id and x.status in ('requested', 'accepted')
                          limit 1) m on true
     where u.id <> me and public.f2_mentor_ok(u.id)
     order by s.score desc, u.full_name
     limit 20;
end;
$$;

-- ------------------------------------------------------------------ request, answer, cancel
create function public.f2_request_mentor(p_mentor uuid, p_goal uuid, p_message text default null)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); mid uuid; sc record; gtext text;
begin
  if not public.user_has_role(me, 'student') then perform public.forum_fail('not_allowed'); end if;
  if p_message is not null and char_length(p_message) > 500 then perform public.forum_fail('invalid_message'); end if;
  select g.target_text into gtext from public.user_goals g where g.id = p_goal and g.user_id = me and g.is_active;
  if not found then perform public.forum_fail('not_found'); end if;
  if p_mentor is null or p_mentor = me or not public.f2_mentor_ok(p_mentor) then
    perform public.forum_fail('invalid_candidate');
  end if;
  if exists (select 1 from public.mentor_matches
              where student_id = me and mentor_id = p_mentor and status in ('requested', 'accepted')) then
    perform public.forum_fail('duplicate');
  end if;
  if (select count(*) from public.mentor_matches
       where student_id = me and status in ('requested', 'accepted')) >= 3 then
    perform public.forum_fail('limit_reached');
  end if;
  select * into sc from public.f2_score(me, p_mentor, p_goal);
  insert into public.mentor_matches (student_id, mentor_id, goal_id, fit_score, reasons, request_message)
  values (me, p_mentor, p_goal, sc.score, sc.reasons, nullif(trim(p_message), '')) returning id into mid;
  perform public.notify_pref(p_mentor, 'mentor_request', 'New mentoring request', left(gtext, 200), '/mentors');
  return mid;
end;
$$;

create function public.f2_respond(p_match uuid, p_accept boolean)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); m public.mentor_matches%rowtype; mx int;
begin
  perform 1 from public.alumni_open_to where user_id = me for update;
  select * into m from public.mentor_matches where id = p_match and mentor_id = me for update;
  if not found then perform public.forum_fail('not_found'); end if;
  if m.status <> 'requested' then perform public.forum_fail('invalid_transition'); end if;
  if p_accept is null then perform public.forum_fail('invalid_answer'); end if;
  if p_accept then
    select coalesce(max_mentees, 3) into mx from public.alumni_open_to where user_id = me;
    if (select count(*) from public.mentor_matches where mentor_id = me and status = 'accepted') >= coalesce(mx, 3) then
      perform public.forum_fail('mentor_full');
    end if;
  end if;
  update public.mentor_matches
     set status = case when p_accept then 'accepted'::public.match_status else 'declined'::public.match_status end,
         responded_at = now(), updated_at = now()
   where id = m.id;
  perform public.notify_pref(m.student_id,
    case when p_accept then 'mentor_accepted' else 'mentor_declined' end,
    case when p_accept then 'A mentor accepted your request' else 'A mentor could not take your request' end,
    'Open Mentors to see the answer.', '/mentors');
end;
$$;

-- The student withdraws a request, or either side ends an accepted mentoring.
create function public.f2_cancel(p_match uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); m public.mentor_matches%rowtype; other uuid;
begin
  select * into m from public.mentor_matches where id = p_match for update;
  if not found or me not in (m.student_id, m.mentor_id) then perform public.forum_fail('not_found'); end if;
  if m.status = 'requested' and me = m.student_id then
    update public.mentor_matches set status = 'cancelled', updated_at = now() where id = m.id;
  elsif m.status = 'accepted' then
    update public.mentor_matches set status = 'ended', updated_at = now() where id = m.id;
    other := case when me = m.student_id then m.mentor_id else m.student_id end;
    perform public.notify_pref(other, 'mentor_ended', 'A mentoring ended', 'Open Mentors for details.', '/mentors');
  else
    perform public.forum_fail('invalid_transition');
  end if;
end;
$$;

-- ------------------------------------------------------------------ my matches
create function public.f2_my_matches()
returns table (id uuid, my_role text, other_id uuid, other_name varchar, other_headline varchar,
  goal_type varchar, goal_text varchar, score numeric, reasons jsonb, message varchar,
  status text, created_at timestamptz, responded_at timestamptz)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  return query
    select m.id, case when m.student_id = me then 'student' else 'mentor' end,
           u.id, u.full_name, p.headline, g.goal_type, g.target_text, m.fit_score, m.reasons,
           m.request_message, m.status::text, m.created_at, m.responded_at
      from public.mentor_matches m
      join public.users u on u.id = case when m.student_id = me then m.mentor_id else m.student_id end
      left join public.profiles p on p.user_id = u.id
      left join public.user_goals g on g.id = m.goal_id
     where me in (m.student_id, m.mentor_id)
     order by case m.status when 'requested' then 0 when 'accepted' then 1 else 2 end, m.created_at desc
     limit 100;
end;
$$;

-- A mentor's own numbers: how many spots, how many taken.
create function public.f2_mentor_summary()
returns table (mentoring boolean, max_mentees int, accepted int, pending int)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  return query
    select coalesce(o.mentoring, false), coalesce(o.max_mentees, 3)::int,
           (select count(*)::int from public.mentor_matches m where m.mentor_id = me and m.status = 'accepted'),
           (select count(*)::int from public.mentor_matches m where m.mentor_id = me and m.status = 'requested')
      from (select 1) x left join public.alumni_open_to o on o.user_id = me;
end;
$$;

revoke all on function
  public.f2_save_goal(text, text, date), public.f2_remove_goal(uuid), public.f2_my_goals(),
  public.f2_suggest_mentors(uuid), public.f2_request_mentor(uuid, uuid, text),
  public.f2_respond(uuid, boolean), public.f2_cancel(uuid), public.f2_my_matches(),
  public.f2_mentor_summary() from public, anon;
grant execute on function
  public.f2_save_goal(text, text, date), public.f2_remove_goal(uuid), public.f2_my_goals(),
  public.f2_suggest_mentors(uuid), public.f2_request_mentor(uuid, uuid, text),
  public.f2_respond(uuid, boolean), public.f2_cancel(uuid), public.f2_my_matches(),
  public.f2_mentor_summary() to authenticated;
