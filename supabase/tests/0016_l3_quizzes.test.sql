begin;
select no_plan();
-- Users: a..01 s1, a..02 s2, a..03 teacher, a..04 staff, a..05 outsider (not in the class).

create or replace function pg_temp.as_user(uid text) returns void language plpgsql as $f$
begin
  perform set_config('request.jwt.claims', json_build_object('sub', uid, 'role', 'authenticated')::text, true);
  set local role authenticated;
end $f$;
create temp table ids (k text primary key, v text);
grant all on ids to public;
create function pg_temp.id(k text) returns text language sql stable as $f$ select v from ids where k = $1 $f$;

insert into public.users (id, email, student_id, full_name, status)
  values ('a0000000-0000-0000-0000-000000000005', 'outsider@example.test', '00000005', 'Fake Outsider', 'active');
insert into public.user_roles (user_id, role_id) select 'a0000000-0000-0000-0000-000000000003', id from public.roles where code = 'teacher';
insert into public.courses (id, code, title) values ('c0000000-0000-0000-0000-000000000001', 'CSE221', 'Fake Algorithms');
insert into public.classes (id, course_id, teacher_id, section, term, join_code)
  values ('c1000000-0000-0000-0000-000000000001', 'c0000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000003', '1', 'Spring 2027', 'TESTCODE');
insert into public.class_members (class_id, user_id, role) values
  ('c1000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000003', 'teacher'),
  ('c1000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000001', 'student'),
  ('c1000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000002', 'student');
insert into ids values ('class', 'c1000000-0000-0000-0000-000000000001');

select is((select count(*)::int from pg_class c join pg_namespace n on n.oid = c.relnamespace
            where n.nspname = 'public' and c.relname in ('lesson_modules','lessons','lesson_progress','quiz_questions','quizzes',
              'quiz_items','quiz_attempts','quiz_answers') and c.relrowsecurity), 8, 'RLS on for all 8 L3 tables');
select is((select count(*)::int from cron.job where jobname = 'quiz-expire'), 1, 'the expiry job is scheduled');

-- ================================================================ lessons
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.create_module(pg_temp.id('class')::uuid, 'Week 1') $$, '42501', null, 'a student cannot create a module');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
insert into ids select 'mod', public.create_module(pg_temp.id('class')::uuid, 'Week 1');
select throws_ok($$ select public.add_lesson(pg_temp.id('mod')::uuid, 'L', 'link', null, 'http://insecure.example') $$, '22023', 'invalid_link', 'a lesson link must be https');
insert into ids select 'les', public.add_lesson(pg_temp.id('mod')::uuid, 'Intro', 'text', 'Read this first');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.lessons), 0, 'a student does not see an unpublished lesson');
select throws_ok($$ select public.mark_lesson_done(pg_temp.id('les')::uuid) $$, 'P0002', 'not_found', 'cannot tick an unpublished lesson');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.publish_lesson(pg_temp.id('les')::uuid) $$, 'teacher publishes the lesson');
reset role;
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000001' and type = 'lesson_new'), 1, 'the student was told');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.lessons), 1, 'now the student sees it');
select lives_ok($$ select public.mark_lesson_done(pg_temp.id('les')::uuid) $$, 'tick done');
select is((select lessons_done from public.my_progress(pg_temp.id('class')::uuid)), 1, 'progress counts it');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.lesson_progress), 0, 'another student cannot read my progress');
reset role;

-- ================================================================ question bank
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.add_question(pg_temp.id('class')::uuid, 'mcq', 'Pick', '["a"]'::jsonb, '0') $$, '22023', 'invalid_options', 'mcq needs 2 or more options');
select throws_ok($$ select public.add_question(pg_temp.id('class')::uuid, 'mcq', 'Pick', '["a","b"]'::jsonb, '2') $$, '22023', 'invalid_correct', 'the correct index must exist');
select throws_ok($$ select public.add_question(pg_temp.id('class')::uuid, 'true_false', 'T?', null, 'maybe') $$, '22023', 'invalid_correct', 'true/false answers are checked');
insert into ids select 'q1', public.add_question(pg_temp.id('class')::uuid, 'mcq', '2 + 2 = ?', '["3","4","5"]'::jsonb, '1', 'SECRETEXPL four');
insert into ids select 'q2', public.add_question(pg_temp.id('class')::uuid, 'true_false', 'The sky is green.', null, 'false');
insert into ids select 'q3', public.add_question(pg_temp.id('class')::uuid, 'short', 'Define a stack.', null, 'SECRETANSWER lifo');
select is((select count(*)::int from public.quiz_questions), 3, 'the teacher reads the bank');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.quiz_questions), 0, 'a student cannot read the question bank');
select throws_ok($$ select count(*) from public.quiz_attempts where auto_points is not null $$, '42501', null, 'a student cannot read the points columns of attempts');
select throws_ok($$ select public.add_question(pg_temp.id('class')::uuid, 'short', 'x') $$, '42501', null, 'a student cannot add a question');
reset role;

-- ================================================================ quiz setup
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.create_quiz(pg_temp.id('class')::uuid, 'Q', '', 20, now(), now() - interval '1 hour') $$, '22023', 'invalid_window', 'closing before opening is refused');
insert into ids select 'z1', public.create_quiz(pg_temp.id('class')::uuid, 'Quiz 1', 'Be quick', 20, now() - interval '1 hour', now() + interval '1 day', 1, false);
select throws_ok($$ select public.publish_quiz(pg_temp.id('z1')::uuid) $$, '22023', 'invalid_items', 'a quiz with no questions cannot be published');
select lives_ok($$ select public.set_quiz_items(pg_temp.id('z1')::uuid, jsonb_build_array(
   jsonb_build_object('question_id', pg_temp.id('q1'), 'points', 2),
   jsonb_build_object('question_id', pg_temp.id('q2'), 'points', 1),
   jsonb_build_object('question_id', pg_temp.id('q3'), 'points', 5))) $$, 'set the items');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.quizzes), 0, 'a student does not see a draft quiz');
select throws_ok($$ select public.start_attempt(pg_temp.id('z1')::uuid) $$, 'P0002', 'not_found', 'cannot start a draft quiz');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.publish_quiz(pg_temp.id('z1')::uuid) $$, 'teacher publishes');
select throws_ok($$ select public.set_quiz_items(pg_temp.id('z1')::uuid, '[]'::jsonb) $$, '22023', 'invalid_status', 'items are locked once published');
select throws_ok($$ select public.start_attempt(pg_temp.id('z1')::uuid) $$, 'P0002', 'not_found', 'the teacher cannot take the quiz');
reset role;
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000001' and type = 'quiz_new'), 1, 'the student was told about the quiz');

-- ================================================================ outsider
select pg_temp.as_user('a0000000-0000-0000-0000-000000000005');
select throws_ok($$ select public.start_attempt(pg_temp.id('z1')::uuid) $$, 'P0002', 'not_found', 'a non-member cannot start');
reset role;

-- ================================================================ student 1 takes the quiz
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
insert into ids select 'at1', attempt_id::text from public.start_attempt(pg_temp.id('z1')::uuid);
select is((select count(*)::int from public.attempt_questions(pg_temp.id('at1')::uuid)), 3, 'three questions come back');
select is(position('SECRET' in coalesce((select string_agg(row_to_json(q)::text, '') from public.attempt_questions(pg_temp.id('at1')::uuid) q), '')), 0,
  'no correct answer and no explanation in what a student gets');
select is((select attempt_id::text from public.start_attempt(pg_temp.id('z1')::uuid)), pg_temp.id('at1'), 'starting again resumes the same attempt');
select lives_ok($$ select public.save_answer(pg_temp.id('at1')::uuid, pg_temp.id('q1')::uuid, '1') $$, 'save a right answer');
select lives_ok($$ select public.save_answer(pg_temp.id('at1')::uuid, pg_temp.id('q2')::uuid, 'true') $$, 'save a wrong answer');
select lives_ok($$ select public.save_answer(pg_temp.id('at1')::uuid, pg_temp.id('q3')::uuid, 'Last in first out') $$, 'save a short answer');
select throws_ok($$ select public.save_answer(pg_temp.id('at1')::uuid, gen_random_uuid(), 'x') $$, 'P0002', 'not_found', 'a question outside the quiz is refused');
reset role;
select ok((select due_at <= now() + interval '20 minutes' from public.quiz_attempts where id = pg_temp.id('at1')::uuid), 'the server set due_at from the duration');
-- time runs out (one transaction, so move due_at into the past)
update public.quiz_attempts set due_at = now() - interval '1 minute' where id = pg_temp.id('at1')::uuid;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.save_answer(pg_temp.id('at1')::uuid, pg_temp.id('q1')::uuid, '0') $$, '22023', 'closed', 'no answer is saved after due_at');
reset role;
update public.quiz_attempts set due_at = now() + interval '5 minutes' where id = pg_temp.id('at1')::uuid;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select r_status from public.submit_attempt(pg_temp.id('at1')::uuid)), 'submitted', 'a quiz with a short question waits for the teacher');
select is((select r_points from public.submit_attempt(pg_temp.id('at1')::uuid)), null, 'no points are shown before publishing');
select throws_ok($$ select * from public.review_attempt(pg_temp.id('at1')::uuid) $$, '22023', 'not_published', 'no review before the result is published');
select throws_ok($$ select public.start_attempt(pg_temp.id('z1')::uuid) $$, '22023', 'attempts_used', 'only one attempt is allowed');
select throws_ok($$ select public.save_answer(pg_temp.id('at1')::uuid, pg_temp.id('q1')::uuid, '0') $$, '22023', 'closed', 'no change after submitting');
reset role;
select is((select auto_points from public.quiz_attempts where id = pg_temp.id('at1')::uuid), 2.00, 'multiple choice right = 2, true/false wrong = 0 (auto 2)');

-- ================================================================ teacher grades the short answer
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select * from public.quiz_attempts_of(pg_temp.id('z1')::uuid) $$, '42501', 'not_allowed', 'a student cannot list attempts');
select throws_ok($$ select * from public.review_attempt(pg_temp.id('at1')::uuid) $$, 'P0002', 'not_found', 'a student cannot read someone elses attempt');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select is((select count(*)::int from public.quiz_attempts_of(pg_temp.id('z1')::uuid)), 1, 'the teacher lists attempts');
select is((select count(*)::int from public.review_attempt(pg_temp.id('at1')::uuid) where needs_grading), 1, 'one answer needs grading');
select throws_ok($$ select public.grade_short_answer(pg_temp.id('at1')::uuid, pg_temp.id('q3')::uuid, 6, 'x') $$, '22023', 'invalid_points', 'points above the item maximum are refused');
select throws_ok($$ select public.grade_short_answer(pg_temp.id('at1')::uuid, pg_temp.id('q1')::uuid, 1, 'x') $$, 'P0002', 'not_found', 'only short questions are graded by hand');
select lives_ok($$ select public.grade_short_answer(pg_temp.id('at1')::uuid, pg_temp.id('q3')::uuid, 4, 'Good') $$, 'teacher grades the short answer');
select is((select status from public.quiz_attempts where id = pg_temp.id('at1')::uuid), 'graded', 'all parts are graded now');
select is((select manual_points from public.quiz_attempts_of(pg_temp.id('z1')::uuid) where attempt_id = pg_temp.id('at1')::uuid), 4.00, 'manual points saved (read through the function)');
select is(public.publish_quiz_results(pg_temp.id('z1')::uuid), 1, 'one result published');
reset role;
select is((select count(*)::int from public.audit_logs where action = 'quiz_grade_set'), 1, 'the grade change is in the audit log');
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000001' and type = 'quiz_result'), 1, 'the student was told');

select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select points from public.my_attempts(pg_temp.id('z1')::uuid)), 6.00, 'the student now sees 6 of 8');
select is((select max_points from public.my_attempts(pg_temp.id('z1')::uuid)), 8.00, 'the maximum is 8');
select is((select count(*)::int from public.review_attempt(pg_temp.id('at1')::uuid)), 3, 'review has 3 rows');
select is((select count(*)::int from public.review_attempt(pg_temp.id('at1')::uuid) where correct is not null), 0, 'correct answers stay hidden while show_answers is off');
select is((select points from public.my_gradebook(pg_temp.id('class')::uuid) where item_kind = 'quiz'), 6.00, 'the quiz is in my gradebook');
select is((select count(*)::int from public.my_upcoming() where item_kind = 'quiz'), 1, 'the quiz is in upcoming');
reset role;

-- show_answers on a closed quiz reveals the answers
update public.quizzes set show_answers = true, status = 'closed' where id = pg_temp.id('z1')::uuid;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.review_attempt(pg_temp.id('at1')::uuid) where correct is not null), 3, 'after closing, with show_answers on, the answers show');
reset role;

-- ================================================================ an all-automatic quiz is final at once
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
insert into ids select 'z2', public.create_quiz(pg_temp.id('class')::uuid, 'Quick MCQ', '', 5, now() - interval '1 hour', now() + interval '1 day', 2, false);
select public.set_quiz_items(pg_temp.id('z2')::uuid, jsonb_build_array(jsonb_build_object('question_id', pg_temp.id('q1'), 'points', 2)));
select public.publish_quiz(pg_temp.id('z2')::uuid);
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
insert into ids select 'at2', attempt_id::text from public.start_attempt(pg_temp.id('z2')::uuid);
select public.save_answer(pg_temp.id('at2')::uuid, pg_temp.id('q1')::uuid, '1');
select is((select r_status from public.submit_attempt(pg_temp.id('at2')::uuid)), 'graded', 'no short question: graded at once');
select is((select r_points from public.submit_attempt(pg_temp.id('at2')::uuid)), 2.00, 'and the score is shown at once');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.update_question(pg_temp.id('q1')::uuid, 'changed', '["a","b"]'::jsonb, '0') $$, '22023', 'in_use', 'a question with answers cannot change');
select throws_ok($$ select public.delete_quiz(pg_temp.id('z2')::uuid) $$, '22023', 'has_attempts', 'a quiz with attempts cannot be deleted');
reset role;

-- ================================================================ time runs out without a submit
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
insert into ids select 'at3', attempt_id::text from public.start_attempt(pg_temp.id('z2')::uuid);
select public.save_answer(pg_temp.id('at3')::uuid, pg_temp.id('q1')::uuid, '1');
reset role;
update public.quiz_attempts set due_at = now() - interval '1 minute' where id = pg_temp.id('at3')::uuid;
select is(public.expire_attempts(), 1, 'the expiry job finishes one overdue attempt');
select is((select status from public.quiz_attempts where id = pg_temp.id('at3')::uuid), 'graded', 'and grades what was saved');
select is((select auto_points from public.quiz_attempts where id = pg_temp.id('at3')::uuid), 2.00, 'the saved answer counted');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.expire_attempts() $$, '42501', null, 'a client cannot call the expiry job');
reset role;

select * from finish();
rollback;
