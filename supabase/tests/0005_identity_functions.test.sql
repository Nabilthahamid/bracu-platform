begin;
select plan(42);
-- seed users: a..01 student, a..02 student (private profile), a..03 alumna, a..04 staff (ocsar_staff)

create or replace function pg_temp.as_user(uid text) returns void language plpgsql as $f$
begin
  perform set_config('request.jwt.claims', json_build_object('sub', uid, 'role', 'authenticated')::text, true);
  set local role authenticated;
end $f$;

-- ================= helpers cannot be called by clients =================
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.log_audit('x','y',null) $$, '42501', null, 'clients cannot call log_audit');
select throws_ok($$ select public.notify_user('a0000000-0000-0000-0000-000000000001','t','spam') $$, '42501', null, 'clients cannot call notify_user');
reset role;

-- ================= alumni import (staff only) =================
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select * from public.import_alumni_batch('test', '[{"student_id":"S1"}]'::jsonb) $$,
  '42501', 'staff only', 'a student cannot import alumni');
reset role;

select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
create temp table imported as
  select * from public.import_alumni_batch('FAKE batch', jsonb_build_array(
    jsonb_build_object('student_id','90000001','full_name','Fake Alum One','personal_email','Fake.Alum1@example.test','graduation_year',2018,'department_code','FCS'),
    jsonb_build_object('student_id','90000002','full_name','Fake Alum Two','personal_email','fake.alum2@example.test','graduation_year',2017),
    jsonb_build_object('student_id','90000001','full_name','Duplicate','personal_email','dup@example.test'),
    jsonb_build_object('full_name','No Id')));
grant all on imported to public;
reset role;
select is((select count(*)::int from imported), 2, 'import issues tokens for new rows only (duplicates and rows without an id are skipped)');
select is((select count(*)::int from public.alumni_records where claim_token_hash is not null and length(claim_token_hash) = 64
           and student_id in ('90000001','90000002')), 2, 'only a 64-character hash is stored');
select is((select count(*)::int from public.alumni_records r join imported i on r.claim_token_hash = i.out_claim_token), 0,
  'the plain token is never stored');
select is((select out_personal_email from imported where out_student_id = '90000001'), 'fake.alum1@example.test', 'emails are lower-cased');
select is((select count(*)::int from public.audit_logs where action = 'alumni_import'), 1, 'the import was audit-logged');

-- ================= sign-up with a personal email from the list =================
select ok(public.can_sign_up('fake.alum1@example.test'), 'an unclaimed alumni personal email may sign up');
select ok(not public.can_sign_up('stranger@example.test'), 'an unknown personal email may not');

insert into auth.users (id, instance_id, aud, role, email, raw_user_meta_data) values
  ('d0000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-000000000000','authenticated','authenticated','fake.alum1@example.test','{"full_name":"Fake Alum One"}'),
  ('d0000000-0000-0000-0000-0000000000a2','00000000-0000-0000-0000-000000000000','authenticated','authenticated','fake.alum2@example.test','{"full_name":"Fake Alum Two"}'),
  ('d0000000-0000-0000-0000-0000000000b1','00000000-0000-0000-0000-000000000000','authenticated','authenticated','new.student@g.bracu.ac.bd','{"full_name":"Fake New Student"}');
select set_config('request.jwt.claims', '', true);
set local role authenticated;
select throws_ok($$ select public.claim_alumni_record('whatever') $$, '42501', 'login required', 'a claim without a login is refused');
reset role;
select is((select status::text from public.users where id = 'd0000000-0000-0000-0000-0000000000a1'), 'active',
  'a personal-email alumnus is active at sign-up');
select is((select count(*)::int from public.verifications where user_id = 'd0000000-0000-0000-0000-0000000000a1'), 0,
  'but is not verified until they claim a record');
select is((select count(*)::int from public.user_roles ur join public.roles r on r.id = ur.role_id
           where ur.user_id = 'd0000000-0000-0000-0000-0000000000a1'), 0, 'but gets no role until they claim');
select is((select count(*)::int from public.user_roles ur join public.roles r on r.id = ur.role_id
           where ur.user_id = 'd0000000-0000-0000-0000-0000000000b1' and r.code = 'student'), 1,
  'a @g.bracu.ac.bd address becomes a student at sign-up');

-- ================= claim =================
select pg_temp.as_user('d0000000-0000-0000-0000-0000000000a2');
select throws_ok(format($$ select public.claim_alumni_record(%L) $$, (select out_claim_token from imported where out_student_id = '90000001')),
  '42501', 'this claim link was issued to a different email', 'a forwarded claim link does not work for another email');
select throws_ok($$ select public.claim_alumni_record('brc_not_a_real_token') $$, 'P0002', 'invalid or expired claim token', 'a wrong token is refused');
reset role;

select pg_temp.as_user('d0000000-0000-0000-0000-0000000000a1');
select lives_ok(format($$ select public.claim_alumni_record(%L) $$, (select out_claim_token from imported where out_student_id = '90000001')),
  'the right person can claim their record');
select throws_ok(format($$ select public.claim_alumni_record(%L) $$, (select out_claim_token from imported where out_student_id = '90000001')),
  'P0002', null, 'a token works only once');
reset role;
select is((select is_alumni from public.profiles where user_id = 'd0000000-0000-0000-0000-0000000000a1'), true, 'the claim marks the profile as alumni');
select is((select count(*)::int from public.user_roles ur join public.roles r on r.id = ur.role_id
           where ur.user_id = 'd0000000-0000-0000-0000-0000000000a1' and r.code = 'alumni'), 1, 'and grants the alumni role');
select is((select user_id::text from public.alumni_records where student_id = '90000001'), 'd0000000-0000-0000-0000-0000000000a1', 'and links the record');
select is((select count(*)::int from public.notifications where user_id = 'd0000000-0000-0000-0000-0000000000a1'), 1, 'and notifies them');

-- ================= manual verification queue =================
insert into public.users (id, email, full_name, status) values ('d0000000-0000-0000-0000-0000000000c1', 'manual.person@example.test', 'Fake Manual', 'pending');
insert into public.verifications (id, user_id, method) values ('d0000000-0000-0000-0000-0000000000c2', 'd0000000-0000-0000-0000-0000000000c1', 'manual_review');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.review_verification('d0000000-0000-0000-0000-0000000000c2', true) $$, '42501', 'staff only', 'a student cannot approve a verification');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select lives_ok($$ select public.review_verification('d0000000-0000-0000-0000-0000000000c2', true, 'checked ID card') $$, 'staff can approve');
reset role;
select is((select status::text from public.users where id = 'd0000000-0000-0000-0000-0000000000c1'), 'active', 'approval activates the account');

-- ================= roles (admin only) =================
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select throws_ok($$ select public.grant_role('a0000000-0000-0000-0000-000000000001', 'admin') $$, '42501', 'admin only', 'plain staff cannot grant roles');
reset role;
insert into public.user_roles (user_id, role_id, scope_type) select 'a0000000-0000-0000-0000-000000000004', id, 'global' from public.roles where code = 'admin';
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select is((select count(*)::int from public.roles where code = 'club_admin'), 0, 'the club_admin role is gone');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select lives_ok($$ select public.grant_role('a0000000-0000-0000-0000-000000000002', 'alumni') $$, 'an admin can grant a role');
reset role;
select is((select count(*)::int from public.audit_logs where action = 'role_granted'), 1, 'and it is audit-logged');

-- ================= data requests =================
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
insert into public.data_subject_requests (user_id, kind) values ('a0000000-0000-0000-0000-000000000001', 'access');
select throws_ok($$ update public.data_subject_requests set status = 'done' $$, '42501', null, 'a user cannot close their own request');
reset role;

-- ================= erase =================
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select public.erase_user('a0000000-0000-0000-0000-000000000001') $$, '42501', 'staff only', 'a student cannot erase anyone');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select lives_ok($$ select public.erase_user('a0000000-0000-0000-0000-000000000001') $$, 'staff can erase a person');
reset role;
select is((select full_name || '/' || status::text from public.users where id = 'a0000000-0000-0000-0000-000000000001'), 'Deleted user/deactivated', 'the users row is anonymised');
select is((select count(*)::int from public.profiles where user_id = 'a0000000-0000-0000-0000-000000000001')
        + (select count(*)::int from public.user_skills where user_id = 'a0000000-0000-0000-0000-000000000001'), 0, 'profile and skills are gone');
select is((select count(*)::int from public.jobs where type in ('delete_storage_objects','delete_auth_user')), 2, 'file and login deletion are queued');

-- ================= storage =================
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select lives_ok($$ insert into storage.objects (bucket_id, name, owner_id) values ('user-files', 'a0000000-0000-0000-0000-000000000002/cv.pdf', 'a0000000-0000-0000-0000-000000000002') $$,
  'a user can upload into their own folder');
select throws_ok($$ insert into storage.objects (bucket_id, name) values ('user-files', 'a0000000-0000-0000-0000-000000000003/cv.pdf') $$,
  '42501', null, 'a user cannot upload into someone else''s folder');
reset role;

-- ================= job queue =================
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select throws_ok($$ select public.enqueue_job('x') $$, '42501', null, 'even staff cannot use the job queue');
reset role;
set local role service_role;
select lives_ok($$ select public.enqueue_job('send_reminder', '{"a":1}') $$, 'the server can enqueue');
select is((select type from public.claim_job(array['send_reminder'])), 'send_reminder', 'the server can claim a job');
select is((select count(*)::int from public.claim_job(array['send_reminder'])), 0, 'a claimed job is not handed out twice');
reset role;

select * from finish();
rollback;
