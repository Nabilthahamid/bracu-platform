begin;
select plan(29);

-- Fake users come from seed.sql:
--   a...01 student one (bracu_only profile), a...02 student two (private profile),
--   a...03 alumna (public profile, has alumni_record), a...04 staff.
-- Each block switches role and user the way PostgREST does.

-- ---------- every public table has RLS and a policy ----------
select is_empty(
  $$ select c.relname from pg_class c join pg_namespace n on n.oid = c.relnamespace
     where n.nspname = 'public' and c.relkind in ('r','p')
       and (not c.relrowsecurity or not exists (select 1 from pg_policy p where p.polrelid = c.oid)) $$,
  'every public table has RLS enabled and at least one policy'
);

-- ---------- signed-out (anon) reads nothing ----------
set local role anon;
select throws_ok($$ select count(*) from public.users $$, '42501', null, 'anon cannot read users');
select throws_ok($$ select count(*) from public.profiles $$, '42501', null, 'anon cannot read profiles');
select throws_ok($$ select count(*) from public.alumni_records $$, '42501', null, 'anon cannot read alumni_records');
select throws_ok($$ select count(*) from public.audit_logs $$, '42501', null, 'anon cannot read audit_logs');
select throws_ok($$ select count(*) from public.consents $$, '42501', null, 'anon cannot read consents');
reset role;

-- ---------- user A vs user B ----------
set local role authenticated;
set local request.jwt.claims = '{"sub":"a0000000-0000-0000-0000-000000000001","role":"authenticated"}';

select is((select count(*)::int from public.users), 1, 'student one sees only their own users row');
select is((select email from public.users limit 1), 'student.one@example.test', 'and it is their own');

update public.users set full_name = 'Hacked' where id = 'a0000000-0000-0000-0000-000000000002';
reset role;
select is((select full_name from public.users where id = 'a0000000-0000-0000-0000-000000000002'),
  'Fake Student Two', 'student one cannot update student two');

set local role authenticated;
set local request.jwt.claims = '{"sub":"a0000000-0000-0000-0000-000000000001","role":"authenticated"}';
select throws_ok($$ update public.users set status = 'active' where id = 'a0000000-0000-0000-0000-000000000001' $$,
  '42501', null, 'a user cannot write the status column');
select throws_ok($$ update public.profiles set is_alumni = true where user_id = 'a0000000-0000-0000-0000-000000000001' $$,
  '42501', null, 'a user cannot set is_alumni');
select throws_ok($$ insert into public.user_roles (user_id, role_id) values ('a0000000-0000-0000-0000-000000000001', 5) $$,
  '42501', null, 'a user cannot grant themselves a role');

-- profile visibility
select is((select count(*)::int from public.profiles_public where user_id = 'a0000000-0000-0000-0000-000000000002'), 0,
  'a private profile is hidden from other users');
select is((select count(*)::int from public.profiles_public where user_id = 'a0000000-0000-0000-0000-000000000003'), 1,
  'a public profile is visible to an active user');
select is((select count(*)::int from public.profiles where user_id = 'a0000000-0000-0000-0000-000000000001'), 1,
  'a user sees their own profile');

-- consents: own only, and a withdrawal is a new row
select is((select count(*)::int from public.consents), 2, 'student one sees only their own consents');
select lives_ok($$ insert into public.consents (user_id, purpose, policy_version, granted)
  values ('a0000000-0000-0000-0000-000000000001', 'ai_processing', 'draft-0', false) $$,
  'a user can record a withdrawal for themselves');
select throws_ok($$ insert into public.consents (user_id, purpose, policy_version, granted)
  values ('a0000000-0000-0000-0000-000000000002', 'ai_processing', 'draft-0', true) $$,
  '42501', null, 'a user cannot record consent for someone else');

-- ---------- student cannot read staff-only tables ----------
select is((select count(*)::int from public.alumni_records), 0, 'a student cannot read alumni_records');
select is((select count(*)::int from public.alumni_import_batches), 0, 'a student cannot read import batches');
select is((select count(*)::int from public.audit_logs), 0, 'a student cannot read audit_logs');
select is((select count(*)::int from public.verifications), 0, 'student one sees no verifications of others');
reset role;

-- ---------- staff ----------
set local role authenticated;
set local request.jwt.claims = '{"sub":"a0000000-0000-0000-0000-000000000004","role":"authenticated"}';
select is((select count(*)::int from public.alumni_records), 1, 'staff can read alumni_records');
select is((select count(*)::int from public.users), 4, 'staff can read all users');
reset role;

-- ---------- audit_logs is append-only ----------
insert into public.audit_logs (actor_id, action) values ('a0000000-0000-0000-0000-000000000004', 'test');
select throws_ok($$ update public.audit_logs set action = 'x' $$, 'P0001', 'audit_logs is append-only',
  'audit_logs cannot be updated, even by the table owner');
select throws_ok($$ delete from public.audit_logs $$, 'P0001', 'audit_logs is append-only',
  'audit_logs cannot be deleted, even by the table owner');
set local role authenticated;
set local request.jwt.claims = '{"sub":"a0000000-0000-0000-0000-000000000004","role":"authenticated"}';
select throws_ok($$ delete from public.audit_logs $$, '42501', null, 'staff cannot delete audit_logs');
reset role;

-- ---------- helper functions ----------
set local role authenticated;
set local request.jwt.claims = '{"sub":"a0000000-0000-0000-0000-000000000004","role":"authenticated"}';
select ok(public.has_role('ocsar_staff') and public.is_staff() and not public.has_role('student'),
  'staff: has_role and is_staff are right');
set local request.jwt.claims = '{"sub":"a0000000-0000-0000-0000-000000000001","role":"authenticated"}';
select ok(public.has_role('student') and not public.is_staff() and not public.has_role('alumni'),
  'student: has_role and is_staff are right');
reset role;

select * from finish();
rollback;
