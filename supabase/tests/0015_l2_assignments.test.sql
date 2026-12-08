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

-- fixtures as the database owner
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
            where n.nspname = 'public' and c.relname in ('assignments','assignment_rubric_items','submissions','submission_files',
              'submission_history','grades','exams','exam_scores') and c.relrowsecurity), 8, 'RLS on for all 8 L2 tables');

-- ================================================================ create and publish
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.create_assignment(pg_temp.id('class')::uuid, 'x', 'y', now() + interval '2 days', 10) $$, '42501', null, 'a student cannot create an assignment');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.create_assignment(pg_temp.id('class')::uuid, 'HW', 'y', now() + interval '2 days', 10, 'text', false, 0, false, '[{"label":"A","max_points":4}]'::jsonb) $$,
  '22023', 'invalid_rubric', 'a rubric that does not add up to max_points is refused');
insert into ids select 'a1', public.create_assignment(pg_temp.id('class')::uuid, 'Homework 1', 'Solve it', now() + interval '25 hours', 10, 'text', false, 20, false,
  '[{"label":"Method","max_points":6},{"label":"Answer","max_points":4}]'::jsonb);
select is((select count(*)::int from public.assignment_rubric_items where assignment_id = pg_temp.id('a1')::uuid), 2, 'rubric saved');
select is((select count(*)::int from public.jobs where type like 'assignment_due_%'), 0, 'a draft queues no reminders');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.assignments), 0, 'a student does not see a draft');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.publish_assignment(pg_temp.id('a1')::uuid) $$, 'teacher publishes (due in 25 hours)');
reset role;
select is((select count(*)::int from public.jobs where type = 'assignment_due_24h' and status = 'queued' and payload ->> 'id' = pg_temp.id('a1')), 1, '24h reminder job queued (due is 25h away)');
select is((select count(*)::int from public.jobs where type = 'assignment_due_1h' and status = 'queued' and payload ->> 'id' = pg_temp.id('a1')), 1, '1h reminder job queued');
select is((select count(*)::int from public.notifications where type = 'assignment_new'), 2, 'both students were told');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000005');
select is((select count(*)::int from public.assignments), 0, 'a non-member sees no assignment');
select throws_ok($$ select * from public.submit_assignment(pg_temp.id('a1')::uuid, 'hi') $$, '42501', null, 'a non-member cannot submit');
reset role;

-- ================================================================ submit
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.assignments), 1, 'a member sees the published assignment');
select throws_ok($$ insert into public.submissions (assignment_id, student_id, status) values (pg_temp.id('a1')::uuid, 'a0000000-0000-0000-0000-000000000001', 'submitted') $$,
  '42501', null, 'a student cannot insert a submission directly');
select throws_ok($$ select * from public.submit_assignment(pg_temp.id('a1')::uuid, '  ') $$, '22023', 'invalid_submission', 'an empty answer is refused');
select is((select r_status from public.submit_assignment(pg_temp.id('a1')::uuid, 'My answer')), 'submitted', 'on time: submitted');
select throws_ok($$ select * from public.submit_assignment(pg_temp.id('a1')::uuid, 'Again') $$, '22023', 'already_submitted', 'resubmit refused when not allowed');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.submissions), 0, 'student two cannot see student one''s submission');
reset role;

-- ================================================================ late rule uses the server clock
update public.assignments set due_at = now() - interval '1 hour' where id = pg_temp.id('a1')::uuid;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select * from public.submit_assignment(pg_temp.id('a1')::uuid, 'Late answer') $$, '22023', 'late_not_allowed', 'late work refused when late is off');
reset role;
update public.assignments set allow_late = true where id = pg_temp.id('a1')::uuid;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select r_status from public.submit_assignment(pg_temp.id('a1')::uuid, 'Late answer')), 'late', 'late work accepted as late when allowed');
reset role;

-- ================================================================ grading: the student sees nothing until published
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.grade_submission((select id from public.submissions limit 1), 10) $$, '42501', null, 'a student cannot grade');
select throws_ok($$ insert into public.grades (submission_id, points, graded_by) values ((select id from public.submissions limit 1), 10, 'a0000000-0000-0000-0000-000000000001') $$,
  '42501', null, 'a student cannot write grades directly');
select throws_ok($$ update public.grades set points = 10 $$, '42501', null, 'a student cannot write grades.points');
reset role;
insert into ids select 's1', id::text from public.submissions where student_id = 'a0000000-0000-0000-0000-000000000001';
insert into ids select 's2', id::text from public.submissions where student_id = 'a0000000-0000-0000-0000-000000000002';
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.grade_submission(pg_temp.id('s1')::uuid, 11) $$, '22023', 'invalid_points', 'points above max are refused');
select throws_ok($$ select public.grade_submission(pg_temp.id('s1')::uuid, -1) $$, '22023', 'invalid_points', 'negative points are refused');
select lives_ok($$ select public.grade_submission(pg_temp.id('s1')::uuid, 8, 'Good', '[{"item":"Method","points":5}]'::jsonb) $$, 'teacher grades');
select is((select points from public.grades where submission_id = pg_temp.id('s1')::uuid), 8::numeric, 'points stored');
select lives_ok($$ select public.grade_submission(pg_temp.id('s2')::uuid, 10, null, null, true) $$, 'teacher grades the late one with the penalty on');
select is((select points from public.grades where submission_id = pg_temp.id('s2')::uuid), 8.00::numeric, '20 percent penalty: 10 becomes 8.00');
select lives_ok($$ select public.grade_submission(pg_temp.id('s1')::uuid, 9, 'Better') $$, 'teacher changes a grade');
reset role;
select is((select count(*)::int from public.audit_logs where action = 'grade_changed'
            and (meta ->> 'old_points')::numeric = 8 and (meta ->> 'new_points')::numeric = 9), 1, 'the change has an audit row with old and new points');
select is((select count(*)::int from public.audit_logs where action = 'grade_set'), 2, 'each first grade has an audit row');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.grades), 0, 'an unpublished grade is invisible to the student');
select is((select points from public.my_submission(pg_temp.id('a1')::uuid)), null, 'my_submission hides unpublished points');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select is((select public.publish_grades(pg_temp.id('a1')::uuid)), 2, 'teacher publishes two grades');
reset role;
select is((select count(*)::int from public.notifications where type = 'grade_published' and (body is not null or title ~ '[0-9]\.?[0-9]* ?(/|points)')), 0, 'the notice carries no points');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.grades), 1, 'now the student sees only their own grade');
select is((select points from public.my_submission(pg_temp.id('a1')::uuid)), 9::numeric, 'and the points');
select is((select count(*)::int from public.submissions), 1, 'still only their own submission');
reset role;

-- ================================================================ resubmission keeps history
update public.assignments set allow_resubmit = true, due_at = now() + interval '1 day', allow_late = false where id = pg_temp.id('a1')::uuid;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select * from public.submit_assignment(pg_temp.id('a1')::uuid, 'v2') $$ , '22023', 'already_graded', 'a graded submission cannot be replaced unless returned');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.return_submission(pg_temp.id('s1')::uuid, 'Show your steps') $$, 'teacher returns it');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select r_version from public.submit_assignment(pg_temp.id('a1')::uuid, 'v2 with steps')), 2, 'resubmission is version 2');
reset role;
select is((select count(*)::int from public.submission_history where submission_id = pg_temp.id('s1')::uuid and version = 1 and body = 'My answer'), 1, 'version 1 is kept in history');
select is((select is_published from public.grades where submission_id = pg_temp.id('s1')::uuid), false, 'the old grade is unpublished after a resubmission');

-- ================================================================ files
insert into public.files (id, owner_id, bucket, storage_key, mime_type, size_bytes, scan_status)
  values ('f1000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000002', 'class-files', 'a0000000-0000-0000-0000-000000000002/x.exe', 'application/x-msdownload', 100, 'pending'),
         ('f1000000-0000-0000-0000-000000000002', 'a0000000-0000-0000-0000-000000000002', 'class-files', 'a0000000-0000-0000-0000-000000000002/ok.pdf', 'application/pdf', 100, 'pending');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
insert into ids select 'a2', public.create_assignment(pg_temp.id('class')::uuid, 'Report', 'Upload a PDF', now() + interval '3 days', 20, 'file');
select public.publish_assignment(pg_temp.id('a2')::uuid);
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select * from public.submit_assignment(pg_temp.id('a2')::uuid, null, array['f1000000-0000-0000-0000-000000000001']::uuid[]) $$, '22023', 'invalid_file', 'an exe is refused');
select lives_ok($$ select * from public.submit_assignment(pg_temp.id('a2')::uuid, null, array['f1000000-0000-0000-0000-000000000002']::uuid[]) $$, 'a pdf is accepted');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select is((select count(*)::int from public.submission_files_of((select id from public.submissions where assignment_id = pg_temp.id('a2')::uuid))), 0, 'the teacher sees no file until it is scanned clean');
reset role;
update public.files set scan_status = 'clean' where id = 'f1000000-0000-0000-0000-000000000002';
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select is((select count(*)::int from public.submission_files_of((select id from public.submissions where assignment_id = pg_temp.id('a2')::uuid))), 1, 'and sees it once clean');
reset role;

-- ================================================================ close and delete cancel the reminders
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.close_assignment(pg_temp.id('a2')::uuid) $$, 'close early');
reset role;
select is((select count(*)::int from public.jobs where type like 'assignment_due_%' and payload ->> 'id' = pg_temp.id('a2')), 0, 'closing cancels its jobs');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select * from public.submit_assignment(pg_temp.id('a2')::uuid, null, '{}') $$, '22023', 'closed', 'a closed assignment takes no submission');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.delete_assignment(pg_temp.id('a1')::uuid) $$, 'delete (soft)');
reset role;
select is((select count(*)::int from public.jobs where type like 'assignment_due_%' and payload ->> 'id' = pg_temp.id('a1')), 0, 'deleting cancels its jobs');

-- ================================================================ the reminder sender
insert into public.assignments (id, class_id, author_id, title, due_at, max_points, status, published_at)
  values ('d1000000-0000-0000-0000-000000000001', pg_temp.id('class')::uuid, 'a0000000-0000-0000-0000-000000000003', 'Quiz prep', now() + interval '23 hours', 5, 'published', now());
insert into public.submissions (assignment_id, student_id, body, status) values ('d1000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000001', 'done', 'submitted');
insert into public.jobs (type, payload, run_at) values ('assignment_due_24h', '{"id":"d1000000-0000-0000-0000-000000000001"}', now() - interval '1 minute');
select is((select public.send_class_reminders()), 1, 'one reminder: only the student who has not submitted');
select is((select count(*)::int from public.notifications where type = 'assignment_due' and user_id = 'a0000000-0000-0000-0000-000000000002'), 1, 'student two was reminded');
select is((select count(*)::int from public.notifications where type = 'assignment_due' and user_id = 'a0000000-0000-0000-0000-000000000001'), 0, 'student one was not');

-- ================================================================ exams
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
insert into ids select 'e1', public.create_exam(pg_temp.id('class')::uuid, 'Midterm', 'midterm', now() + interval '5 days', 90, 'Room 1', 30);
reset role;
select is((select count(*)::int from public.jobs where type in ('exam_48h', 'exam_2h') and payload ->> 'id' = pg_temp.id('e1')), 2, 'two exam reminder jobs');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.update_exam(pg_temp.id('e1')::uuid, 'Midterm', 'midterm', now() + interval '6 days', 90, 'Room 2', 30) $$, 'teacher moves the exam');
reset role;
select is((select count(*)::int from public.jobs where type = 'exam_48h' and payload ->> 'id' = pg_temp.id('e1')
            and run_at > now() + interval '3 days'), 1, 'rescheduling moves the 48h job');
select is((select count(*)::int from public.jobs where type in ('exam_48h', 'exam_2h') and payload ->> 'id' = pg_temp.id('e1')), 2, 'still exactly two jobs');
select is((select count(*)::int from public.notifications where type = 'exam_changed'), 2, 'students were told of the change');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.record_exam_scores(pg_temp.id('e1')::uuid, '[{"student_id":"a0000000-0000-0000-0000-000000000001","points":31}]'::jsonb) $$, '22023', 'invalid_points', 'exam points above max refused');
select lives_ok($$ select public.record_exam_scores(pg_temp.id('e1')::uuid, '[{"student_id":"a0000000-0000-0000-0000-000000000001","points":25},{"student_id":"a0000000-0000-0000-0000-000000000002","points":20}]'::jsonb) $$, 'scores recorded');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.exam_scores), 0, 'unpublished exam scores are invisible to the student');
select throws_ok($$ update public.exam_scores set points = 30 $$, '42501', null, 'a student cannot write exam scores');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select is((select public.publish_exam_scores(pg_temp.id('e1')::uuid)), 2, 'teacher publishes exam scores');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.exam_scores), 1, 'a student sees only their own exam score');
reset role;

-- ================================================================ gradebooks, calendar, export, staff audit
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.my_gradebook(pg_temp.id('class')::uuid) where item_kind = 'exam' and points = 25), 1, 'student gradebook shows own exam score');
select is((select max(class_average) from public.my_gradebook(pg_temp.id('class')::uuid)), null, 'no class average with fewer than 3 grades');
select throws_ok($$ select * from public.class_gradebook(pg_temp.id('class')::uuid) $$, '42501', null, 'a student cannot read the class gradebook');
select throws_ok($$ select public.export_gradebook_csv(pg_temp.id('class')::uuid) $$, '42501', null, 'a student cannot export');
select ok((select count(*) from public.my_upcoming()) >= 1, 'my_upcoming lists the exam and open work');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select ok((select count(distinct student_id) from public.class_gradebook(pg_temp.id('class')::uuid)) = 2, 'the teacher sees both students');
select matches((select public.export_gradebook_csv(pg_temp.id('class')::uuid)), '^Student,', 'csv has a header');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select ok((select count(*) from public.staff_grade_audit()) >= 3, 'staff read the grade audit trail');
select is((select count(*)::int from public.submissions), 0, 'staff see no submission rows through the table');
reset role;
select is(public.csv_cell('=1+1'), '"''=1+1"', 'csv: a formula is neutralised');

select * from finish();
rollback;
