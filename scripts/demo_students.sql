-- LOCAL DEMO ONLY (fake data). Adds 8 fake students and puts them in every class that exists right now,
-- so a teacher has people to take attendance for, grade and so on. Not in seed.sql because the tests
-- assume exactly 4 seeded users. Run after `supabase db reset` (and after creating a class):
--   docker exec -i supabase_db_bracu-platform psql -U postgres -d postgres < scripts/demo_students.sql
-- Run it again after creating a new class to add the students to it. Safe to repeat.
-- Sign in: student.demo1@example.test ... student.demo8@example.test / dev-only-password
set session_replication_role = replica;
insert into auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token,
  email_change_token_new, email_change)
select ('a0000000-0000-0000-0000-0000000001' || lpad(n::text, 2, '0'))::uuid,
  '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated',
  'student.demo' || n || '@example.test', extensions.crypt('dev-only-password', extensions.gen_salt('bf')),
  now(), '{"provider":"email","providers":["email"]}'::jsonb, '{}'::jsonb, now(), now(), '', '', '', ''
from generate_series(1, 8) n
on conflict (id) do nothing;
insert into public.users (id, email, full_name, status)
select ('a0000000-0000-0000-0000-0000000001' || lpad(n::text, 2, '0'))::uuid,
  'student.demo' || n || '@example.test',
  (array['Fake Rafi Ahmed','Fake Nusrat Jahan','Fake Tanvir Hasan','Fake Sadia Islam',
         'Fake Imran Hossain','Fake Maliha Khan','Fake Farhan Rahman','Fake Tasnim Akter'])[n],
  'active'
from generate_series(1, 8) n
on conflict (id) do nothing;
insert into public.user_roles (user_id, role_id, scope_type)
select ('a0000000-0000-0000-0000-0000000001' || lpad(n::text, 2, '0'))::uuid, r.id, 'global'
from generate_series(1, 8) n, public.roles r where r.code = 'student'
on conflict do nothing;
insert into public.class_members (class_id, user_id, role, status)
select c.id, ('a0000000-0000-0000-0000-0000000001' || lpad(n::text, 2, '0'))::uuid, 'student', 'active'
from public.classes c, generate_series(1, 8) n
on conflict (class_id, user_id) do nothing;
set session_replication_role = default;
