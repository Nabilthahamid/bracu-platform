-- FAKE DATA ONLY. Local development. No real person, email or key.
-- All emails use the reserved .test domain. The dev password is for local use only.

insert into public.schools (id, name) values
  ('10000000-0000-0000-0000-000000000001', 'Fake School of Computing');

insert into public.departments (id, school_id, code, name) values
  ('20000000-0000-0000-0000-000000000001', '10000000-0000-0000-0000-000000000001', 'FCS', 'Fake Computer Science'),
  ('20000000-0000-0000-0000-000000000002', '10000000-0000-0000-0000-000000000001', 'FEE', 'Fake Electrical Engineering');

-- The sign-up triggers (migration 0003) would reject .test emails, so skip triggers for this seed.
set session_replication_role = replica;

-- Auth users (local only) so you can sign in while developing.
insert into auth.users (
  id, instance_id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at,
  confirmation_token, recovery_token, email_change_token_new, email_change
)
select v.id, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', v.email,
       extensions.crypt('dev-only-password', extensions.gen_salt('bf')), now(),
       '{"provider":"email","providers":["email"]}'::jsonb, '{}'::jsonb, now(), now(),
       '', '', '', ''
from (values
  ('a0000000-0000-0000-0000-000000000001'::uuid, 'student.one@example.test'),
  ('a0000000-0000-0000-0000-000000000002'::uuid, 'student.two@example.test'),
  ('a0000000-0000-0000-0000-000000000003'::uuid, 'alumna.one@example.test'),
  ('a0000000-0000-0000-0000-000000000004'::uuid, 'staff.one@example.test')
) as v(id, email);

insert into public.users (id, email, student_id, full_name, status) values
  ('a0000000-0000-0000-0000-000000000001', 'student.one@example.test', '00000001', 'Fake Student One', 'active'),
  ('a0000000-0000-0000-0000-000000000002', 'student.two@example.test', '00000002', 'Fake Student Two', 'active'),
  ('a0000000-0000-0000-0000-000000000003', 'alumna.one@example.test', '00000003', 'Fake Alumna One', 'active'),
  ('a0000000-0000-0000-0000-000000000004', 'staff.one@example.test', null, 'Fake Staff One', 'active');

insert into public.user_roles (user_id, role_id, scope_type)
select u.id, r.id, 'global'
from (values
  ('a0000000-0000-0000-0000-000000000001'::uuid, 'student'),
  ('a0000000-0000-0000-0000-000000000002'::uuid, 'student'),
  ('a0000000-0000-0000-0000-000000000003'::uuid, 'alumni'),
  ('a0000000-0000-0000-0000-000000000004'::uuid, 'ocsar_staff')
) as u(id, code) join public.roles r on r.code = u.code;

insert into public.profiles (user_id, headline, department_id, batch_year, visibility, is_alumni) values
  ('a0000000-0000-0000-0000-000000000001', 'Fake student, loves databases', '20000000-0000-0000-0000-000000000001', 2024, 'bracu_only', false),
  ('a0000000-0000-0000-0000-000000000002', 'Fake student, private profile', '20000000-0000-0000-0000-000000000002', 2025, 'private', false),
  ('a0000000-0000-0000-0000-000000000003', 'Fake alumna, software engineer', '20000000-0000-0000-0000-000000000001', 2019, 'public', true);

insert into public.alumni_import_batches (id, source, total_rows, matched_rows) values
  ('b0000000-0000-0000-0000-000000000001', 'FAKE seed batch', 1, 1);

insert into public.alumni_records (import_batch_id, user_id, student_id, full_name, personal_email, graduation_year, department_id) values
  ('b0000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000003', '00000003', 'Fake Alumna One', 'alumna.one.personal@example.test', 2019, '20000000-0000-0000-0000-000000000001');

insert into public.consents (user_id, purpose, policy_version, granted) values
  ('a0000000-0000-0000-0000-000000000001', 'ai_processing', 'draft-0', true),
  ('a0000000-0000-0000-0000-000000000001', 'profile_visibility', 'draft-0', true);

-- Fake knowledge base: one approved source, one draft source.
insert into public.knowledge_sources (id, kind, title, approval, approved_at) values
  ('c0000000-0000-0000-0000-000000000001', 'ocsar_guide', 'Fake resume guide', 'approved', now()),
  ('c0000000-0000-0000-0000-000000000002', 'ocsar_guide', 'Fake draft notes', 'draft', null);

set session_replication_role = origin;

-- Fake profile graph data.
insert into public.skills (id, name, category) values
  ('d1000000-0000-0000-0000-000000000001', 'Python', 'programming'),
  ('d1000000-0000-0000-0000-000000000002', 'SQL', 'data'),
  ('d1000000-0000-0000-0000-000000000003', 'Public speaking', 'soft skills');
insert into public.companies (id, name, industry, country, is_verified) values
  ('d2000000-0000-0000-0000-000000000001', 'Fake Tech Ltd', 'software', 'Bangladesh', true);
insert into public.user_skills (user_id, skill_id, level, source) values
  ('a0000000-0000-0000-0000-000000000001', 'd1000000-0000-0000-0000-000000000001', 3, 'self'),
  ('a0000000-0000-0000-0000-000000000002', 'd1000000-0000-0000-0000-000000000002', 4, 'self'),
  ('a0000000-0000-0000-0000-000000000003', 'd1000000-0000-0000-0000-000000000001', 5, 'self');
insert into public.work_entries (user_id, company_id, title, start_date, is_current) values
  ('a0000000-0000-0000-0000-000000000003', 'd2000000-0000-0000-0000-000000000001', 'Software Engineer', '2020-01-01', true);
insert into public.education_entries (user_id, institution, degree, field, start_year, end_year) values
  ('a0000000-0000-0000-0000-000000000003', 'Fake University', 'BSc', 'Computer Science', 2015, 2019);
