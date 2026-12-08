-- 0025 (L2 Classroom): every write to assignments, submissions, grades and exams. SECURITY DEFINER,
-- empty search_path, server clock only (now()). Errors are plain keys through public.forum_fail:
-- not_allowed, not_found, class_archived, closed, late_not_allowed, already_submitted, already_graded,
-- invalid_<field>.

-- ------------------------------------------------------------------ internal helpers
create function public.assignment_writable(p_id uuid)
returns public.assignments
language plpgsql stable security definer set search_path = ''
as $$
declare a public.assignments%rowtype; c public.classes%rowtype;
begin
  perform public.forum_member();
  select * into a from public.assignments where id = p_id and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(a.class_id);
  return a;
end;
$$;

create function public.l2_schedule(p_type text, p_id uuid, p_at timestamptz)
returns void
language sql security definer set search_path = ''
as $$
  insert into public.jobs (type, payload, run_at) select p_type, jsonb_build_object('id', p_id), p_at where p_at > now();
$$;

create function public.l2_cancel_jobs(p_types text[], p_id uuid)
returns void
language sql security definer set search_path = ''
as $$
  delete from public.jobs where type = any (p_types) and status = 'queued' and payload ->> 'id' = p_id::text;
$$;

create function public.l2_schedule_assignment(p_id uuid, p_due timestamptz)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  perform public.l2_cancel_jobs(array['assignment_due_24h', 'assignment_due_1h'], p_id);
  perform public.l2_schedule('assignment_due_24h', p_id, p_due - interval '24 hours');
  perform public.l2_schedule('assignment_due_1h', p_id, p_due - interval '1 hour');
end;
$$;

create function public.l2_schedule_exam(p_id uuid, p_at timestamptz)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  perform public.l2_cancel_jobs(array['exam_48h', 'exam_2h'], p_id);
  perform public.l2_schedule('exam_48h', p_id, p_at - interval '48 hours');
  perform public.l2_schedule('exam_2h', p_id, p_at - interval '2 hours');
end;
$$;

-- rubric: [{"label": "...", "max_points": 5}, ...]. Optional; when present the sum must equal max_points.
create function public.l2_set_rubric(p_assignment uuid, p_rubric jsonb, p_max numeric)
returns void
language plpgsql security definer set search_path = ''
as $$
declare item jsonb; total numeric := 0; n smallint := 0;
begin
  delete from public.assignment_rubric_items where assignment_id = p_assignment;
  if p_rubric is null or jsonb_typeof(p_rubric) <> 'array' or jsonb_array_length(p_rubric) = 0 then return; end if;
  if jsonb_array_length(p_rubric) > 20 then perform public.forum_fail('invalid_rubric'); end if;
  for item in select * from jsonb_array_elements(p_rubric) loop
    if coalesce(btrim(item ->> 'label'), '') = '' or char_length(item ->> 'label') > 200
       or coalesce((item ->> 'max_points')::numeric, 0) <= 0 then
      perform public.forum_fail('invalid_rubric');
    end if;
    insert into public.assignment_rubric_items (assignment_id, label, max_points, sort_order)
      values (p_assignment, btrim(item ->> 'label'), (item ->> 'max_points')::numeric, n);
    total := total + (item ->> 'max_points')::numeric; n := n + 1;
  end loop;
  if total <> p_max then perform public.forum_fail('invalid_rubric'); end if;
end;
$$;

create function public.l2_check_assignment(p_title text, p_instructions text, p_due timestamptz, p_max numeric,
  p_kind text, p_penalty int)
returns void
language plpgsql stable security definer set search_path = ''
as $$
begin
  if p_title is null or char_length(btrim(p_title)) not between 1 and 200 then perform public.forum_fail('invalid_title'); end if;
  if char_length(coalesce(p_instructions, '')) > 6000 then perform public.forum_fail('invalid_instructions'); end if;
  if p_due is null then perform public.forum_fail('invalid_due'); end if;
  if p_max is null or p_max <= 0 or p_max > 9999 then perform public.forum_fail('invalid_max_points'); end if;
  if p_kind not in ('text', 'file', 'both') then perform public.forum_fail('invalid_kind'); end if;
  if p_penalty is null or p_penalty not between 0 and 100 then perform public.forum_fail('invalid_penalty'); end if;
end;
$$;

revoke all on function public.assignment_writable(uuid), public.l2_schedule(text, uuid, timestamptz),
  public.l2_cancel_jobs(text[], uuid), public.l2_schedule_assignment(uuid, timestamptz),
  public.l2_schedule_exam(uuid, timestamptz), public.l2_set_rubric(uuid, jsonb, numeric),
  public.l2_check_assignment(text, text, timestamptz, numeric, text, int) from public, anon, authenticated;

-- ------------------------------------------------------------------ assignments
create function public.create_assignment(
  p_class uuid, p_title text, p_instructions text, p_due_at timestamptz, p_max_points numeric,
  p_kind text default 'text', p_allow_late boolean default false, p_late_penalty int default 0,
  p_allow_resubmit boolean default false, p_rubric jsonb default null)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); c public.classes%rowtype; aid uuid;
begin
  c := public.class_writable(p_class);
  perform public.l2_check_assignment(p_title, p_instructions, p_due_at, p_max_points, p_kind, p_late_penalty);
  insert into public.assignments (class_id, author_id, title, instructions, due_at, max_points, allow_late,
      late_penalty_percent, allow_resubmit, kind)
    values (p_class, me, btrim(p_title), coalesce(p_instructions, ''), p_due_at, p_max_points,
      coalesce(p_allow_late, false), p_late_penalty, coalesce(p_allow_resubmit, false), p_kind)
    returning id into aid;
  perform public.l2_set_rubric(aid, p_rubric, p_max_points);
  return aid;
end;
$$;

-- A published due date can only move later, and students are told. Once anything is graded the
-- points and rubric are locked.
create function public.update_assignment(
  p_id uuid, p_title text, p_instructions text, p_due_at timestamptz, p_max_points numeric,
  p_kind text default 'text', p_allow_late boolean default false, p_late_penalty int default 0,
  p_allow_resubmit boolean default false, p_rubric jsonb default null)
returns void
language plpgsql security definer set search_path = ''
as $$
declare a public.assignments%rowtype; graded boolean;
begin
  a := public.assignment_writable(p_id);
  perform public.l2_check_assignment(p_title, p_instructions, p_due_at, p_max_points, p_kind, p_late_penalty);
  if a.status = 'closed' then perform public.forum_fail('closed'); end if;
  if a.status = 'published' and p_due_at < a.due_at then perform public.forum_fail('invalid_due'); end if;
  select exists (select 1 from public.grades g join public.submissions s on s.id = g.submission_id
                  where s.assignment_id = p_id) into graded;
  if graded and (p_max_points <> a.max_points or p_rubric is not null) then perform public.forum_fail('invalid_max_points'); end if;
  update public.assignments set title = btrim(p_title), instructions = coalesce(p_instructions, ''), due_at = p_due_at,
      max_points = p_max_points, kind = p_kind, allow_late = coalesce(p_allow_late, false),
      late_penalty_percent = p_late_penalty, allow_resubmit = coalesce(p_allow_resubmit, false)
    where id = p_id;
  if not graded and (p_rubric is not null or p_max_points <> a.max_points) then
    perform public.l2_set_rubric(p_id, p_rubric, p_max_points);
  end if;
  if a.status = 'published' and p_due_at <> a.due_at then
    perform public.l2_schedule_assignment(p_id, p_due_at);
    perform public.class_notify_students(a.class_id, 'assignment_due_changed', left(btrim(p_title), 200),
      'The due date moved later.', '/classes/' || a.class_id || '/assignments/' || p_id);
  end if;
end;
$$;

create function public.publish_assignment(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare a public.assignments%rowtype;
begin
  a := public.assignment_writable(p_id);
  if a.status <> 'draft' then perform public.forum_fail('invalid_status'); end if;
  if a.due_at <= now() then perform public.forum_fail('invalid_due'); end if;
  update public.assignments set status = 'published', published_at = now() where id = p_id;
  perform public.l2_schedule_assignment(p_id, a.due_at);
  perform public.class_notify_students(a.class_id, 'assignment_new', left(a.title, 200), null,
    '/classes/' || a.class_id || '/assignments/' || p_id);
end;
$$;

create function public.close_assignment(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare a public.assignments%rowtype;
begin
  a := public.assignment_writable(p_id);
  if a.status <> 'published' then perform public.forum_fail('invalid_status'); end if;
  update public.assignments set status = 'closed' where id = p_id;
  perform public.l2_cancel_jobs(array['assignment_due_24h', 'assignment_due_1h'], p_id);
end;
$$;

create function public.delete_assignment(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare a public.assignments%rowtype;
begin
  a := public.assignment_writable(p_id);
  update public.assignments set deleted_at = now() where id = p_id;
  perform public.l2_cancel_jobs(array['assignment_due_24h', 'assignment_due_1h'], p_id);
end;
$$;

-- ------------------------------------------------------------------ student files
create function public.register_submission_file(p_key text)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); meta jsonb; mime text; size bigint; fid uuid;
begin
  if not exists (select 1 from public.class_members m where m.user_id = me and m.status = 'active' and m.role = 'student') then
    perform public.forum_fail('not_allowed');
  end if;
  if p_key is null or split_part(p_key, '/', 1) <> me::text then perform public.forum_fail('invalid_file'); end if;
  select o.metadata into meta from storage.objects o where o.bucket_id = 'class-files' and o.name = p_key;
  if not found then perform public.forum_fail('invalid_file'); end if;
  mime := meta ->> 'mimetype'; size := (meta ->> 'size')::bigint;
  if mime not in ('application/pdf', 'image/png', 'image/jpeg', 'application/zip',
                  'application/vnd.openxmlformats-officedocument.wordprocessingml.document')
     or size is null or size > 20971520 then
    perform public.forum_fail('invalid_file');
  end if;
  insert into public.files (owner_id, bucket, storage_key, mime_type, size_bytes, scan_status)
    values (me, 'class-files', p_key, mime, size, 'pending') returning id into fid;
  return fid;
end;
$$;

-- ------------------------------------------------------------------ submit
-- On time or late is decided here from due_at and the server clock, never from the phone.
create function public.submit_assignment(p_assignment uuid, p_body text default null, p_file_ids uuid[] default '{}')
returns table (r_submission_id uuid, r_status text, r_submitted_at timestamptz, r_version int)
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); a public.assignments%rowtype; s public.submissions%rowtype;
        st text; sid uuid; fid uuid; nfiles int; has_body boolean;
begin
  select * into a from public.assignments x where x.id = p_assignment and x.deleted_at is null and x.status <> 'draft';
  if not found then perform public.forum_fail('not_found'); end if;
  if not exists (select 1 from public.class_members m where m.class_id = a.class_id and m.user_id = me
                  and m.status = 'active' and m.role = 'student') then
    perform public.forum_fail('not_allowed');
  end if;
  if (select k.status from public.classes k where k.id = a.class_id) <> 'active' then perform public.forum_fail('class_archived'); end if;
  if a.status <> 'published' then perform public.forum_fail('closed'); end if;

  p_file_ids := coalesce(p_file_ids, '{}');
  nfiles := coalesce(array_length(p_file_ids, 1), 0);
  has_body := nullif(btrim(coalesce(p_body, '')), '') is not null;
  if char_length(coalesce(p_body, '')) > 10000 then perform public.forum_fail('invalid_body'); end if;
  if nfiles > 5 or nfiles <> (select count(distinct x) from unnest(p_file_ids) x) then perform public.forum_fail('invalid_file'); end if;
  if (a.kind = 'text' and (nfiles > 0 or not has_body))
     or (a.kind = 'file' and (nfiles = 0 or has_body))
     or (a.kind = 'both' and nfiles = 0 and not has_body) then
    perform public.forum_fail('invalid_submission');
  end if;
  foreach fid in array p_file_ids loop
    if not exists (select 1 from public.files f where f.id = fid and f.owner_id = me and f.bucket = 'class-files'
         and f.mime_type in ('application/pdf', 'image/png', 'image/jpeg', 'application/zip',
              'application/vnd.openxmlformats-officedocument.wordprocessingml.document')
         and f.size_bytes <= 20971520)
       or exists (select 1 from public.submission_files sf join public.submissions o on o.id = sf.submission_id
                   where sf.file_id = fid and o.student_id <> me) then
      perform public.forum_fail('invalid_file');
    end if;
  end loop;

  select * into s from public.submissions x where x.assignment_id = p_assignment and x.student_id = me for update;
  if found and not (a.allow_resubmit or s.status = 'returned') then perform public.forum_fail('already_submitted'); end if;
  if found and s.status <> 'returned' and exists (select 1 from public.grades g where g.submission_id = s.id) then
    perform public.forum_fail('already_graded');
  end if;
  if now() > a.due_at then
    if not a.allow_late and not (found and s.status = 'returned') then perform public.forum_fail('late_not_allowed'); end if;
    st := 'late';
  else
    st := 'submitted';
  end if;

  if found then
    insert into public.submission_history (submission_id, version, body, status, submitted_at, file_ids)
      values (s.id, s.version, s.body, s.status, s.submitted_at,
              coalesce((select array_agg(sf.file_id) from public.submission_files sf where sf.submission_id = s.id), '{}'));
    delete from public.submission_files where submission_id = s.id;
    update public.submissions set body = nullif(btrim(coalesce(p_body, '')), ''), status = st, submitted_at = now(),
        version = s.version + 1, return_note = null where id = s.id;
    update public.grades set is_published = false, published_at = null where submission_id = s.id;
    sid := s.id;
  else
    insert into public.submissions (assignment_id, student_id, body, status, submitted_at, version)
      values (p_assignment, me, nullif(btrim(coalesce(p_body, '')), ''), st, now(), 1) returning id into sid;
  end if;
  foreach fid in array p_file_ids loop
    insert into public.submission_files (submission_id, file_id) values (sid, fid);
  end loop;
  return query select x.id, x.status::text, x.submitted_at, x.version::int from public.submissions x where x.id = sid;
end;
$$;

-- ------------------------------------------------------------------ grading
-- The ONLY function that writes grades. Manual grading and (in L4) an accepted AI draft both use it.
create function public.grade_submission(
  p_submission uuid, p_points numeric, p_feedback text default null, p_rubric_scores jsonb default null,
  p_apply_penalty boolean default false)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); s public.submissions%rowtype; a public.assignments%rowtype;
        g public.grades%rowtype; pts numeric; gid uuid; c public.classes%rowtype;
begin
  select * into s from public.submissions where id = p_submission;
  if not found then perform public.forum_fail('not_found'); end if;
  select * into a from public.assignments where id = s.assignment_id and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(a.class_id);
  if p_points is null or p_points < 0 or p_points > a.max_points then perform public.forum_fail('invalid_points'); end if;
  if char_length(coalesce(p_feedback, '')) > 3000 then perform public.forum_fail('invalid_feedback'); end if;
  if p_rubric_scores is not null and jsonb_typeof(p_rubric_scores) <> 'array' then perform public.forum_fail('invalid_rubric_scores'); end if;
  pts := p_points;
  if coalesce(p_apply_penalty, false) and s.status = 'late' then
    pts := round(p_points * (100 - a.late_penalty_percent) / 100.0, 2);
  end if;
  select * into g from public.grades where submission_id = p_submission for update;
  if found then
    update public.grades set points = pts, feedback = nullif(btrim(coalesce(p_feedback, '')), ''), rubric_scores = p_rubric_scores,
        graded_by = me, graded_at = now() where id = g.id returning id into gid;
    perform public.log_audit('grade_changed', 'grade', gid,
      jsonb_build_object('submission_id', p_submission, 'old_points', g.points, 'new_points', pts));
  else
    insert into public.grades (submission_id, points, feedback, rubric_scores, graded_by)
      values (p_submission, pts, nullif(btrim(coalesce(p_feedback, '')), ''), p_rubric_scores, me) returning id into gid;
    perform public.log_audit('grade_set', 'grade', gid,
      jsonb_build_object('submission_id', p_submission, 'old_points', null, 'new_points', pts));
  end if;
  return gid;
end;
$$;

-- Makes every graded, unpublished grade of an assignment visible. The notice carries no points.
create function public.publish_grades(p_assignment uuid)
returns int
language plpgsql security definer set search_path = ''
as $$
declare a public.assignments%rowtype; r record; n int := 0;
begin
  a := public.assignment_writable(p_assignment);
  if not public.is_class_teacher(a.class_id) then perform public.forum_fail('not_allowed'); end if;
  for r in
    with u as (
      update public.grades g set is_published = true, published_at = now()
        from public.submissions s
       where g.submission_id = s.id and s.assignment_id = p_assignment and not g.is_published
      returning s.student_id as sid)
    select sid from u
  loop
    n := n + 1;
    perform public.notify_pref(r.sid, 'grade_published', 'A grade is ready: ' || left(a.title, 150), null,
      '/classes/' || a.class_id || '/assignments/' || p_assignment);
  end loop;
  perform public.log_audit('grades_published', 'assignment', p_assignment, jsonb_build_object('count', n));
  return n;
end;
$$;

create function public.return_submission(p_submission uuid, p_note text default null)
returns void
language plpgsql security definer set search_path = ''
as $$
declare s public.submissions%rowtype; a public.assignments%rowtype;
begin
  perform public.forum_member();
  select * into s from public.submissions where id = p_submission;
  if not found then perform public.forum_fail('not_found'); end if;
  a := public.assignment_writable(s.assignment_id);
  p_note := nullif(btrim(coalesce(p_note, '')), '');
  if p_note is not null and char_length(p_note) > 500 then perform public.forum_fail('invalid_note'); end if;
  update public.submissions set status = 'returned', return_note = p_note where id = p_submission;
  perform public.notify_pref(s.student_id, 'submission_returned', 'Please redo: ' || left(a.title, 150), p_note,
    '/classes/' || a.class_id || '/assignments/' || a.id);
end;
$$;

-- ------------------------------------------------------------------ reading
-- The teacher's list: every active student, with or without a submission.
create function public.assignment_submissions(p_assignment uuid)
returns table (student_id uuid, student_name text, submission_id uuid, sub_status text, submitted_at timestamptz,
  version int, body text, points numeric, feedback text, is_published boolean)
language plpgsql stable security definer set search_path = ''
as $$
declare a public.assignments%rowtype;
begin
  perform public.forum_member();
  select * into a from public.assignments x where x.id = p_assignment and x.deleted_at is null;
  if not found or not public.is_class_writer(a.class_id) then perform public.forum_fail('not_allowed'); end if;
  return query
  select m.user_id, u.full_name::text, s.id, coalesce(s.status, 'missing')::text, s.submitted_at, s.version::int, s.body::text,
         g.points, g.feedback::text, coalesce(g.is_published, false)
    from public.class_members m
    join public.users u on u.id = m.user_id
    left join public.submissions s on s.assignment_id = p_assignment and s.student_id = m.user_id
    left join public.grades g on g.submission_id = s.id
   where m.class_id = a.class_id and m.status = 'active' and m.role = 'student'
   order by u.full_name;
end;
$$;

-- The student's own submission, with the grade only when it is published.
create function public.my_submission(p_assignment uuid)
returns table (submission_id uuid, sub_status text, submitted_at timestamptz, version int, body text, return_note text,
  points numeric, feedback text, rubric_scores jsonb, grade_published boolean)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  return query
  select s.id, s.status::text, s.submitted_at, s.version::int, s.body::text, s.return_note::text,
         case when g.is_published then g.points end, case when g.is_published then g.feedback::text end,
         case when g.is_published then g.rubric_scores end, coalesce(g.is_published, false)
    from public.submissions s left join public.grades g on g.submission_id = s.id
   where s.assignment_id = p_assignment and s.student_id = me;
end;
$$;

-- Files of a submission. The owner sees their own; a teacher or ta sees only files scanned clean.
create function public.submission_files_of(p_submission uuid)
returns table (file_id uuid, file_name text, mime_type text, size_bytes bigint, scan_status text)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); owner uuid; writer boolean;
begin
  select s.student_id into owner from public.submissions s where s.id = p_submission;
  if not found then perform public.forum_fail('not_found'); end if;
  writer := public.is_class_writer(public.submission_class_id(p_submission));
  if owner <> me and not writer then perform public.forum_fail('not_allowed'); end if;
  return query
  select f.id, regexp_replace(f.storage_key, '^.*/', '')::text, f.mime_type::text, f.size_bytes, f.scan_status::text
    from public.submission_files sf join public.files f on f.id = sf.file_id
   where sf.submission_id = p_submission and (owner = me or f.scan_status = 'clean');
end;
$$;

create function public.submission_file_key(p_submission uuid, p_file uuid)
returns text
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); k text; owner uuid;
begin
  select s.student_id into owner from public.submissions s where s.id = p_submission;
  if not found then perform public.forum_fail('not_found'); end if;
  select f.storage_key into k from public.submission_files sf join public.files f on f.id = sf.file_id
   where sf.submission_id = p_submission and sf.file_id = p_file
     and (owner = me or (f.scan_status = 'clean' and public.is_class_writer(public.submission_class_id(p_submission))));
  if k is null then perform public.forum_fail('not_found'); end if;
  return k;
end;
$$;

-- ------------------------------------------------------------------ exams
create function public.l2_check_exam(p_title text, p_kind text, p_at timestamptz, p_minutes int, p_room text, p_max numeric)
returns void
language plpgsql stable security definer set search_path = ''
as $$
begin
  if p_title is null or char_length(btrim(p_title)) not between 1 and 200 then perform public.forum_fail('invalid_title'); end if;
  if p_kind not in ('midterm', 'final', 'quiz', 'viva') then perform public.forum_fail('invalid_kind'); end if;
  if p_at is null then perform public.forum_fail('invalid_date'); end if;
  if p_minutes is null or p_minutes not between 5 and 600 then perform public.forum_fail('invalid_duration'); end if;
  if char_length(coalesce(p_room, '')) > 100 then perform public.forum_fail('invalid_room'); end if;
  if p_max is null or p_max <= 0 or p_max > 9999 then perform public.forum_fail('invalid_max_points'); end if;
end;
$$;
revoke all on function public.l2_check_exam(text, text, timestamptz, int, text, numeric) from public, anon, authenticated;

create function public.create_exam(p_class uuid, p_title text, p_kind text, p_scheduled_at timestamptz,
  p_duration_minutes int, p_room text, p_max_points numeric)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); c public.classes%rowtype; eid uuid;
begin
  c := public.class_writable(p_class);
  perform public.l2_check_exam(p_title, p_kind, p_scheduled_at, p_duration_minutes, p_room, p_max_points);
  if p_scheduled_at <= now() then perform public.forum_fail('invalid_date'); end if;
  insert into public.exams (class_id, title, kind, scheduled_at, duration_minutes, room, max_points, created_by)
    values (p_class, btrim(p_title), p_kind, p_scheduled_at, p_duration_minutes, nullif(btrim(coalesce(p_room, '')), ''), p_max_points, me)
    returning id into eid;
  perform public.l2_schedule_exam(eid, p_scheduled_at);
  perform public.class_notify_students(p_class, 'exam_scheduled', left(btrim(p_title), 200), null, '/classes/' || p_class);
  return eid;
end;
$$;

create function public.update_exam(p_id uuid, p_title text, p_kind text, p_scheduled_at timestamptz,
  p_duration_minutes int, p_room text, p_max_points numeric)
returns void
language plpgsql security definer set search_path = ''
as $$
declare e public.exams%rowtype; c public.classes%rowtype; changed boolean;
begin
  perform public.forum_member();
  select * into e from public.exams where id = p_id;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(e.class_id);
  perform public.l2_check_exam(p_title, p_kind, p_scheduled_at, p_duration_minutes, p_room, p_max_points);
  if e.status <> 'scheduled' then perform public.forum_fail('invalid_status'); end if;
  changed := p_scheduled_at <> e.scheduled_at or coalesce(p_room, '') <> coalesce(e.room, '');
  update public.exams set title = btrim(p_title), kind = p_kind, scheduled_at = p_scheduled_at,
      duration_minutes = p_duration_minutes, room = nullif(btrim(coalesce(p_room, '')), ''), max_points = p_max_points
    where id = p_id;
  if p_scheduled_at <> e.scheduled_at then perform public.l2_schedule_exam(p_id, p_scheduled_at); end if;
  if changed then
    perform public.class_notify_students(e.class_id, 'exam_changed', left(btrim(p_title), 200),
      'The date or room changed.', '/classes/' || e.class_id);
  end if;
end;
$$;

-- rows: [{"student_id": "...", "points": 7.5, "remarks": "..."}]. Every change is audited.
create function public.record_exam_scores(p_exam uuid, p_rows jsonb)
returns int
language plpgsql security definer set search_path = ''
as $$
declare e public.exams%rowtype; c public.classes%rowtype; r jsonb; sid uuid; pts numeric; old numeric; n int := 0;
begin
  perform public.forum_member();
  select * into e from public.exams where id = p_exam;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(e.class_id);
  if p_rows is null or jsonb_typeof(p_rows) <> 'array' then perform public.forum_fail('invalid_rows'); end if;
  for r in select * from jsonb_array_elements(p_rows) loop
    sid := (r ->> 'student_id')::uuid; pts := (r ->> 'points')::numeric;
    if pts is null or pts < 0 or pts > e.max_points then perform public.forum_fail('invalid_points'); end if;
    if char_length(coalesce(r ->> 'remarks', '')) > 300 then perform public.forum_fail('invalid_remarks'); end if;
    if not exists (select 1 from public.class_members m where m.class_id = e.class_id and m.user_id = sid
                    and m.status = 'active' and m.role = 'student') then
      perform public.forum_fail('invalid_student');
    end if;
    select es.points into old from public.exam_scores es where es.exam_id = p_exam and es.student_id = sid;
    insert into public.exam_scores (exam_id, student_id, points, remarks)
      values (p_exam, sid, pts, nullif(btrim(coalesce(r ->> 'remarks', '')), ''))
      on conflict (exam_id, student_id) do update set points = excluded.points, remarks = excluded.remarks;
    perform public.log_audit(case when old is null then 'exam_score_set' else 'exam_score_changed' end, 'exam', p_exam,
      jsonb_build_object('student_id', sid, 'old_points', old, 'new_points', pts));
    n := n + 1;
  end loop;
  update public.exams set status = 'held' where id = p_exam and status = 'scheduled';
  return n;
end;
$$;

create function public.publish_exam_scores(p_exam uuid)
returns int
language plpgsql security definer set search_path = ''
as $$
declare e public.exams%rowtype; c public.classes%rowtype; r record; n int := 0;
begin
  perform public.forum_member();
  select * into e from public.exams where id = p_exam;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(e.class_id, true);
  for r in
    with u as (update public.exam_scores set is_published = true where exam_id = p_exam and not is_published returning student_id as sid)
    select sid from u
  loop
    n := n + 1;
    perform public.notify_pref(r.sid, 'exam_scores_published', 'Exam scores are ready: ' || left(e.title, 150), null, '/classes/' || e.class_id);
  end loop;
  update public.exams set status = 'scores_published' where id = p_exam;
  perform public.log_audit('exam_scores_published', 'exam', p_exam, jsonb_build_object('count', n));
  return n;
end;
$$;

-- ------------------------------------------------------------------ reminders (run each minute by pg_cron)
-- Reads the jobs queue. Assignment reminders go only to students who have not submitted.
create function public.send_class_reminders()
returns int
language plpgsql security definer set search_path = ''
as $$
declare j record; a public.assignments%rowtype; e public.exams%rowtype; s uuid; n int := 0; lbl text;
begin
  for j in select * from public.jobs
            where type in ('assignment_due_24h', 'assignment_due_1h', 'exam_48h', 'exam_2h')
              and status = 'queued' and run_at <= now()
            order by run_at limit 200 for update skip locked loop
    if j.type like 'assignment_due_%' then
      select * into a from public.assignments where id = (j.payload ->> 'id')::uuid and deleted_at is null and status = 'published';
      if found and a.due_at > now() then
        lbl := case when j.type = 'assignment_due_24h' then 'due in 24 hours' else 'due in 1 hour' end;
        for s in select m.user_id from public.class_members m
                  where m.class_id = a.class_id and m.status = 'active' and m.role = 'student'
                    and not exists (select 1 from public.submissions x where x.assignment_id = a.id and x.student_id = m.user_id
                                      and x.status <> 'returned') loop
          perform public.notify_pref(s, 'assignment_due', left(a.title, 150) || ': ' || lbl, null,
            '/classes/' || a.class_id || '/assignments/' || a.id);
          n := n + 1;
        end loop;
      end if;
    else
      select * into e from public.exams where id = (j.payload ->> 'id')::uuid and status = 'scheduled';
      if found and e.scheduled_at > now() then
        lbl := case when j.type = 'exam_48h' then 'in 48 hours' else 'in 2 hours' end;
        for s in select m.user_id from public.class_members m
                  where m.class_id = e.class_id and m.status = 'active' and m.role = 'student' loop
          perform public.notify_pref(s, 'exam_reminder', left(e.title, 150) || ' ' || lbl, null, '/classes/' || e.class_id);
          n := n + 1;
        end loop;
      end if;
    end if;
    update public.jobs set status = 'done' where id = j.id;
  end loop;
  return n;
end;
$$;
revoke all on function public.send_class_reminders() from public, anon, authenticated;
create extension if not exists pg_cron with schema pg_catalog;
select cron.schedule('class-reminders', '* * * * *', 'select public.send_class_reminders()');

-- ------------------------------------------------------------------ reports as functions
-- A class average is shown to a student only when at least 3 grades are published (so it points at nobody).
create function public.my_gradebook(p_class uuid)
returns table (item_kind text, item_id uuid, title text, when_at timestamptz, max_points numeric, points numeric,
  item_status text, class_average numeric)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  if not public.is_class_member(p_class) then perform public.forum_fail('not_allowed'); end if;
  return query
  select 'assignment'::text, a.id, a.title::text, a.due_at, a.max_points,
         (select g.points from public.submissions s join public.grades g on g.submission_id = s.id
           where s.assignment_id = a.id and s.student_id = me and g.is_published),
         coalesce((select s.status from public.submissions s where s.assignment_id = a.id and s.student_id = me), 'missing')::text,
         (select case when count(*) >= 3 then round(avg(g.points), 2) end from public.submissions s
            join public.grades g on g.submission_id = s.id where s.assignment_id = a.id and g.is_published)
    from public.assignments a where a.class_id = p_class and a.deleted_at is null and a.status <> 'draft'
  union all
  select 'exam'::text, e.id, e.title::text, e.scheduled_at, e.max_points,
         (select es.points from public.exam_scores es where es.exam_id = e.id and es.student_id = me and es.is_published),
         e.status::text,
         (select case when count(*) >= 3 then round(avg(es.points), 2) end from public.exam_scores es
           where es.exam_id = e.id and es.is_published)
    from public.exams e where e.class_id = p_class
  order by 4;
end;
$$;

create function public.class_gradebook(p_class uuid)
returns table (student_id uuid, student_name text, item_kind text, item_id uuid, title text, max_points numeric,
  points numeric, item_status text, is_published boolean, when_at timestamptz)
language plpgsql stable security definer set search_path = ''
as $$
begin
  perform public.forum_member();
  if not public.is_class_writer(p_class) then perform public.forum_fail('not_allowed'); end if;
  return query
  select m.user_id, u.full_name::text, 'assignment'::text, a.id, a.title::text, a.max_points, g.points,
         coalesce(s.status, 'missing')::text, coalesce(g.is_published, false), a.due_at
    from public.class_members m join public.users u on u.id = m.user_id
    cross join public.assignments a
    left join public.submissions s on s.assignment_id = a.id and s.student_id = m.user_id
    left join public.grades g on g.submission_id = s.id
   where m.class_id = p_class and m.status = 'active' and m.role = 'student'
     and a.class_id = p_class and a.deleted_at is null and a.status <> 'draft'
  union all
  select m.user_id, u.full_name::text, 'exam'::text, e.id, e.title::text, e.max_points, es.points,
         e.status::text, coalesce(es.is_published, false), e.scheduled_at
    from public.class_members m join public.users u on u.id = m.user_id
    cross join public.exams e
    left join public.exam_scores es on es.exam_id = e.id and es.student_id = m.user_id
   where m.class_id = p_class and m.status = 'active' and m.role = 'student' and e.class_id = p_class
  order by 2, 10;
end;
$$;

create function public.csv_cell(p text)
returns text
language sql immutable set search_path = ''
as $$
  -- a leading = + - @ would run as a formula in a spreadsheet: prefix it with an apostrophe
  select '"' || replace(case when p ~ '^[=+@-]' then '''' || p else coalesce(p, '') end, '"', '""') || '"';
$$;

create function public.export_gradebook_csv(p_class uuid)
returns text
language plpgsql security definer set search_path = ''
as $$
declare hdr text; body text;
begin
  perform public.forum_member();
  if not public.is_class_teacher(p_class) then perform public.forum_fail('not_allowed'); end if;
  with gb as (select * from public.class_gradebook(p_class)),
       items as (select distinct on (item_id) item_id, title, max_points, when_at from gb order by item_id)
  select 'Student' || coalesce(',' || string_agg(public.csv_cell(i.title || ' (/' || i.max_points::text || ')'), ',' order by i.when_at, i.item_id), '')
    into hdr from items i;
  with gb as (select * from public.class_gradebook(p_class)),
       items as (select distinct on (item_id) item_id, when_at from gb order by item_id),
       studs as (select distinct student_id, student_name from gb)
  select coalesce(string_agg(
           public.csv_cell(st.student_name) || coalesce((
             select ',' || string_agg(coalesce(public.csv_cell(g.points::text), '""'), ',' order by i.when_at, i.item_id)
               from items i left join gb g on g.item_id = i.item_id and g.student_id = st.student_id), ''),
           E'\n' order by st.student_name), '')
    into body from studs st;
  perform public.log_audit('gradebook_exported', 'class', p_class, null);
  return coalesce(hdr, 'Student') || E'\n' || body || E'\n';
end;
$$;

-- Due dates and exams in the next 30 days across the caller's classes.
create function public.my_upcoming()
returns table (item_kind text, item_id uuid, class_id uuid, course_code text, title text, when_at timestamptz, done boolean)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  return query
  select 'assignment'::text, a.id, a.class_id, co.code::text, a.title::text, a.due_at,
         exists (select 1 from public.submissions s where s.assignment_id = a.id and s.student_id = me and s.status <> 'returned')
    from public.assignments a
    join public.class_members m on m.class_id = a.class_id and m.user_id = me and m.status = 'active' and m.role = 'student'
    join public.classes k on k.id = a.class_id and k.status = 'active'
    join public.courses co on co.id = k.course_id
   where a.deleted_at is null and a.status = 'published' and a.due_at between now() and now() + interval '30 days'
  union all
  select 'exam'::text, e.id, e.class_id, co.code::text, e.title::text, e.scheduled_at, false
    from public.exams e
    join public.class_members m on m.class_id = e.class_id and m.user_id = me and m.status = 'active' and m.role = 'student'
    join public.classes k on k.id = e.class_id and k.status = 'active'
    join public.courses co on co.id = k.course_id
   where e.status = 'scheduled' and e.scheduled_at between now() and now() + interval '30 days'
  order by 6;
end;
$$;

-- Staff: the audit trail of grade changes. Ids and points only: no names, no submission text.
create function public.staff_grade_audit(p_limit int default 100)
returns table (action text, entity_type text, entity_id uuid, meta jsonb, created_at timestamptz)
language plpgsql stable security definer set search_path = ''
as $$
begin
  perform public.forum_member();
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  return query select l.action::text, l.entity_type::text, l.entity_id, l.meta, l.created_at
    from public.audit_logs l
   where l.action in ('grade_set', 'grade_changed', 'grades_published', 'exam_score_set', 'exam_score_changed', 'exam_scores_published', 'gradebook_exported')
   order by l.created_at desc limit least(greatest(coalesce(p_limit, 100), 1), 500);
end;
$$;

revoke all on function
  public.create_assignment(uuid, text, text, timestamptz, numeric, text, boolean, int, boolean, jsonb),
  public.update_assignment(uuid, text, text, timestamptz, numeric, text, boolean, int, boolean, jsonb),
  public.publish_assignment(uuid), public.close_assignment(uuid), public.delete_assignment(uuid),
  public.register_submission_file(text), public.submit_assignment(uuid, text, uuid[]),
  public.grade_submission(uuid, numeric, text, jsonb, boolean), public.publish_grades(uuid),
  public.return_submission(uuid, text), public.assignment_submissions(uuid), public.my_submission(uuid),
  public.submission_files_of(uuid), public.submission_file_key(uuid, uuid),
  public.create_exam(uuid, text, text, timestamptz, int, text, numeric),
  public.update_exam(uuid, text, text, timestamptz, int, text, numeric),
  public.record_exam_scores(uuid, jsonb), public.publish_exam_scores(uuid),
  public.my_gradebook(uuid), public.class_gradebook(uuid), public.export_gradebook_csv(uuid),
  public.my_upcoming(), public.staff_grade_audit(int), public.csv_cell(text)
  from public, anon;
grant execute on function
  public.create_assignment(uuid, text, text, timestamptz, numeric, text, boolean, int, boolean, jsonb),
  public.update_assignment(uuid, text, text, timestamptz, numeric, text, boolean, int, boolean, jsonb),
  public.publish_assignment(uuid), public.close_assignment(uuid), public.delete_assignment(uuid),
  public.register_submission_file(text), public.submit_assignment(uuid, text, uuid[]),
  public.grade_submission(uuid, numeric, text, jsonb, boolean), public.publish_grades(uuid),
  public.return_submission(uuid, text), public.assignment_submissions(uuid), public.my_submission(uuid),
  public.submission_files_of(uuid), public.submission_file_key(uuid, uuid),
  public.create_exam(uuid, text, text, timestamptz, int, text, numeric),
  public.update_exam(uuid, text, text, timestamptz, int, text, numeric),
  public.record_exam_scores(uuid, jsonb), public.publish_exam_scores(uuid),
  public.my_gradebook(uuid), public.class_gradebook(uuid), public.export_gradebook_csv(uuid),
  public.my_upcoming(), public.staff_grade_audit(int), public.csv_cell(text)
  to authenticated;
