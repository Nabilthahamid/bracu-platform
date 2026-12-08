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
            where n.nspname = 'public' and c.relname in ('attendance_sessions','attendance_marks') and c.relrowsecurity), 2, 'RLS on for both L5 tables');

-- ================================================================ open a session
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.open_attendance(pg_temp.id('class')::uuid, 'Week 1', 10) $$, '42501', null, 'a student cannot open a session');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.open_attendance(pg_temp.id('class')::uuid, '', 10) $$, '22023', 'invalid_title', 'a title is needed');
select throws_ok($$ select public.open_attendance(pg_temp.id('class')::uuid, 'Week 1', 0) $$, '22023', 'invalid_minutes', 'minutes 1 to 120');
insert into ids select 'sess', id from public.open_attendance(pg_temp.id('class')::uuid, 'Week 1', 10);
select throws_ok($$ select public.open_attendance(pg_temp.id('class')::uuid, 'Week 1 again', 10) $$, '22023', 'already_open', 'only one open session at a time');
select is((select length(code) from public.attendance_sessions_of(pg_temp.id('class')::uuid)), 5, 'the teacher sees the 5-character code while open');
select throws_ok($$ select code from public.attendance_sessions $$, '42501', null, 'the code column cannot be read directly');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select * from public.attendance_sessions_of(pg_temp.id('class')::uuid) $$, '42501', null, 'a student cannot list sessions with codes');
reset role;

-- ================================================================ marking
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.mark_attendance(pg_temp.id('sess')::uuid, 'WRONG') $$, '22023', 'wrong_code', 'a wrong code is refused');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000005');
select throws_ok($$ select public.mark_attendance(pg_temp.id('sess')::uuid, 'WRONG') $$, '42501', null, 'a non-member is refused');
reset role;
insert into ids select 'code', code from public.attendance_sessions where id = pg_temp.id('sess')::uuid;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select lives_ok($$ select public.mark_attendance(pg_temp.id('sess')::uuid, lower(pg_temp.id('code'))) $$, 'the right code (any case) marks present');
select lives_ok($$ select public.mark_attendance(pg_temp.id('sess')::uuid, pg_temp.id('code')) $$, 'marking twice is harmless');
select is((select status from public.my_attendance(pg_temp.id('class')::uuid)), 'present', 'my_attendance shows present');
select throws_ok($$ insert into public.attendance_marks (session_id, student_id, status) values (pg_temp.id('sess')::uuid, 'a0000000-0000-0000-0000-000000000002', 'present') $$, '42501', null, 'no direct writes to marks');
select is((select count(*)::int from public.attendance_marks), 1, 'a student sees only their own mark');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select is((select status from public.attendance_roster(pg_temp.id('sess')::uuid) where student_name <> '' and student_id = 'a0000000-0000-0000-0000-000000000002'), 'pending', 'an unmarked student is pending while open');
select lives_ok($$ select public.set_attendance(pg_temp.id('sess')::uuid, 'a0000000-0000-0000-0000-000000000002', 'late') $$, 'the teacher sets late by hand');
select throws_ok($$ select public.set_attendance(pg_temp.id('sess')::uuid, 'a0000000-0000-0000-0000-000000000002', 'maybe') $$, '22023', 'invalid_status', 'unknown status refused');
select throws_ok($$ select public.set_attendance(pg_temp.id('sess')::uuid, 'a0000000-0000-0000-0000-000000000003', 'present') $$, 'P0002', null, 'only students can be marked');
select lives_ok($$ select public.close_attendance(pg_temp.id('sess')::uuid) $$, 'the teacher closes the session');
select is((select code from public.attendance_sessions_of(pg_temp.id('class')::uuid)), null, 'the code is hidden once closed');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select public.mark_attendance(pg_temp.id('sess')::uuid, pg_temp.id('code')) $$, '22023', 'not_open', 'a closed session cannot be marked');
reset role;
select is((select count(*)::int from public.audit_logs where action = 'attendance_set'), 1, 'a manual change is audited');

-- a second session that nobody marks counts as absent once closed
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
insert into ids select 'sess2', id from public.open_attendance(pg_temp.id('class')::uuid, 'Week 2', 5);
select public.close_attendance(pg_temp.id('sess2')::uuid);
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select status from public.my_attendance(pg_temp.id('class')::uuid) where title = 'Week 2'), 'absent', 'no mark in a closed session means absent');
reset role;

-- ================================================================ summaries
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select attended from public.my_summary(pg_temp.id('class')::uuid)), 1, 'my_summary: attended 1');
select is((select sessions_total from public.my_summary(pg_temp.id('class')::uuid)), 2, 'my_summary: 2 closed sessions');
select throws_ok($$ select * from public.student_progress(pg_temp.id('class')::uuid, 'a0000000-0000-0000-0000-000000000002') $$, '42501', null, 'a student cannot read another student progress');
select throws_ok($$ select * from public.class_summary(pg_temp.id('class')::uuid) $$, '42501', null, 'a student cannot read the class summary');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000005');
select throws_ok($$ select * from public.my_summary(pg_temp.id('class')::uuid) $$, '42501', null, 'an outsider cannot read a summary');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select is((select count(*)::int from public.class_summary(pg_temp.id('class')::uuid)), 2, 'the teacher sees both students');
select is((select attended from public.student_progress(pg_temp.id('class')::uuid, 'a0000000-0000-0000-0000-000000000002')), 1, 'late counts as attended');
select throws_ok($$ select * from public.my_summary(pg_temp.id('class')::uuid) $$, '42501', null, 'a teacher uses class_summary, not my_summary');
reset role;

-- ================================================================ staff counts hide small numbers
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select * from public.staff_counts() $$, '42501', null, 'a student cannot read staff counts');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select is((select value from public.staff_counts() where metric = 'students_in_classes'), null, 'a count under 5 is hidden');
reset role;
select is(public.l5_small(5), 5::bigint, '5 is shown');
select is(public.l5_small(4), null, '4 is hidden');

-- ================================================================ end of term
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.end_of_term(pg_temp.id('class')::uuid) $$, '42501', null, 'a student cannot end the term');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select public.create_assignment(pg_temp.id('class')::uuid, 'HW', 'x', now() + interval '3 days', 10);
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.end_of_term(pg_temp.id('class')::uuid) $$, 'the teacher ends the term');
reset role;
select is((select status from public.classes where id = pg_temp.id('class')::uuid), 'archived', 'the class is archived');
select is((select count(*)::int from public.jobs where type = 'archive_cleanup' and status = 'queued'), 1, 'a cleanup job is queued');
select is((select count(*)::int from public.jobs where status = 'queued' and type in ('assignment_due_24h','assignment_due_1h','exam_48h','exam_2h')
            and payload ->> 'id' in (select id::text from public.assignments where class_id = pg_temp.id('class')::uuid)), 0, 'no reminder stays queued');
select is((select count(*)::int from public.audit_logs where action = 'class_end_of_term'), 1, 'the end of term is audited');
update public.jobs set run_at = now() - interval '1 minute' where type = 'archive_cleanup';
select is(public.run_archive_cleanup(), 1, 'the cleanup job runs and deletes nothing');
select is((select count(*)::int from public.attendance_marks), 2, 'marks are still there after cleanup');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.open_attendance(pg_temp.id('class')::uuid, 'Late', 5) $$, '22023', 'class_archived', 'no new session in an archived class');
reset role;

select * from finish();
rollback;
