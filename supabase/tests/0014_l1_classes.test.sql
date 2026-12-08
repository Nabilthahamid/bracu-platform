begin;
select no_plan();
-- Seed users: a..01 student.one (s1), a..02 student.two (s2), a..03 alumna.one (teacher here), a..04 staff.one.

create or replace function pg_temp.as_user(uid text) returns void language plpgsql as $f$
begin
  perform set_config('request.jwt.claims', json_build_object('sub', uid, 'role', 'authenticated')::text, true);
  set local role authenticated;
end $f$;
create or replace function pg_temp.as_anon() returns void language plpgsql as $f$
begin
  perform set_config('request.jwt.claims', '{"role":"anon"}', true);
  set local role anon;
end $f$;
create temp table ids (k text primary key, v text);
grant all on ids to public;
create function pg_temp.id(k text) returns text language sql stable as $f$ select v from ids where k = $1 $f$;

-- ================================================================ RLS is on
select is((select count(*)::int from pg_class c join pg_namespace n on n.oid = c.relnamespace
            where n.nspname = 'public' and c.relname in ('courses','classes','class_members','class_announcements',
              'class_materials','teacher_requests','class_join_attempts') and c.relrowsecurity), 7, 'RLS on for all 7 new tables');
select is((select count(*)::int from public.roles where code = 'teacher'), 1, 'teacher role exists');

-- ================================================================ teacher approval
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.create_class(null, 'CSE111', 'Fake Programming', null, '1', 'Spring 2027') $$,
  '42501', null, 'a user without the teacher role cannot create a class');
select lives_ok($$ select public.request_teacher_role(null, 'Fake lecturer') $$, 'a user can request the teacher role');
select throws_ok($$ select public.request_teacher_role(null, 'again') $$, '22023', 'already_requested', 'a second open request is refused');
reset role;

select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select * from public.pending_teacher_requests() $$, '42501', null, 'a student cannot read the approval queue');
select throws_ok($$ select public.staff_review_teacher_request((select id from public.teacher_requests limit 1), 'approve') $$,
  '42501', null, 'only staff can approve teachers');
reset role;
select is((select count(*)::int from public.teacher_requests where status = 'pending'), 1, 'request is still pending');

select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select is((select count(*)::int from public.pending_teacher_requests()), 1, 'staff see one pending request');
select throws_ok($$ select public.staff_review_teacher_request((select id from public.teacher_requests limit 1), 'reject') $$,
  '22023', 'invalid_reason', 'reject needs a reason');
select lives_ok($$ select public.staff_review_teacher_request((select id from public.teacher_requests limit 1), 'approve') $$, 'staff approve');
reset role;
select ok(exists (select 1 from public.user_roles ur join public.roles r on r.id = ur.role_id
                   where r.code = 'teacher' and ur.user_id = 'a0000000-0000-0000-0000-000000000003'), 'the teacher role was granted');
select ok(exists (select 1 from public.audit_logs where action = 'teacher_approved'), 'the grant is logged');

-- ================================================================ create a class
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
insert into ids select 'class', public.create_class(null, 'cse111', 'Fake Programming', null, '1', 'Spring 2027');
select lives_ok($$ select public.create_class(null, 'CSE111', null, null, '2', 'Spring 2027') $$, 'a second section reuses the course');
select throws_ok($$ select public.create_class(null, 'CSE222', 'x', null, '1', 'Spring 2027') $$, '22023', 'invalid_course_title', 'a new course needs a real title');
insert into ids select 'code', join_code from public.my_classes() where class_id = pg_temp.id('class')::uuid;
select matches(pg_temp.id('code'), '^[ABCDEFGHJKLMNPQRSTUVWXYZ23456789]{8}$', 'join code: 8 characters, no 0 O 1 I');
reset role;
select is((select count(*)::int from public.courses where code = 'CSE111'), 1, 'one course row');

-- ================================================================ non-members see nothing
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.classes), 0, 'a non-member sees no class rows');
select is((select count(*)::int from public.class_members), 0, 'a non-member sees no members');
select is((select count(*)::int from public.my_classes()), 0, 'my_classes is empty for a non-member');
select throws_ok($$ select * from public.class_people(pg_temp.id('class')::uuid) $$, '42501', null, 'a non-member cannot list people');
select throws_ok($$ select join_code from public.classes $$, '42501', null, 'join_code is not readable by clients');
select throws_ok($$ update public.classes set status = 'archived' $$, '42501', null, 'clients cannot write class status');
select throws_ok($$ insert into public.class_members (class_id, user_id, role) values (pg_temp.id('class')::uuid, 'a0000000-0000-0000-0000-000000000001', 'teacher') $$,
  '42501', null, 'clients cannot add themselves as members');
select throws_ok($$ select public.post_announcement(pg_temp.id('class')::uuid, 'hi', 'there') $$, '42501', null, 'a non-member cannot post');
reset role;

-- ================================================================ join
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select result from public.join_class(lower(pg_temp.id('code')))), 'joined', 'a student joins with the code (any case)');
select is((select result from public.join_class(pg_temp.id('code'))), 'already_member', 'joining twice is harmless');
select is((select count(*)::int from public.classes), 1, 'a member sees the class');
select is((select count(*)::int from public.my_classes()), 1, 'my_classes lists it');
select is((select my_role from public.my_classes()), 'student', 'as a student');
select is((select join_code from public.my_classes()), null, 'a student is not shown the join code');
select is((select count(*)::int from public.class_people(pg_temp.id('class')::uuid)), 2, 'a member sees the two people');
reset role;
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000003' and type = 'class_join'), 1, 'the teacher got one join notice');

-- ================================================================ announcements
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.post_announcement(pg_temp.id('class')::uuid, 'hi', 'there') $$, '42501', null, 'a student cannot post');
select throws_ok($$ insert into public.class_announcements (class_id, author_id, title, body) values (pg_temp.id('class')::uuid, 'a0000000-0000-0000-0000-000000000001', 'x', 'y') $$,
  '42501', null, 'a student cannot insert an announcement directly');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.post_announcement(pg_temp.id('class')::uuid, 'Welcome', 'First class on Sunday') $$, 'the teacher posts');
select throws_ok($$ select public.post_announcement(pg_temp.id('class')::uuid, '', 'x') $$, '22023', 'invalid_title', 'a title is required');
reset role;
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000001' and type = 'announcement'), 1, 'the student was notified');
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000002' and type = 'announcement'), 0, 'a non-member was not');
-- one transaction means now() never moves, so backdate the last visit to stand for 'before the post'
update public.class_members set last_seen_at = now() - interval '1 minute' where class_id = pg_temp.id('class')::uuid;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.class_announcements), 1, 'a member reads announcements');
select is((select unread_count from public.my_classes()), 1, 'one unread');
select lives_ok($$ select public.mark_class_seen(pg_temp.id('class')::uuid) $$, 'mark seen');
select is((select unread_count from public.my_classes()), 0, 'none unread after');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.class_announcements), 0, 'a non-member sees no announcements');
reset role;

-- ================================================================ materials
insert into public.files (id, owner_id, bucket, storage_key, mime_type, size_bytes, scan_status) values
  ('f0000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000003', 'class-files', 'a0000000-0000-0000-0000-000000000003/a.pdf', 'application/pdf', 1000, 'pending'),
  ('f0000000-0000-0000-0000-000000000002', 'a0000000-0000-0000-0000-000000000003', 'class-files', 'a0000000-0000-0000-0000-000000000003/b.pdf', 'application/pdf', 1000, 'clean');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.add_material(pg_temp.id('class')::uuid, 'Slides', 'link', null, 'http://example.test/x') $$, '22023', 'invalid_link', 'a link must be https');
select throws_ok($$ select public.add_material(pg_temp.id('class')::uuid, 'Slides', 'link', null, 'javascript:alert(1)') $$, '22023', 'invalid_link', 'javascript: refused');
select throws_ok($$ select public.add_material(pg_temp.id('class')::uuid, 'Notes', 'file', 'f0000000-0000-0000-0000-000000000001') $$, '22023', 'invalid_file', 'an unscanned file is refused');
select lives_ok($$ select public.add_material(pg_temp.id('class')::uuid, 'Notes', 'file', 'f0000000-0000-0000-0000-000000000002', null, null, 'Week 1', true) $$, 'a clean file is accepted and published');
insert into ids select 'draft', public.add_material(pg_temp.id('class')::uuid, 'Draft', 'text', null, null, 'Some text');
select lives_ok($$ select public.add_material(pg_temp.id('class')::uuid, 'Slides', 'link', null, 'https://example.test/slides') $$, 'an https link is accepted');
select is((select count(*)::int from public.class_materials), 3, 'the teacher sees all three');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.class_materials), 1, 'a student sees published materials only');
select throws_ok($$ update public.class_materials set is_published = true $$, '42501', null, 'a student cannot publish');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.class_materials), 0, 'a non-member sees no materials');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.publish_material(pg_temp.id('draft')::uuid) $$, 'teacher publishes the draft');
select lives_ok($$ select public.delete_material(pg_temp.id('draft')::uuid) $$, 'teacher deletes it');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.class_materials), 1, 'the deleted material is gone for students');
reset role;

-- ================================================================ join code limit: 10 wrong tries per hour
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select string_agg(result, ',') from (select (public.join_class('WRONG' || g::text)).result from generate_series(1, 10) g) t),
  'invalid_code,invalid_code,invalid_code,invalid_code,invalid_code,invalid_code,invalid_code,invalid_code,invalid_code,invalid_code',
  'ten wrong codes are answered as invalid');
select throws_ok($$ select * from public.join_class('WRONGAGAIN') $$, 'P0001', 'rate_limited', 'the eleventh try is refused');
select throws_ok($$ select * from public.join_class(pg_temp.id('code')) $$, 'P0001', 'rate_limited', 'even the right code is refused until the hour passes');
reset role;
select is((select count(*)::int from public.class_join_attempts where user_id = 'a0000000-0000-0000-0000-000000000002'), 10, 'the tries were saved');
update public.class_join_attempts set attempted_at = now() - interval '2 hours';
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select result from public.join_class(pg_temp.id('code'))), 'joined', 'after the hour the right code works');
select lives_ok($$ select public.leave_class(pg_temp.id('class')::uuid) $$, 'a student can leave');
select is((select count(*)::int from public.classes), 0, 'after leaving, no access');
select is((select result from public.join_class(pg_temp.id('code'))), 'joined', 'a student who left can come back');
reset role;

-- ================================================================ reset / disable code
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.reset_join_code(pg_temp.id('class')::uuid) $$, '42501', null, 'a student cannot reset the code');
select throws_ok($$ select public.set_join_enabled(pg_temp.id('class')::uuid, false) $$, '42501', null, 'a student cannot turn joining off');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.set_join_enabled(pg_temp.id('class')::uuid, false) $$, 'teacher turns joining off');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select is((select result from public.join_class(pg_temp.id('code'))), 'invalid_code', 'a code is refused while joining is off');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.set_join_enabled(pg_temp.id('class')::uuid, true) $$, 'teacher turns it on');
select isnt((select public.reset_join_code(pg_temp.id('class')::uuid)), pg_temp.id('code'), 'reset gives a new code');
reset role;

-- ================================================================ remove a member
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.remove_member(pg_temp.id('class')::uuid, 'a0000000-0000-0000-0000-000000000003') $$, '42501', null, 'the teacher cannot remove themself');
select lives_ok($$ select public.remove_member(pg_temp.id('class')::uuid, 'a0000000-0000-0000-0000-000000000001') $$, 'the teacher removes a student');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.classes), 0, 'a removed member loses the class');
select is((select count(*)::int from public.class_announcements), 0, 'and its announcements');
select is((select count(*)::int from public.class_materials), 0, 'and its materials');
select is((select count(*)::int from public.my_classes()), 0, 'and my_classes');
reset role;
select ok(exists (select 1 from public.class_members where user_id = 'a0000000-0000-0000-0000-000000000001' and status = 'removed'), 'the row is kept as removed');

-- ================================================================ a ta may post, a student may not
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.set_member_role(pg_temp.id('class')::uuid, 'a0000000-0000-0000-0000-000000000002', 'ta') $$, 'teacher makes a ta');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select lives_ok($$ select public.post_announcement(pg_temp.id('class')::uuid, 'From the ta', 'Hello') $$, 'a ta can post');
select throws_ok($$ select public.reset_join_code(pg_temp.id('class')::uuid) $$, '42501', null, 'but a ta cannot reset the code');
reset role;

-- ================================================================ archive is read-only
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.archive_class(pg_temp.id('class')::uuid) $$, 'teacher archives');
select throws_ok($$ select public.post_announcement(pg_temp.id('class')::uuid, 'x', 'y') $$, '22023', 'class_archived', 'an archived class takes no new posts');
select throws_ok($$ select public.add_material(pg_temp.id('class')::uuid, 'x', 'text', null, null, 'y') $$, '22023', 'class_archived', 'nor materials');
reset role;
select ok((select status from public.classes where id = pg_temp.id('class')::uuid) = 'archived', 'status is archived');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select is((select count(*)::int from public.classes), 2, 'staff can read class rows');
select lives_ok($$ select public.archive_class((select id from public.classes where section = '2')) $$, 'staff can archive');
reset role;
select ok(exists (select 1 from public.audit_logs where action = 'class_archived'), 'archive is logged');

-- ================================================================ signed out
select pg_temp.as_anon();
select throws_ok($$ select * from public.classes $$, '42501', null, 'signed out: classes closed');
select throws_ok($$ select * from public.my_classes() $$, '42501', null, 'signed out: functions closed');
reset role;

select * from finish();
rollback;
