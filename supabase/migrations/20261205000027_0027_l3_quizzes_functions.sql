-- 0027 (L3 Classroom): every write to lessons, the question bank, quizzes and attempts.
-- SECURITY DEFINER, empty search_path, server clock only (now()). Errors are plain keys through
-- public.forum_fail: not_allowed, not_found, class_archived, closed, attempts_used, not_open, not_published,
-- in_use, has_attempts, invalid_<field>.
-- The correct answer never leaves the database except to a teacher/ta, or to a student after the quiz when
-- the teacher turned on show_answers.

create function public.quiz_writable(p_id uuid)
returns public.quizzes
language plpgsql stable security definer set search_path = ''
as $$
declare q public.quizzes%rowtype; c public.classes%rowtype;
begin
  perform public.forum_member();
  select * into q from public.quizzes where id = p_id and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(q.class_id);
  return q;
end;
$$;
revoke all on function public.quiz_writable(uuid) from public, anon, authenticated;

-- ------------------------------------------------------------------ modules and lessons
create function public.create_module(p_class uuid, p_title text)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare c public.classes%rowtype; mid uuid;
begin
  c := public.class_writable(p_class);
  p_title := btrim(coalesce(p_title, ''));
  if char_length(p_title) not between 1 and 200 then perform public.forum_fail('invalid_title'); end if;
  insert into public.lesson_modules (class_id, title, sort_order)
    values (p_class, p_title, (select count(*)::int from public.lesson_modules where class_id = p_class and deleted_at is null))
    returning id into mid;
  return mid;
end;
$$;

create function public.delete_module(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare m public.lesson_modules%rowtype; c public.classes%rowtype;
begin
  perform public.forum_member();
  select * into m from public.lesson_modules where id = p_id and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(m.class_id);
  update public.lesson_modules set deleted_at = now() where id = p_id;
  update public.lessons set deleted_at = now() where module_id = p_id and deleted_at is null;
end;
$$;

create function public.add_lesson(
  p_module uuid, p_title text, p_kind text, p_body text default null, p_url text default null, p_publish boolean default false)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare m public.lesson_modules%rowtype; c public.classes%rowtype; lid uuid;
begin
  perform public.forum_member();
  select * into m from public.lesson_modules where id = p_module and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(m.class_id);
  p_title := btrim(coalesce(p_title, ''));
  if char_length(p_title) not between 1 and 200 then perform public.forum_fail('invalid_title'); end if;
  if p_kind = 'text' then
    p_body := btrim(coalesce(p_body, ''));
    if char_length(p_body) not between 1 and 20000 then perform public.forum_fail('invalid_body'); end if;
    p_url := null;
  elsif p_kind = 'link' then
    p_url := btrim(coalesce(p_url, ''));
    if p_url !~ '^https://[^[:space:]]+$' or char_length(p_url) > 500 then perform public.forum_fail('invalid_link'); end if;
    p_body := null;
  else
    perform public.forum_fail('invalid_kind');
  end if;
  insert into public.lessons (module_id, class_id, title, kind, body, url, sort_order)
    values (p_module, m.class_id, p_title, p_kind, p_body, p_url,
            (select count(*)::int from public.lessons where module_id = p_module and deleted_at is null))
    returning id into lid;
  if coalesce(p_publish, false) then perform public.publish_lesson(lid, true); end if;
  return lid;
end;
$$;

create function public.publish_lesson(p_id uuid, p_publish boolean default true)
returns void
language plpgsql security definer set search_path = ''
as $$
declare l public.lessons%rowtype; c public.classes%rowtype;
begin
  perform public.forum_member();
  select * into l from public.lessons where id = p_id and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(l.class_id);
  update public.lessons set is_published = coalesce(p_publish, true) where id = p_id;
  if coalesce(p_publish, true) and not l.is_published then
    perform public.class_notify_students(l.class_id, 'lesson_new', left(l.title, 200), null, '/classes/' || l.class_id || '/lessons');
  end if;
end;
$$;

create function public.delete_lesson(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare l public.lessons%rowtype; c public.classes%rowtype;
begin
  perform public.forum_member();
  select * into l from public.lessons where id = p_id and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(l.class_id);
  update public.lessons set deleted_at = now() where id = p_id;
end;
$$;

-- A student ticks a lesson done (or undoes it). Only a published lesson of a class the student is in.
create function public.mark_lesson_done(p_lesson uuid, p_done boolean default true)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); l public.lessons%rowtype;
begin
  select * into l from public.lessons where id = p_lesson and deleted_at is null and is_published;
  if not found or not public.is_class_member(l.class_id) or public.is_class_writer(l.class_id) then
    perform public.forum_fail('not_found');
  end if;
  if coalesce(p_done, true) then
    insert into public.lesson_progress (lesson_id, student_id) values (p_lesson, me) on conflict do nothing;
  else
    delete from public.lesson_progress where lesson_id = p_lesson and student_id = me;
  end if;
end;
$$;

-- Own progress in one class: lessons and quizzes.
create function public.my_progress(p_class uuid)
returns table (lessons_total int, lessons_done int, quizzes_total int, quizzes_done int)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  if not public.is_class_member(p_class) then perform public.forum_fail('not_allowed'); end if;
  return query select
    (select count(*)::int from public.lessons l where l.class_id = p_class and l.deleted_at is null and l.is_published),
    (select count(*)::int from public.lesson_progress p join public.lessons l on l.id = p.lesson_id
       where l.class_id = p_class and l.deleted_at is null and l.is_published and p.student_id = me),
    (select count(*)::int from public.quizzes q where q.class_id = p_class and q.deleted_at is null and q.status <> 'draft'),
    (select count(distinct t.quiz_id)::int from public.quiz_attempts t join public.quizzes q on q.id = t.quiz_id
       where q.class_id = p_class and q.deleted_at is null and t.student_id = me and t.status <> 'in_progress');
end;
$$;

-- ------------------------------------------------------------------ question bank
create function public.l3_check_question(p_kind text, p_prompt text, p_options jsonb, p_correct text, p_expl text)
returns void
language plpgsql immutable set search_path = ''
as $$
declare n int;
begin
  if p_kind not in ('mcq', 'true_false', 'short') then perform public.forum_fail('invalid_kind'); end if;
  if char_length(btrim(coalesce(p_prompt, ''))) not between 1 and 2000 then perform public.forum_fail('invalid_prompt'); end if;
  if char_length(coalesce(p_expl, '')) > 1000 then perform public.forum_fail('invalid_explanation'); end if;
  if p_kind = 'mcq' then
    if p_options is null or jsonb_typeof(p_options) <> 'array' then perform public.forum_fail('invalid_options'); end if;
    n := jsonb_array_length(p_options);
    if n not between 2 and 6 then perform public.forum_fail('invalid_options'); end if;
    if exists (select 1 from jsonb_array_elements(p_options) o
                where jsonb_typeof(o) <> 'string' or char_length(btrim(o #>> '{}')) not between 1 and 300) then
      perform public.forum_fail('invalid_options');
    end if;
    if p_correct is null or p_correct !~ '^[0-5]$' or p_correct::int >= n then perform public.forum_fail('invalid_correct'); end if;
  elsif p_kind = 'true_false' then
    if p_correct not in ('true', 'false') then perform public.forum_fail('invalid_correct'); end if;
  else
    if char_length(coalesce(p_correct, '')) > 2000 then perform public.forum_fail('invalid_correct'); end if;
  end if;
end;
$$;

create function public.add_question(
  p_class uuid, p_kind text, p_prompt text, p_options jsonb default null, p_correct text default null, p_explanation text default null)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); c public.classes%rowtype; qid uuid;
begin
  c := public.class_writable(p_class);
  perform public.l3_check_question(p_kind, p_prompt, p_options, p_correct, p_explanation);
  insert into public.quiz_questions (class_id, author_id, kind, prompt, options, correct, explanation)
    values (p_class, me, p_kind, btrim(p_prompt), case when p_kind = 'mcq' then p_options end,
            case when p_kind = 'short' then nullif(btrim(coalesce(p_correct, '')), '') else p_correct end,
            nullif(btrim(coalesce(p_explanation, '')), ''))
    returning id into qid;
  return qid;
end;
$$;

-- A question used by a quiz that has attempts cannot change: old answers would no longer match.
create function public.update_question(
  p_id uuid, p_prompt text, p_options jsonb default null, p_correct text default null, p_explanation text default null)
returns void
language plpgsql security definer set search_path = ''
as $$
declare q public.quiz_questions%rowtype; c public.classes%rowtype;
begin
  perform public.forum_member();
  select * into q from public.quiz_questions where id = p_id and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(q.class_id);
  if exists (select 1 from public.quiz_answers a where a.question_id = p_id) then perform public.forum_fail('in_use'); end if;
  perform public.l3_check_question(q.kind, p_prompt, p_options, p_correct, p_explanation);
  update public.quiz_questions set prompt = btrim(p_prompt), options = case when q.kind = 'mcq' then p_options end,
    correct = case when q.kind = 'short' then nullif(btrim(coalesce(p_correct, '')), '') else p_correct end,
    explanation = nullif(btrim(coalesce(p_explanation, '')), '')
    where id = p_id;
end;
$$;

create function public.delete_question(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare q public.quiz_questions%rowtype; c public.classes%rowtype;
begin
  perform public.forum_member();
  select * into q from public.quiz_questions where id = p_id and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(q.class_id);
  if exists (select 1 from public.quiz_items i join public.quizzes z on z.id = i.quiz_id
              where i.question_id = p_id and z.deleted_at is null and z.status <> 'draft') then
    perform public.forum_fail('in_use');
  end if;
  delete from public.quiz_items where question_id = p_id;
  update public.quiz_questions set deleted_at = now() where id = p_id;
end;
$$;

-- ------------------------------------------------------------------ quizzes
create function public.l3_check_quiz(p_title text, p_instr text, p_minutes int, p_opens timestamptz, p_closes timestamptz, p_attempts int)
returns void
language plpgsql immutable set search_path = ''
as $$
begin
  if char_length(btrim(coalesce(p_title, ''))) not between 1 and 200 then perform public.forum_fail('invalid_title'); end if;
  if char_length(coalesce(p_instr, '')) > 3000 then perform public.forum_fail('invalid_instructions'); end if;
  if p_minutes is null or p_minutes not between 1 and 300 then perform public.forum_fail('invalid_duration'); end if;
  if p_opens is null or p_closes is null or p_closes <= p_opens then perform public.forum_fail('invalid_window'); end if;
  if p_attempts is null or p_attempts not between 1 and 5 then perform public.forum_fail('invalid_attempts'); end if;
end;
$$;

create function public.create_quiz(
  p_class uuid, p_title text, p_instructions text, p_duration int, p_opens_at timestamptz, p_closes_at timestamptz,
  p_max_attempts int default 1, p_show_answers boolean default false)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); c public.classes%rowtype; qid uuid;
begin
  c := public.class_writable(p_class);
  perform public.l3_check_quiz(p_title, p_instructions, p_duration, p_opens_at, p_closes_at, p_max_attempts);
  insert into public.quizzes (class_id, title, instructions, duration_minutes, opens_at, closes_at, max_attempts, show_answers, created_by)
    values (p_class, btrim(p_title), coalesce(p_instructions, ''), p_duration, p_opens_at, p_closes_at, p_max_attempts,
            coalesce(p_show_answers, false), me)
    returning id into qid;
  return qid;
end;
$$;

create function public.update_quiz(
  p_id uuid, p_title text, p_instructions text, p_duration int, p_opens_at timestamptz, p_closes_at timestamptz,
  p_max_attempts int default 1, p_show_answers boolean default false)
returns void
language plpgsql security definer set search_path = ''
as $$
declare q public.quizzes%rowtype;
begin
  q := public.quiz_writable(p_id);
  if q.status = 'closed' then perform public.forum_fail('closed'); end if;
  if exists (select 1 from public.quiz_attempts where quiz_id = p_id) then perform public.forum_fail('has_attempts'); end if;
  perform public.l3_check_quiz(p_title, p_instructions, p_duration, p_opens_at, p_closes_at, p_max_attempts);
  update public.quizzes set title = btrim(p_title), instructions = coalesce(p_instructions, ''), duration_minutes = p_duration,
    opens_at = p_opens_at, closes_at = p_closes_at, max_attempts = p_max_attempts, show_answers = coalesce(p_show_answers, false)
    where id = p_id;
end;
$$;

-- items: [{"question_id": "...", "points": 2}, ...]. Draft quizzes only.
create function public.set_quiz_items(p_quiz uuid, p_items jsonb)
returns void
language plpgsql security definer set search_path = ''
as $$
declare q public.quizzes%rowtype; it jsonb; i int := 0; pts numeric;
begin
  q := public.quiz_writable(p_quiz);
  if q.status <> 'draft' then perform public.forum_fail('invalid_status'); end if;
  if p_items is null or jsonb_typeof(p_items) <> 'array' or jsonb_array_length(p_items) > 100 then
    perform public.forum_fail('invalid_items');
  end if;
  delete from public.quiz_items where quiz_id = p_quiz;
  for it in select * from jsonb_array_elements(p_items) loop
    begin
      pts := (it ->> 'points')::numeric;
    exception when others then
      perform public.forum_fail('invalid_points');
    end;
    if pts is null or pts <= 0 or pts > 1000 then perform public.forum_fail('invalid_points'); end if;
    if not exists (select 1 from public.quiz_questions k
                    where k.id = (it ->> 'question_id')::uuid and k.class_id = q.class_id and k.deleted_at is null) then
      perform public.forum_fail('invalid_question');
    end if;
    insert into public.quiz_items (quiz_id, question_id, points, sort_order)
      values (p_quiz, (it ->> 'question_id')::uuid, pts, i);
    i := i + 1;
  end loop;
end;
$$;

create function public.publish_quiz(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare q public.quizzes%rowtype;
begin
  q := public.quiz_writable(p_id);
  if q.status <> 'draft' then perform public.forum_fail('invalid_status'); end if;
  if not exists (select 1 from public.quiz_items where quiz_id = p_id) then perform public.forum_fail('invalid_items'); end if;
  if q.closes_at <= now() then perform public.forum_fail('invalid_window'); end if;
  update public.quizzes set status = 'published' where id = p_id;
  perform public.class_notify_students(q.class_id, 'quiz_new', left(q.title, 200), null, '/classes/' || q.class_id || '/quizzes/' || p_id);
end;
$$;

create function public.close_quiz(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare q public.quizzes%rowtype;
begin
  q := public.quiz_writable(p_id);
  if q.status <> 'published' then perform public.forum_fail('invalid_status'); end if;
  update public.quizzes set status = 'closed' where id = p_id;
end;
$$;

create function public.delete_quiz(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare q public.quizzes%rowtype;
begin
  q := public.quiz_writable(p_id);
  if exists (select 1 from public.quiz_attempts where quiz_id = p_id) then perform public.forum_fail('has_attempts'); end if;
  update public.quizzes set deleted_at = now() where id = p_id;
end;
$$;

-- ------------------------------------------------------------------ attempts (student)
-- Grades one attempt from what was saved before due_at. Multiple choice and true/false are exact; short
-- answers wait for the teacher. Internal: called by submit_attempt and by the expiry job.
create function public.l3_finish_attempt(p_attempt uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare t public.quiz_attempts%rowtype; auto numeric; has_short boolean;
begin
  select * into t from public.quiz_attempts where id = p_attempt for update;
  if not found or t.status <> 'in_progress' then return; end if;
  update public.quiz_answers a
     set points = case when btrim(coalesce(a.answer, '')) = k.correct then i.points else 0 end
    from public.quiz_items i, public.quiz_questions k
   where a.attempt_id = p_attempt and i.quiz_id = t.quiz_id and i.question_id = a.question_id
     and k.id = a.question_id and k.kind in ('mcq', 'true_false');
  select coalesce(sum(case when k.kind in ('mcq', 'true_false')
                           then coalesce((select a.points from public.quiz_answers a where a.attempt_id = p_attempt and a.question_id = i.question_id), 0)
                      end), 0),
         coalesce(bool_or(k.kind = 'short'), false)
    into auto, has_short
    from public.quiz_items i join public.quiz_questions k on k.id = i.question_id where i.quiz_id = t.quiz_id;
  update public.quiz_attempts
     set submitted_at = now(), auto_points = auto, manual_points = case when has_short then null else 0 end,
         status = case when has_short then 'submitted' else 'graded' end, is_published = not has_short
   where id = p_attempt;
end;
$$;

create function public.start_attempt(p_quiz uuid)
returns table (attempt_id uuid, due_at timestamptz)
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); q public.quizzes%rowtype; t public.quiz_attempts%rowtype; n int; d timestamptz; aid uuid;
begin
  select * into q from public.quizzes where id = p_quiz and deleted_at is null and status <> 'draft';
  if not found or not public.is_class_member(q.class_id) or public.is_class_writer(q.class_id) then
    perform public.forum_fail('not_found');
  end if;
  if (select status from public.classes where id = q.class_id) <> 'active' then perform public.forum_fail('class_archived'); end if;
  -- an unfinished attempt past its time is finished first
  for t in select * from public.quiz_attempts where quiz_id = p_quiz and student_id = me and status = 'in_progress' and quiz_attempts.due_at <= now() loop
    perform public.l3_finish_attempt(t.id);
  end loop;
  -- resume an attempt that is still running
  select * into t from public.quiz_attempts where quiz_id = p_quiz and student_id = me and status = 'in_progress';
  if found then
    return query select t.id, t.due_at;
    return;
  end if;
  if q.status <> 'published' or now() < q.opens_at then perform public.forum_fail('not_open'); end if;
  if now() >= q.closes_at then perform public.forum_fail('closed'); end if;
  select count(*)::int into n from public.quiz_attempts where quiz_id = p_quiz and student_id = me;
  if n >= q.max_attempts then perform public.forum_fail('attempts_used'); end if;
  d := least(now() + make_interval(mins => q.duration_minutes), q.closes_at);
  begin
    insert into public.quiz_attempts (quiz_id, student_id, attempt_no, due_at) values (p_quiz, me, n + 1, d) returning id into aid;
  exception when unique_violation then
    perform public.forum_fail('attempts_used');
  end;
  return query select aid, d;
end;
$$;

-- The questions of my own attempt. No correct answers, ever.
create function public.attempt_questions(p_attempt uuid)
returns table (question_id uuid, kind text, prompt text, options jsonb, points numeric, sort_order int, my_answer text)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); t public.quiz_attempts%rowtype;
begin
  select * into t from public.quiz_attempts where id = p_attempt and student_id = me;
  if not found then perform public.forum_fail('not_found'); end if;
  return query
  select k.id, k.kind::text, k.prompt::text, k.options, i.points, i.sort_order::int,
         (select a.answer::text from public.quiz_answers a where a.attempt_id = p_attempt and a.question_id = k.id)
    from public.quiz_items i join public.quiz_questions k on k.id = i.question_id
   where i.quiz_id = t.quiz_id order by i.sort_order;
end;
$$;

create function public.save_answer(p_attempt uuid, p_question uuid, p_answer text)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); t public.quiz_attempts%rowtype;
begin
  select * into t from public.quiz_attempts where id = p_attempt and student_id = me for update;
  if not found then perform public.forum_fail('not_found'); end if;
  -- the server clock decides: after due_at nothing more is saved
  if t.status <> 'in_progress' or now() > t.due_at then perform public.forum_fail('closed'); end if;
  if not exists (select 1 from public.quiz_items where quiz_id = t.quiz_id and question_id = p_question) then
    perform public.forum_fail('not_found');
  end if;
  if char_length(coalesce(p_answer, '')) > 4000 then perform public.forum_fail('invalid_answer'); end if;
  insert into public.quiz_answers (attempt_id, question_id, answer) values (p_attempt, p_question, p_answer)
    on conflict (attempt_id, question_id) do update set answer = excluded.answer, saved_at = now();
end;
$$;

-- Returns the status, and points only when they are published.
create function public.submit_attempt(p_attempt uuid)
returns table (r_status text, r_published boolean, r_points numeric, r_max numeric)
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); t public.quiz_attempts%rowtype; mx numeric;
begin
  select * into t from public.quiz_attempts where id = p_attempt and student_id = me;
  if not found then perform public.forum_fail('not_found'); end if;
  perform public.l3_finish_attempt(p_attempt);
  select * into t from public.quiz_attempts where id = p_attempt;
  select coalesce(sum(points), 0) into mx from public.quiz_items where quiz_id = t.quiz_id;
  return query select t.status::text, t.is_published,
    case when t.is_published then coalesce(t.auto_points, 0) + coalesce(t.manual_points, 0) end, mx;
end;
$$;

-- Run each minute: finishes attempts whose time ran out without a submit.
create function public.expire_attempts()
returns int
language plpgsql security definer set search_path = ''
as $$
declare t record; n int := 0;
begin
  for t in select id from public.quiz_attempts where status = 'in_progress' and due_at < now() - interval '5 seconds'
            order by due_at limit 500 for update skip locked loop
    perform public.l3_finish_attempt(t.id);
    n := n + 1;
  end loop;
  return n;
end;
$$;
revoke all on function public.expire_attempts(), public.l3_finish_attempt(uuid) from public, anon, authenticated;
select cron.schedule('quiz-expire', '* * * * *', 'select public.expire_attempts()');

create function public.my_attempts(p_quiz uuid)
returns table (attempt_id uuid, attempt_no int, status text, started_at timestamptz, due_at timestamptz,
  submitted_at timestamptz, is_published boolean, points numeric, max_points numeric)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); q public.quizzes%rowtype;
begin
  select * into q from public.quizzes z where z.id = p_quiz and z.deleted_at is null and z.status <> 'draft';
  if not found or not public.is_class_member(q.class_id) then perform public.forum_fail('not_found'); end if;
  return query
  select t.id, t.attempt_no::int, t.status::text, t.started_at, t.due_at, t.submitted_at, t.is_published,
         case when t.is_published then coalesce(t.auto_points, 0) + coalesce(t.manual_points, 0) end,
         (select coalesce(sum(i.points), 0) from public.quiz_items i where i.quiz_id = p_quiz)
    from public.quiz_attempts t where t.quiz_id = p_quiz and t.student_id = me order by t.attempt_no;
end;
$$;

-- One attempt, question by question. A student sees it only once the result is published, and sees the
-- correct answer only when the teacher allowed it and the quiz is over. A teacher or ta sees everything.
create function public.review_attempt(p_attempt uuid)
returns table (question_id uuid, kind text, prompt text, options jsonb, my_answer text, correct text, explanation text,
  points numeric, max_points numeric, feedback text, needs_grading boolean)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); t public.quiz_attempts%rowtype; q public.quizzes%rowtype; w boolean; reveal boolean;
begin
  select * into t from public.quiz_attempts where id = p_attempt;
  if not found then perform public.forum_fail('not_found'); end if;
  select * into q from public.quizzes where id = t.quiz_id;
  w := public.is_class_writer(q.class_id);
  if not w then
    if t.student_id <> me then perform public.forum_fail('not_found'); end if;
    if not t.is_published then perform public.forum_fail('not_published'); end if;
  end if;
  reveal := w or (q.show_answers and (q.status = 'closed' or q.closes_at <= now()));
  return query
  select k.id, k.kind::text, k.prompt::text, k.options, a.answer::text,
         case when reveal then k.correct::text end, case when reveal then k.explanation::text end,
         a.points, i.points, a.feedback::text,
         (k.kind = 'short' and a.points is null and t.status <> 'in_progress')
    from public.quiz_items i join public.quiz_questions k on k.id = i.question_id
    left join public.quiz_answers a on a.attempt_id = p_attempt and a.question_id = k.id
   where i.quiz_id = t.quiz_id order by i.sort_order;
end;
$$;

-- ------------------------------------------------------------------ grading (teacher, ta)
create function public.quiz_attempts_of(p_quiz uuid)
returns table (attempt_id uuid, student_id uuid, student_name text, attempt_no int, status text, auto_points numeric,
  manual_points numeric, max_points numeric, is_published boolean, submitted_at timestamptz)
language plpgsql stable security definer set search_path = ''
as $$
declare q public.quizzes%rowtype;
begin
  perform public.forum_member();
  select * into q from public.quizzes where id = p_quiz and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  if not public.is_class_writer(q.class_id) then perform public.forum_fail('not_allowed'); end if;
  return query
  select t.id, t.student_id, u.full_name::text, t.attempt_no::int, t.status::text, t.auto_points, t.manual_points,
         (select coalesce(sum(i.points), 0) from public.quiz_items i where i.quiz_id = p_quiz), t.is_published, t.submitted_at
    from public.quiz_attempts t join public.users u on u.id = t.student_id
   where t.quiz_id = p_quiz order by u.full_name, t.attempt_no;
end;
$$;

create function public.grade_short_answer(p_attempt uuid, p_question uuid, p_points numeric, p_feedback text default null)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); t public.quiz_attempts%rowtype; q public.quizzes%rowtype; i public.quiz_items%rowtype;
        old numeric; man numeric; pending int;
begin
  select * into t from public.quiz_attempts where id = p_attempt for update;
  if not found then perform public.forum_fail('not_found'); end if;
  select * into q from public.quizzes where id = t.quiz_id;
  if not public.is_class_writer(q.class_id) then perform public.forum_fail('not_allowed'); end if;
  if (select status from public.classes where id = q.class_id) <> 'active' then perform public.forum_fail('class_archived'); end if;
  if t.status = 'in_progress' then perform public.forum_fail('invalid_status'); end if;
  select it.* into i from public.quiz_items it join public.quiz_questions k on k.id = it.question_id
   where it.quiz_id = t.quiz_id and it.question_id = p_question and k.kind = 'short';
  if not found then perform public.forum_fail('not_found'); end if;
  if p_points is null or p_points < 0 or p_points > i.points then perform public.forum_fail('invalid_points'); end if;
  if char_length(coalesce(p_feedback, '')) > 1000 then perform public.forum_fail('invalid_feedback'); end if;
  select a.points into old from public.quiz_answers a where a.attempt_id = p_attempt and a.question_id = p_question;
  insert into public.quiz_answers (attempt_id, question_id, answer, points, feedback)
    values (p_attempt, p_question, null, p_points, nullif(btrim(coalesce(p_feedback, '')), ''))
    on conflict (attempt_id, question_id) do update set points = excluded.points, feedback = excluded.feedback;
  select coalesce(sum(a.points), 0) into man from public.quiz_answers a join public.quiz_questions k on k.id = a.question_id
   where a.attempt_id = p_attempt and k.kind = 'short';
  select count(*)::int into pending from public.quiz_items it join public.quiz_questions k on k.id = it.question_id
   where it.quiz_id = t.quiz_id and k.kind = 'short'
     and not exists (select 1 from public.quiz_answers a where a.attempt_id = p_attempt and a.question_id = it.question_id and a.points is not null);
  update public.quiz_attempts set manual_points = man, status = case when pending = 0 then 'graded' else 'submitted' end
   where id = p_attempt;
  perform public.log_audit('quiz_grade_set', 'quiz_attempt', p_attempt,
    jsonb_build_object('question', p_question, 'old', old, 'new', p_points, 'by', me));
end;
$$;

create function public.publish_quiz_results(p_quiz uuid)
returns int
language plpgsql security definer set search_path = ''
as $$
declare q public.quizzes%rowtype; t record; n int := 0;
begin
  q := public.quiz_writable(p_quiz);
  for t in update public.quiz_attempts set is_published = true
            where quiz_id = p_quiz and status = 'graded' and not is_published returning id, student_id loop
    perform public.notify_pref(t.student_id, 'quiz_result', left(q.title, 150) || ': result published', null,
      '/classes/' || q.class_id || '/quizzes/' || p_quiz);
    n := n + 1;
  end loop;
  perform public.log_audit('quiz_results_published', 'quiz', p_quiz, jsonb_build_object('count', n));
  return n;
end;
$$;

-- ------------------------------------------------------------------ the gradebook now includes quizzes
-- Best published attempt counts. Same columns as before, item_kind 'quiz'.
create or replace function public.my_gradebook(p_class uuid)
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
  union all
  select 'quiz'::text, z.id, z.title::text, z.closes_at,
         (select coalesce(sum(i.points), 0) from public.quiz_items i where i.quiz_id = z.id),
         (select max(coalesce(t.auto_points, 0) + coalesce(t.manual_points, 0)) from public.quiz_attempts t
           where t.quiz_id = z.id and t.student_id = me and t.is_published),
         coalesce((select t.status from public.quiz_attempts t where t.quiz_id = z.id and t.student_id = me
                    order by t.attempt_no desc limit 1), 'missing')::text,
         (select case when count(*) >= 3 then round(avg(b.best), 2) end
            from (select max(coalesce(t.auto_points, 0) + coalesce(t.manual_points, 0)) as best
                    from public.quiz_attempts t where t.quiz_id = z.id and t.is_published group by t.student_id) b)
    from public.quizzes z where z.class_id = p_class and z.deleted_at is null and z.status <> 'draft'
  order by 4;
end;
$$;

create or replace function public.class_gradebook(p_class uuid)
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
  union all
  select m.user_id, u.full_name::text, 'quiz'::text, z.id, z.title::text,
         (select coalesce(sum(i.points), 0) from public.quiz_items i where i.quiz_id = z.id),
         b.pts, coalesce(b.st, 'missing')::text, coalesce(b.pub, false), z.closes_at
    from public.class_members m join public.users u on u.id = m.user_id
    cross join public.quizzes z
    left join lateral (
      select coalesce(t.auto_points, 0) + coalesce(t.manual_points, 0) as pts, t.status as st, t.is_published as pub
        from public.quiz_attempts t
       where t.quiz_id = z.id and t.student_id = m.user_id and t.status = 'graded'
       order by coalesce(t.auto_points, 0) + coalesce(t.manual_points, 0) desc limit 1) b on true
   where m.class_id = p_class and m.status = 'active' and m.role = 'student'
     and z.class_id = p_class and z.deleted_at is null and z.status <> 'draft'
  order by 2, 10;
end;
$$;

create or replace function public.my_upcoming()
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
  union all
  select 'quiz'::text, z.id, z.class_id, co.code::text, z.title::text, z.closes_at,
         exists (select 1 from public.quiz_attempts t where t.quiz_id = z.id and t.student_id = me and t.status <> 'in_progress')
    from public.quizzes z
    join public.class_members m on m.class_id = z.class_id and m.user_id = me and m.status = 'active' and m.role = 'student'
    join public.classes k on k.id = z.class_id and k.status = 'active'
    join public.courses co on co.id = k.course_id
   where z.deleted_at is null and z.status = 'published' and z.closes_at between now() and now() + interval '30 days'
  order by 6;
end;
$$;

-- ------------------------------------------------------------------ grants
revoke all on function
  public.create_module(uuid, text), public.delete_module(uuid),
  public.add_lesson(uuid, text, text, text, text, boolean), public.publish_lesson(uuid, boolean), public.delete_lesson(uuid),
  public.mark_lesson_done(uuid, boolean), public.my_progress(uuid),
  public.l3_check_question(text, text, jsonb, text, text), public.l3_check_quiz(text, text, int, timestamptz, timestamptz, int),
  public.add_question(uuid, text, text, jsonb, text, text), public.update_question(uuid, text, jsonb, text, text),
  public.delete_question(uuid),
  public.create_quiz(uuid, text, text, int, timestamptz, timestamptz, int, boolean),
  public.update_quiz(uuid, text, text, int, timestamptz, timestamptz, int, boolean),
  public.set_quiz_items(uuid, jsonb), public.publish_quiz(uuid), public.close_quiz(uuid), public.delete_quiz(uuid),
  public.start_attempt(uuid), public.attempt_questions(uuid), public.save_answer(uuid, uuid, text),
  public.submit_attempt(uuid), public.my_attempts(uuid), public.review_attempt(uuid),
  public.quiz_attempts_of(uuid), public.grade_short_answer(uuid, uuid, numeric, text), public.publish_quiz_results(uuid)
  from public, anon;
grant execute on function
  public.create_module(uuid, text), public.delete_module(uuid),
  public.add_lesson(uuid, text, text, text, text, boolean), public.publish_lesson(uuid, boolean), public.delete_lesson(uuid),
  public.mark_lesson_done(uuid, boolean), public.my_progress(uuid),
  public.add_question(uuid, text, text, jsonb, text, text), public.update_question(uuid, text, jsonb, text, text),
  public.delete_question(uuid),
  public.create_quiz(uuid, text, text, int, timestamptz, timestamptz, int, boolean),
  public.update_quiz(uuid, text, text, int, timestamptz, timestamptz, int, boolean),
  public.set_quiz_items(uuid, jsonb), public.publish_quiz(uuid), public.close_quiz(uuid), public.delete_quiz(uuid),
  public.start_attempt(uuid), public.attempt_questions(uuid), public.save_answer(uuid, uuid, text),
  public.submit_attempt(uuid), public.my_attempts(uuid), public.review_attempt(uuid),
  public.quiz_attempts_of(uuid), public.grade_short_answer(uuid, uuid, numeric, text), public.publish_quiz_results(uuid)
  to authenticated;
