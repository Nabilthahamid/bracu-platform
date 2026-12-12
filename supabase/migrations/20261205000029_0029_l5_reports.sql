-- 0029 (L5 Classroom): attendance, progress summaries, staff counts, end of term. Planned, not yet
-- approved by OCSAR (to confirm with OCSAR). Attendance and grades are student education records
-- (retention and who may see them: to confirm with a lawyer).
--
-- Attendance: a teacher or ta opens a session for some minutes. It has a 5-character code shown only to
-- the teacher. A student marks themself present with the code while it is open (ASSUMPTION: the code and
-- the short window are enough for a pilot; it does not prove the student is in the room). A teacher or
-- ta can set any status by hand. A closed session counts a student with no mark as absent.

create table public.attendance_sessions (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id),
  opened_by uuid not null references public.users (id),
  title varchar(120) not null,
  code varchar(5) not null,
  opened_at timestamptz not null default now(),
  closes_at timestamptz not null,
  closed_at timestamptz
);
create index attendance_sessions_class_idx on public.attendance_sessions (class_id, opened_at desc);

create table public.attendance_marks (
  session_id uuid not null references public.attendance_sessions (id),
  student_id uuid not null references public.users (id),
  status varchar(10) not null check (status in ('present', 'late', 'absent', 'excused')),
  marked_by uuid references public.users (id),  -- null: the student marked themself
  marked_at timestamptz not null default now(),
  primary key (session_id, student_id)
);
create index attendance_marks_student_idx on public.attendance_marks (student_id);

alter table public.attendance_sessions enable row level security;
alter table public.attendance_marks enable row level security;
revoke all on public.attendance_sessions, public.attendance_marks from anon, authenticated;
-- The code column is not granted: teachers read it through attendance_sessions_of, students never.
grant select (id, class_id, opened_by, title, opened_at, closes_at, closed_at) on public.attendance_sessions to authenticated;
grant select on public.attendance_marks to authenticated;

create policy attendance_sessions_select on public.attendance_sessions for select to authenticated
  using (public.is_class_member(class_id));
-- a student reads their own marks; a teacher or ta reads the class
create policy attendance_marks_select on public.attendance_marks for select to authenticated
  using (student_id = (select auth.uid())
         or public.is_class_writer((select s.class_id from public.attendance_sessions s where s.id = session_id)));

-- ------------------------------------------------------------------ helpers
create function public.l5_session(p_session uuid)
returns public.attendance_sessions
language plpgsql stable security definer set search_path = ''
as $$
declare s public.attendance_sessions%rowtype;
begin
  select * into s from public.attendance_sessions where id = p_session;
  if not found then perform public.forum_fail('not_found'); end if;
  return s;
end;
$$;

-- ------------------------------------------------------------------ attendance
create function public.open_attendance(p_class uuid, p_title text, p_minutes int default 10)
returns table (id uuid, code text)
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); c public.classes%rowtype; sid uuid; cd text;
begin
  c := public.class_writable(p_class);
  p_title := btrim(coalesce(p_title, ''));
  if char_length(p_title) not between 1 and 120 then perform public.forum_fail('invalid_title'); end if;
  if p_minutes is null or p_minutes not between 1 and 120 then perform public.forum_fail('invalid_minutes'); end if;
  if exists (select 1 from public.attendance_sessions s where s.class_id = p_class and s.closed_at is null and s.closes_at > now()) then
    perform public.forum_fail('already_open');
  end if;
  cd := left(public.class_new_join_code(), 5);
  insert into public.attendance_sessions (class_id, opened_by, title, code, closes_at)
    values (p_class, me, p_title, cd, now() + make_interval(mins => p_minutes)) returning attendance_sessions.id into sid;
  return query select sid, cd;
end;
$$;

create function public.close_attendance(p_session uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare s public.attendance_sessions%rowtype;
begin
  perform public.forum_member();
  s := public.l5_session(p_session);
  perform public.class_writable(s.class_id);
  update public.attendance_sessions set closed_at = coalesce(closed_at, now()) where id = p_session;
end;
$$;

-- A student marks themself present. Wrong code, closed session and non-members are refused.
create function public.mark_attendance(p_session uuid, p_code text)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); s public.attendance_sessions%rowtype;
begin
  s := public.l5_session(p_session);
  if not (public.is_class_member(s.class_id) and not public.is_class_writer(s.class_id)) then
    perform public.forum_fail('not_allowed');
  end if;
  if s.closed_at is not null or s.closes_at <= now() then perform public.forum_fail('not_open'); end if;
  if upper(btrim(coalesce(p_code, ''))) <> s.code then perform public.forum_fail('wrong_code'); end if;
  insert into public.attendance_marks (session_id, student_id, status, marked_by)
    values (p_session, me, 'present', null)
    on conflict (session_id, student_id) do nothing;
end;
$$;

-- A teacher or ta sets any student's status by hand.
create function public.set_attendance(p_session uuid, p_student uuid, p_status text)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); s public.attendance_sessions%rowtype;
begin
  s := public.l5_session(p_session);
  perform public.class_writable(s.class_id);
  if p_status not in ('present', 'late', 'absent', 'excused') then perform public.forum_fail('invalid_status'); end if;
  if not exists (select 1 from public.class_members m where m.class_id = s.class_id and m.user_id = p_student
                    and m.status = 'active' and m.role = 'student') then
    perform public.forum_fail('not_found');
  end if;
  insert into public.attendance_marks (session_id, student_id, status, marked_by)
    values (p_session, p_student, p_status, me)
    on conflict (session_id, student_id) do update set status = excluded.status, marked_by = me, marked_at = now();
  perform public.log_audit('attendance_set', 'attendance_session', p_session, jsonb_build_object('status', p_status));
end;
$$;

-- Sessions of a class for the teacher or ta; the code is shown only while the session is open.
create function public.attendance_sessions_of(p_class uuid)
returns table (id uuid, title text, opened_at timestamptz, closes_at timestamptz, is_open boolean, code text,
  present int, late int, excused int, absent int, total int)
language plpgsql stable security definer set search_path = ''
as $$
begin
  perform public.forum_member();
  if not public.is_class_writer(p_class) then perform public.forum_fail('not_allowed'); end if;
  return query
  with st as (select count(*)::int n from public.class_members m
               where m.class_id = p_class and m.status = 'active' and m.role = 'student')
  select s.id, s.title::text, s.opened_at, s.closes_at,
         (s.closed_at is null and s.closes_at > now()),
         case when s.closed_at is null and s.closes_at > now() then s.code::text end,
         (select count(*)::int from public.attendance_marks k where k.session_id = s.id and k.status = 'present'),
         (select count(*)::int from public.attendance_marks k where k.session_id = s.id and k.status = 'late'),
         (select count(*)::int from public.attendance_marks k where k.session_id = s.id and k.status = 'excused'),
         case when s.closed_at is null and s.closes_at > now() then 0
              else (select st.n from st) - (select count(*)::int from public.attendance_marks k
                      where k.session_id = s.id and k.status in ('present', 'late', 'excused')) end,
         (select st.n from st)
    from public.attendance_sessions s where s.class_id = p_class order by s.opened_at desc;
end;
$$;

-- One row per active student for a session (teacher or ta).
create function public.attendance_roster(p_session uuid)
returns table (student_id uuid, student_name text, status text)
language plpgsql stable security definer set search_path = ''
as $$
declare s public.attendance_sessions%rowtype;
begin
  perform public.forum_member();
  s := public.l5_session(p_session);
  if not public.is_class_writer(s.class_id) then perform public.forum_fail('not_allowed'); end if;
  return query
  select m.user_id, u.full_name::text,
         coalesce(k.status, case when s.closed_at is null and s.closes_at > now() then 'pending' else 'absent' end)::text
    from public.class_members m join public.users u on u.id = m.user_id
    left join public.attendance_marks k on k.session_id = p_session and k.student_id = m.user_id
   where m.class_id = s.class_id and m.status = 'active' and m.role = 'student'
   order by u.full_name;
end;
$$;

-- A student's own attendance for a class.
create function public.my_attendance(p_class uuid)
returns table (session_id uuid, title text, opened_at timestamptz, is_open boolean, status text)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  if not public.is_class_member(p_class) then perform public.forum_fail('not_allowed'); end if;
  return query
  select s.id, s.title::text, s.opened_at, (s.closed_at is null and s.closes_at > now()),
         coalesce(k.status, case when s.closed_at is null and s.closes_at > now() then 'pending' else 'absent' end)::text
    from public.attendance_sessions s
    left join public.attendance_marks k on k.session_id = s.id and k.student_id = me
   where s.class_id = p_class order by s.opened_at desc;
end;
$$;

-- ------------------------------------------------------------------ progress summaries
-- Published grades only. Internal; callers below decide who may ask.
create function public.l5_progress(p_class uuid, p_student uuid)
returns table (assignments_total int, submitted int, graded int, avg_percent numeric,
  sessions_total int, attended int, lessons_total int, lessons_done int, quiz_best_avg numeric)
language sql stable security definer set search_path = ''
as $$
  select
    (select count(*)::int from public.assignments a where a.class_id = p_class and a.deleted_at is null and a.status <> 'draft'),
    (select count(*)::int from public.assignments a join public.submissions s on s.assignment_id = a.id and s.student_id = p_student
       where a.class_id = p_class and a.deleted_at is null and a.status <> 'draft' and s.status <> 'returned'),
    (select count(*)::int from public.assignments a join public.submissions s on s.assignment_id = a.id and s.student_id = p_student
       join public.grades g on g.submission_id = s.id and g.is_published where a.class_id = p_class and a.deleted_at is null),
    (select round(avg(g.points / a.max_points * 100), 1) from public.assignments a
       join public.submissions s on s.assignment_id = a.id and s.student_id = p_student
       join public.grades g on g.submission_id = s.id and g.is_published
      where a.class_id = p_class and a.deleted_at is null and g.points is not null),
    (select count(*)::int from public.attendance_sessions x where x.class_id = p_class
       and (x.closed_at is not null or x.closes_at <= now())),
    (select count(*)::int from public.attendance_sessions x join public.attendance_marks k on k.session_id = x.id
      where x.class_id = p_class and k.student_id = p_student and k.status in ('present', 'late', 'excused')
        and (x.closed_at is not null or x.closes_at <= now())),
    (select count(*)::int from public.lessons l where l.class_id = p_class and l.is_published and l.deleted_at is null),
    (select count(*)::int from public.lessons l join public.lesson_progress lp on lp.lesson_id = l.id and lp.student_id = p_student
      where l.class_id = p_class and l.is_published and l.deleted_at is null),
    null::numeric;
$$;

create function public.my_summary(p_class uuid)
returns table (assignments_total int, submitted int, graded int, avg_percent numeric,
  sessions_total int, attended int, lessons_total int, lessons_done int)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  if not public.is_class_member(p_class) or public.is_class_writer(p_class) then perform public.forum_fail('not_allowed'); end if;
  return query select p.assignments_total, p.submitted, p.graded, p.avg_percent, p.sessions_total, p.attended,
                      p.lessons_total, p.lessons_done from public.l5_progress(p_class, me) p;
end;
$$;

create function public.student_progress(p_class uuid, p_student uuid)
returns table (assignments_total int, submitted int, graded int, avg_percent numeric,
  sessions_total int, attended int, lessons_total int, lessons_done int)
language plpgsql stable security definer set search_path = ''
as $$
begin
  perform public.forum_member();
  if not public.is_class_writer(p_class) then perform public.forum_fail('not_allowed'); end if;
  if not exists (select 1 from public.class_members m where m.class_id = p_class and m.user_id = p_student
                    and m.status = 'active' and m.role = 'student') then
    perform public.forum_fail('not_found');
  end if;
  return query select p.assignments_total, p.submitted, p.graded, p.avg_percent, p.sessions_total, p.attended,
                      p.lessons_total, p.lessons_done from public.l5_progress(p_class, p_student) p;
end;
$$;

-- One row per student for the teacher or ta.
create function public.class_summary(p_class uuid)
returns table (student_id uuid, student_name text, assignments_total int, submitted int, avg_percent numeric,
  sessions_total int, attended int, lessons_total int, lessons_done int)
language plpgsql stable security definer set search_path = ''
as $$
begin
  perform public.forum_member();
  if not public.is_class_writer(p_class) then perform public.forum_fail('not_allowed'); end if;
  return query
  select m.user_id, u.full_name::text, p.assignments_total, p.submitted, p.avg_percent, p.sessions_total, p.attended,
         p.lessons_total, p.lessons_done
    from public.class_members m join public.users u on u.id = m.user_id
    cross join lateral public.l5_progress(p_class, m.user_id) p
   where m.class_id = p_class and m.status = 'active' and m.role = 'student'
   order by u.full_name;
end;
$$;

-- ------------------------------------------------------------------ staff counts (counts only)
-- A number under 5 is returned as null so a count never points at one or two people.
create function public.l5_small(p_n bigint)
returns bigint
language sql immutable set search_path = ''
as $$ select case when p_n < 5 then null else p_n end; $$;

create function public.staff_counts()
returns table (metric text, value bigint)
language plpgsql stable security definer set search_path = ''
as $$
begin
  perform public.forum_member();
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  return query
  select 'classes_active'::text, public.l5_small((select count(*) from public.classes where status = 'active'))
  union all select 'classes_archived', public.l5_small((select count(*) from public.classes where status = 'archived'))
  union all select 'students_in_classes', public.l5_small((select count(distinct user_id) from public.class_members
                                                            where status = 'active' and role = 'student'))
  union all select 'teachers', public.l5_small((select count(distinct user_id) from public.class_members
                                                 where status = 'active' and role = 'teacher'))
  union all select 'assignments', public.l5_small((select count(*) from public.assignments where deleted_at is null and status <> 'draft'))
  union all select 'quizzes', public.l5_small((select count(*) from public.quizzes where status <> 'draft'))
  union all select 'attendance_sessions', public.l5_small((select count(*) from public.attendance_sessions));
end;
$$;

-- ------------------------------------------------------------------ end of term
-- Archives the class, stops queued reminders for it and queues a cleanup job. The cleanup job is
-- non-destructive: it only counts what is old; nothing is deleted without an OCSAR decision.
create function public.end_of_term(p_class uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare c public.classes%rowtype;
begin
  perform public.forum_member();
  select * into c from public.classes where id = p_class;
  if not found then perform public.forum_fail('not_found'); end if;
  if not (public.is_class_teacher(p_class) or public.is_staff()) then perform public.forum_fail('not_allowed'); end if;
  perform public.archive_class(p_class);
  update public.jobs set status = 'done'
   where status = 'queued'
     and type in ('assignment_due_24h', 'assignment_due_1h', 'exam_48h', 'exam_2h')
     and (payload ->> 'id')::uuid in (select a.id from public.assignments a where a.class_id = p_class
                                      union select e.id from public.exams e where e.class_id = p_class);
  update public.attendance_sessions set closed_at = coalesce(closed_at, now()) where class_id = p_class;
  perform public.enqueue_job('archive_cleanup', jsonb_build_object('class_id', p_class), now() + interval '1 day');
  perform public.log_audit('class_end_of_term', 'class', p_class, null);
end;
$$;

-- Worker for archive_cleanup. Non-destructive: it only writes an audit line with counts.
create function public.run_archive_cleanup()
returns int
language plpgsql security definer set search_path = ''
as $$
declare j record; n int := 0;
begin
  for j in select * from public.jobs where type = 'archive_cleanup' and status = 'queued' and run_at <= now()
            order by run_at limit 50 for update skip locked loop
    perform public.log_audit('archive_cleanup_checked', 'class', (j.payload ->> 'class_id')::uuid,
      jsonb_build_object('submissions', (select count(*) from public.submissions s join public.assignments a on a.id = s.assignment_id
                                          where a.class_id = (j.payload ->> 'class_id')::uuid)));
    update public.jobs set status = 'done' where id = j.id;
    n := n + 1;
  end loop;
  return n;
end;
$$;
select cron.schedule('archive-cleanup', '17 * * * *', 'select public.run_archive_cleanup()');

-- ------------------------------------------------------------------ grants
revoke all on function public.l5_session(uuid), public.l5_progress(uuid, uuid), public.l5_small(bigint),
  public.run_archive_cleanup() from public, anon, authenticated;
revoke all on function public.open_attendance(uuid, text, int), public.close_attendance(uuid),
  public.mark_attendance(uuid, text), public.set_attendance(uuid, uuid, text), public.attendance_sessions_of(uuid),
  public.attendance_roster(uuid), public.my_attendance(uuid), public.my_summary(uuid),
  public.student_progress(uuid, uuid), public.class_summary(uuid), public.staff_counts(), public.end_of_term(uuid)
  from public, anon;
grant execute on function public.open_attendance(uuid, text, int), public.close_attendance(uuid),
  public.mark_attendance(uuid, text), public.set_attendance(uuid, uuid, text), public.attendance_sessions_of(uuid),
  public.attendance_roster(uuid), public.my_attendance(uuid), public.my_summary(uuid),
  public.student_progress(uuid, uuid), public.class_summary(uuid), public.staff_counts(), public.end_of_term(uuid)
  to authenticated;
