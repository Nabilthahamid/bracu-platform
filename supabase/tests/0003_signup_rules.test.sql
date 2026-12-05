begin;
select plan(11);

select ok(public.is_bracu_email('a.b@g.bracu.ac.bd'), 'student domain is accepted');
select ok(public.is_bracu_email('Staff@bracu.ac.bd'), 'staff domain is accepted (case-insensitive)');
select ok(not public.is_bracu_email('a@gmail.com'), 'gmail is rejected');
select ok(not public.is_bracu_email('a@g.bracu.ac.bd.evil.com'), 'look-alike domain is rejected');
select ok(not public.is_bracu_email('x@evil.com@g.bracu.ac.bd'), 'two @ signs are rejected');

select throws_ok(
  $$ insert into auth.users (id, instance_id, aud, role, email) values
     ('d0000000-0000-0000-0000-000000000001','00000000-0000-0000-0000-000000000000','authenticated','authenticated','x@gmail.com') $$,
  'P0001', 'only BRACU email addresses can sign up', 'a non-BRACU sign-up is refused');

-- BRACU sign-up without confirming the email: active at once, student role, no approved verification
insert into auth.users (id, instance_id, aud, role, email, raw_user_meta_data) values
  ('d0000000-0000-0000-0000-000000000002','00000000-0000-0000-0000-000000000000','authenticated','authenticated',
   'New.Person@g.bracu.ac.bd', '{"full_name":"Fake New Person"}');
select results_eq(
  $$ select email, full_name, status::text from public.users where id = 'd0000000-0000-0000-0000-000000000002' $$,
  $$ values ('new.person@g.bracu.ac.bd'::varchar, 'Fake New Person'::varchar, 'active'::text) $$,
  'a new sign-up is active at once, with the email lower-cased');
select is((select count(*)::int from public.verifications
           where user_id = 'd0000000-0000-0000-0000-000000000002'),
  0, 'and no verification row is written, because the email was not proven');

-- GoTrue inserts into auth.users as supabase_auth_admin (postgres cannot assume that role in
-- Supabase, so check what that role needs). The live sign-up path is covered by the e2e run.
select ok(has_function_privilege('supabase_auth_admin', 'public.is_bracu_email(text)', 'execute'),
  'supabase_auth_admin may call is_bracu_email');
select ok((select prosecdef from pg_proc where proname = 'reject_non_bracu_signup'),
  'the sign-up guard runs as its owner, not as the caller');
select ok((select prosecdef from pg_proc where proname = 'handle_auth_user'),
  'the user-row trigger runs as its owner, not as the caller');

select * from finish();
rollback;
