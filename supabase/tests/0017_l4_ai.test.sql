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
            where n.nspname = 'public' and c.relname in ('class_ai_settings','ai_grade_drafts','ai_quiz_drafts','ai_study_asks','ai_usage')
              and c.relrowsecurity), 5, 'RLS on for all 5 L4 tables');

-- ================================================================ fixtures: an assignment, two submissions, materials
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
insert into ids select 'a1', public.create_assignment(pg_temp.id('class')::uuid, 'Stacks', 'Explain a stack', now() + interval '2 days', 10);
select public.publish_assignment(pg_temp.id('a1')::uuid);
select public.add_material(pg_temp.id('class')::uuid, 'Notes', 'text', null, null, 'Stacks are LIFO', null, true);
select public.add_material(pg_temp.id('class')::uuid, 'Draft notes', 'text', null, null, 'SECRETDRAFT exam answers', null, false);
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
insert into ids select 's1', (public.submit_assignment(pg_temp.id('a1')::uuid, 'A stack is last in first out')).r_submission_id;
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
insert into ids select 's2', (public.submit_assignment(pg_temp.id('a1')::uuid, 'Stack: push and pop')).r_submission_id;
reset role;

-- ================================================================ settings start OFF; only the teacher changes them
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.request_ai_grade(pg_temp.id('s1')::uuid) $$, '22023', 'ai_disabled', 'AI grading is off by default');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.set_class_ai_settings(pg_temp.id('class')::uuid, true, true, true) $$, '42501', null, 'a student cannot change the AI settings');
select throws_ok($$ select public.request_ai_grade(pg_temp.id('s1')::uuid) $$, '42501', null, 'a student cannot ask for a grade draft');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.set_class_ai_settings(pg_temp.id('class')::uuid, true, true, true) $$, 'the teacher turns the features on');
reset role;
select is((select count(*)::int from public.audit_logs where action = 'class_ai_settings_changed'), 1, 'the change is audited');

-- ================================================================ grading drafts need the teacher's consent
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.request_ai_grade(pg_temp.id('s1')::uuid) $$, '22023', 'consent_required', 'no ai_grading consent, no draft');
reset role;
insert into public.consents (user_id, purpose, policy_version, granted) values ('a0000000-0000-0000-0000-000000000003', 'ai_grading', 'draft-0', true);
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
insert into ids select 'd1', public.request_ai_grade(pg_temp.id('s1')::uuid);
select throws_ok($$ select public.request_ai_grade(pg_temp.id('s1')::uuid) $$, '22023', 'already_requested', 'one active draft per submission');
select is((select count(*)::int from public.ai_grade_drafts), 1, 'the teacher sees the draft row');
reset role;
select is((select payload ->> 'user_id' from public.jobs where type = 'ai_grade_draft' and payload ->> 'draft_id' = pg_temp.id('d1')), 'a0000000-0000-0000-0000-000000000003', 'a job was queued');
select is((select count(*)::int from public.jobs j, jsonb_object_keys(j.payload) k where j.type = 'ai_grade_draft' and k not in ('draft_id', 'user_id')), 0,
  'the job payload carries ids only, no text');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.ai_grade_drafts), 0, 'a student never sees a draft');
reset role;

-- ================================================================ the worker's input has no student identity
set local role service_role;
select is((select answer from public.ai_grade_input(pg_temp.id('d1')::uuid)), 'A stack is last in first out', 'the worker gets the answer');
select is(position((select full_name from public.users where id = 'a0000000-0000-0000-0000-000000000001') in
  (select row_to_json(i)::text from public.ai_grade_input(pg_temp.id('d1')::uuid) i)), 0, 'and not the student name');
select is(position('@' in (select row_to_json(i)::text from public.ai_grade_input(pg_temp.id('d1')::uuid) i)), 0, 'and no email address');
select lives_ok($$ select public.start_ai_grade(pg_temp.id('d1')::uuid) $$, 'worker marks it running');
select throws_ok($$ select public.complete_ai_grade(pg_temp.id('d1')::uuid, 11, 'x', null, '{}', 'fake') $$, '22023', 'invalid_points', 'points above the maximum are refused');
select lives_ok($$ select public.complete_ai_grade(pg_temp.id('d1')::uuid, 7, 'Good but short', '[]'::jsonb, '{}', 'fake') $$, 'the draft is stored');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.complete_ai_grade(pg_temp.id('d1')::uuid, 7, 'x', null, '{}', 'fake') $$, '42501', null, 'a client cannot write a draft');
select is((select count(*)::int from public.grades), 0, 'a draft is not a grade');

-- ================================================================ accepting goes through grade_submission and stays unpublished
select throws_ok($$ select public.accept_ai_grade(pg_temp.id('d1')::uuid, 11) $$, '22023', 'invalid_points', 'the teacher cannot accept points above the maximum');
select lives_ok($$ select public.accept_ai_grade(pg_temp.id('d1')::uuid, 8, 'Good, add an example') $$, 'the teacher accepts with edits');
select is((select points from public.grades where submission_id = pg_temp.id('s1')::uuid), 8.00, 'the grade has the edited points');
select is((select is_published from public.grades where submission_id = pg_temp.id('s1')::uuid), false, 'the grade is NOT published');
select throws_ok($$ select public.accept_ai_grade(pg_temp.id('d1')::uuid) $$, '22023', 'invalid_status', 'a draft is accepted once');
reset role;
select is((select edited from public.ai_grade_drafts where id = pg_temp.id('d1')::uuid), true, 'the draft remembers it was edited');
select is((select count(*)::int from public.audit_logs where action in ('ai_grade_accepted', 'grade_set')), 2, 'accepting is in the audit log (draft and grade)');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.grades), 0, 'the student cannot see the grade yet');
reset role;

-- rejecting
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
insert into ids select 'd2', public.request_ai_grade(pg_temp.id('s2')::uuid);
reset role;
set local role service_role;
select public.complete_ai_grade(pg_temp.id('d2')::uuid, 3, 'Thin', null, '{possible_injection}', 'fake');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.reject_ai_grade(pg_temp.id('d2')::uuid) $$, 'the teacher rejects a draft');
select is((select count(*)::int from public.grades where submission_id = pg_temp.id('s2')::uuid), 0, 'a rejected draft leaves no grade');
reset role;

-- ================================================================ quiz question drafts
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.request_ai_quiz(pg_temp.id('class')::uuid, 'Stacks', 11) $$, '22023', 'invalid_count', 'count is 1 to 10');
select throws_ok($$ select public.request_ai_quiz(pg_temp.id('class')::uuid, 'ab', 3) $$, '22023', 'invalid_topic', 'a topic is needed');
insert into ids select 'qd', public.request_ai_quiz(pg_temp.id('class')::uuid, 'Stacks and queues', 3, 'mixed');
reset role;
set local role service_role;
select throws_ok($$ select public.complete_ai_quiz(pg_temp.id('qd')::uuid, '[{"kind":"mcq","prompt":"P","options":["a","b"],"correct":"5"}]'::jsonb, 'fake') $$,
  '22023', 'invalid_correct', 'an invalid draft question is refused');
select lives_ok($$ select public.complete_ai_quiz(pg_temp.id('qd')::uuid,
  '[{"kind":"mcq","prompt":"What is LIFO?","options":["Stack","Queue"],"correct":"0","explanation":"x"},
    {"kind":"true_false","prompt":"A queue is LIFO.","correct":"false"}]'::jsonb, 'fake') $$, 'a valid draft is stored');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select is((select count(*)::int from public.quiz_questions), 0, 'nothing is in the question bank yet');
select lives_ok($$ select public.approve_ai_question(pg_temp.id('qd')::uuid, 0) $$, 'the teacher approves question 1');
select throws_ok($$ select public.approve_ai_question(pg_temp.id('qd')::uuid, 0) $$, '22023', 'already_approved', 'not twice');
select throws_ok($$ select public.approve_ai_question(pg_temp.id('qd')::uuid, 5) $$, '22023', 'invalid_index', 'bad index');
select is((select count(*)::int from public.quiz_questions), 1, 'only the approved question is in the bank');
reset role;
select is((select count(*)::int from public.quiz_items), 0, 'no question joined a quiz by itself');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.ai_quiz_drafts), 0, 'a student cannot see quiz drafts');
select throws_ok($$ select public.approve_ai_question(pg_temp.id('qd')::uuid, 1) $$, '42501', null, 'a student cannot approve');
reset role;

-- ================================================================ study assistant
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select public.ask_class_ai(pg_temp.id('class')::uuid, 'What is a stack?') $$, '22023', 'consent_required', 'a student needs ai_processing consent');
reset role;
insert into public.consents (user_id, purpose, policy_version, granted) values ('a0000000-0000-0000-0000-000000000002', 'ai_processing', 'draft-0', true);
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
insert into ids select 'ask', public.ask_class_ai(pg_temp.id('class')::uuid, 'What is a stack?');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000005');
select throws_ok($$ select public.ask_class_ai(pg_temp.id('class')::uuid, 'What is a stack?') $$, 'P0002', 'not_found', 'a non-member cannot ask');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.ai_study_asks), 0, 'another student cannot read my question');
reset role;
set local role service_role;
select ok((select count(*) from public.ai_study_input(pg_temp.id('ask')::uuid) where body like '%LIFO%') >= 1, 'the worker gets the published notes');
select is((select count(*)::int from public.ai_study_input(pg_temp.id('ask')::uuid) where body like '%SECRETDRAFT%'), 0, 'but not an unpublished draft');
select is((select count(*)::int from public.ai_study_input(pg_temp.id('ask')::uuid) where body like '%last in first out%' or body like '%push and pop%'), 0, 'and never a student submission');
select lives_ok($$ select public.complete_ai_study(pg_temp.id('ask')::uuid, 'A stack is LIFO. [1]', '[{"title":"Notes"}]'::jsonb) $$, 'the answer is stored');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select status from public.ai_study_asks where id = pg_temp.id('ask')::uuid), 'ready', 'the student sees their answer');
select is((select used from public.my_ai_usage(pg_temp.id('class')::uuid) where kind = 'study'), 1, 'my usage counts one study question');
reset role;

-- ================================================================ daily limit
insert into public.ai_usage (user_id, class_id, kind)
  select 'a0000000-0000-0000-0000-000000000003', pg_temp.id('class')::uuid, 'quiz' from generate_series(1, 20);
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.request_ai_quiz(pg_temp.id('class')::uuid, 'Another topic', 2) $$, 'P0001', 'rate_limited', 'the daily limit stops more quiz drafts');
select throws_ok($$ select count(*) from public.ai_usage $$, '42501', null, 'usage rows are not readable by clients');
reset role;

-- ================================================================ consent withdrawn: the newest row wins
-- one transaction shares one now(), so the withdrawal gets an explicit later time
insert into public.consents (user_id, purpose, policy_version, granted, granted_at) values ('a0000000-0000-0000-0000-000000000003', 'ai_grading', 'draft-0', false, now() + interval '1 second');
select is(public.l4_consent('a0000000-0000-0000-0000-000000000003', 'ai_grading'), false, 'withdrawing consent takes effect at once');

select * from finish();
rollback;
