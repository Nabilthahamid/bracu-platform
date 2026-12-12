-- LOCAL DEMO ONLY (fake data). Adds a teacher account that the tests do not know about, so it is not in
-- seed.sql. Run after `supabase db reset`:
--   docker exec -i supabase_db_bracu-platform psql -U postgres -d postgres < scripts/demo_teacher.sql
-- Sign in: teacher.demo@example.test / dev-only-password
set session_replication_role = replica;
insert into auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token,
  email_change_token_new, email_change)
values ('a0000000-0000-0000-0000-0000000000a5', '00000000-0000-0000-0000-000000000000', 'authenticated',
  'authenticated', 'teacher.demo@example.test', extensions.crypt('dev-only-password', extensions.gen_salt('bf')),
  now(), '{"provider":"email","providers":["email"]}'::jsonb, '{}'::jsonb, now(), now(), '', '', '', '')
on conflict (id) do nothing;
insert into public.users (id, email, full_name, status)
values ('a0000000-0000-0000-0000-0000000000a5', 'teacher.demo@example.test', 'Fake Teacher Demo', 'active')
on conflict (id) do nothing;
insert into public.user_roles (user_id, role_id, scope_type)
select 'a0000000-0000-0000-0000-0000000000a5', r.id, 'global' from public.roles r where r.code = 'teacher'
on conflict do nothing;
set session_replication_role = default;

-- The demo alumna accepts mentees, so F2 (Find a mentor) has someone to suggest.
insert into public.alumni_open_to (user_id, mentoring, max_mentees, topics)
values ('a0000000-0000-0000-0000-000000000003', true, 3, array['backend','machine learning','careers'])
on conflict (user_id) do update set mentoring = true, max_mentees = 3, topics = excluded.topics;
