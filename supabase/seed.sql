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

-- ---------------------------------------------------------------- F6 forum: fake tags, questions, answers
insert into public.tags (id, name) values
  ('f1000000-0000-0000-0000-000000000001', 'Career'),
  ('f1000000-0000-0000-0000-000000000002', 'Internship'),
  ('f1000000-0000-0000-0000-000000000003', 'Resume'),
  ('f1000000-0000-0000-0000-000000000004', 'Interview'),
  ('f1000000-0000-0000-0000-000000000005', 'Higher studies'),
  ('f1000000-0000-0000-0000-000000000006', 'Scholarship'),
  ('f1000000-0000-0000-0000-000000000007', 'GRE'),
  ('f1000000-0000-0000-0000-000000000008', 'IELTS'),
  ('f1000000-0000-0000-0000-000000000009', 'Software'),
  ('f1000000-0000-0000-0000-00000000000a', 'Data science'),
  ('f1000000-0000-0000-0000-00000000000b', 'Banking'),
  ('f1000000-0000-0000-0000-00000000000c', 'Freelancing'),
  ('f1000000-0000-0000-0000-00000000000d', 'Courses'),
  ('f1000000-0000-0000-0000-00000000000e', 'Research'),
  ('f1000000-0000-0000-0000-00000000000f', 'Startups'),
  ('f1000000-0000-0000-0000-000000000010', 'Abroad'),
  ('f1000000-0000-0000-0000-000000000011', 'Networking'),
  ('f1000000-0000-0000-0000-000000000012', 'Soft skills');

insert into public.questions (id, author_id, title, body, is_anonymous, created_at) values
  ('f2000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000001',
   'How do I find a first internship in software?', 'I am in my third year and have only class projects. Where should I start?', false, now() - interval '9 days'),
  ('f2000000-0000-0000-0000-000000000002', 'a0000000-0000-0000-0000-000000000002',
   'Is a 3.2 CGPA too low for a masters scholarship?', 'I worry my grades will block every scholarship. Is it still worth applying?', true, now() - interval '8 days'),
  ('f2000000-0000-0000-0000-000000000003', 'a0000000-0000-0000-0000-000000000001',
   'What should a one page resume include?', 'Should projects come before education? I have no job history yet.', false, now() - interval '7 days'),
  ('f2000000-0000-0000-0000-000000000004', 'a0000000-0000-0000-0000-000000000002',
   'ইন্টার্নশিপের জন্য সিভিতে কী কী থাকা উচিত?', 'আমি তৃতীয় বর্ষের ছাত্র। সিভিতে প্রজেক্ট আগে দেব নাকি শিক্ষাগত যোগ্যতা?', false, now() - interval '6 days'),
  ('f2000000-0000-0000-0000-000000000005', 'a0000000-0000-0000-0000-000000000001',
   'How long should I prepare for the IELTS exam?', 'My English is average. I want a band 7 in about three months.', false, now() - interval '5 days'),
  ('f2000000-0000-0000-0000-000000000006', 'a0000000-0000-0000-0000-000000000002',
   'বিদেশে উচ্চশিক্ষার জন্য স্কলারশিপ কীভাবে পাব?', 'কোন দেশে আবেদন করলে সুযোগ বেশি এবং কখন শুরু করা ভালো?', true, now() - interval '4 days'),
  ('f2000000-0000-0000-0000-000000000007', 'a0000000-0000-0000-0000-000000000001',
   'How do I prepare for a banking management trainee interview?', 'Any advice on the written test and the viva?', false, now() - interval '3 days'),
  ('f2000000-0000-0000-0000-000000000008', 'a0000000-0000-0000-0000-000000000002',
   'Should I learn data science or web development first?', 'I like maths but web jobs seem easier to find.', false, now() - interval '2 days'),
  ('f2000000-0000-0000-0000-000000000009', 'a0000000-0000-0000-0000-000000000001',
   'How can I network with alumni without sounding desperate?', 'I am shy and never know what to write in the first message.', true, now() - interval '1 day'),
  ('f2000000-0000-0000-0000-00000000000a', 'a0000000-0000-0000-0000-000000000002',
   'Is freelancing a good start before a full time job?', 'I can do small design work. Will employers care about it?', false, now() - interval '5 hours');

insert into public.question_tags (question_id, tag_id) values
  ('f2000000-0000-0000-0000-000000000001', 'f1000000-0000-0000-0000-000000000002'),
  ('f2000000-0000-0000-0000-000000000001', 'f1000000-0000-0000-0000-000000000009'),
  ('f2000000-0000-0000-0000-000000000002', 'f1000000-0000-0000-0000-000000000006'),
  ('f2000000-0000-0000-0000-000000000002', 'f1000000-0000-0000-0000-000000000005'),
  ('f2000000-0000-0000-0000-000000000003', 'f1000000-0000-0000-0000-000000000003'),
  ('f2000000-0000-0000-0000-000000000004', 'f1000000-0000-0000-0000-000000000003'),
  ('f2000000-0000-0000-0000-000000000004', 'f1000000-0000-0000-0000-000000000002'),
  ('f2000000-0000-0000-0000-000000000005', 'f1000000-0000-0000-0000-000000000008'),
  ('f2000000-0000-0000-0000-000000000006', 'f1000000-0000-0000-0000-000000000006'),
  ('f2000000-0000-0000-0000-000000000006', 'f1000000-0000-0000-0000-000000000010'),
  ('f2000000-0000-0000-0000-000000000007', 'f1000000-0000-0000-0000-00000000000b'),
  ('f2000000-0000-0000-0000-000000000007', 'f1000000-0000-0000-0000-000000000004'),
  ('f2000000-0000-0000-0000-000000000008', 'f1000000-0000-0000-0000-00000000000a'),
  ('f2000000-0000-0000-0000-000000000009', 'f1000000-0000-0000-0000-000000000011'),
  ('f2000000-0000-0000-0000-00000000000a', 'f1000000-0000-0000-0000-00000000000c');

insert into public.answers (id, question_id, author_id, body, created_at) values
  ('f3000000-0000-0000-0000-000000000001', 'f2000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000003',
   'Start with one small project you can show, then apply to ten companies at a time. Ask your seniors for referrals.', now() - interval '8 days'),
  ('f3000000-0000-0000-0000-000000000002', 'f2000000-0000-0000-0000-000000000003', 'a0000000-0000-0000-0000-000000000003',
   'Put education first, then projects with one line of result each, then skills. Keep it to one page.', now() - interval '6 days'),
  ('f3000000-0000-0000-0000-000000000003', 'f2000000-0000-0000-0000-000000000002', 'a0000000-0000-0000-0000-000000000003',
   'Yes, apply. Many scholarships weigh research and recommendation letters as much as the CGPA.', now() - interval '7 days'),
  ('f3000000-0000-0000-0000-000000000004', 'f2000000-0000-0000-0000-000000000002', 'a0000000-0000-0000-0000-000000000001',
   'Look at the funding pages of each university and write to the professors early.', now() - interval '7 days');

insert into public.comments (target_kind, target_id, author_id, body, created_at) values
  ('question', 'f2000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000002', 'Same question here, following.', now() - interval '8 days'),
  ('answer', 'f3000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000001', 'Thank you, this helped.', now() - interval '7 days');

select public.forum_recompute_score('question', 'f2000000-0000-0000-0000-000000000001');

-- ---------------------------------------------------------------- profile builder: fake sections
update public.profiles set
  headline = 'Fake student, loves databases', bio = 'I like building small data tools.',
  date_of_birth = '2003-04-12', gender = 'female', nationality = 'Bangladeshi',
  blood_group = 'O+', objective = 'Looking for a data internship.', open_to = '{internships}',
  contact_email = 'student.one.public@example.test', phone = '+8801700000001',
  portfolio_url = 'https://example.test/student-one', current_city = 'Dhaka', current_country = 'Bangladesh'
 where user_id = 'a0000000-0000-0000-0000-000000000001';
insert into public.profile_field_visibility (user_id, field, level) values
  ('a0000000-0000-0000-0000-000000000001', 'phone', 'hidden'),
  ('a0000000-0000-0000-0000-000000000001', 'blood_group', 'hidden');
insert into public.education_entries (id, user_id, institution, degree, program, field, start_year, end_year, gpa, result_kind, cgpa_scale, is_ongoing, verified_at) values
  ('d3000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000001', 'BRAC University', 'BSc', 'Computer Science and Engineering', 'Computer Science', 2021, 2025, 3.40, 'cgpa', 4.0, true, null);
insert into public.profile_trainings (user_id, title, provider, year) values
  ('a0000000-0000-0000-0000-000000000001', 'Fake SQL course', 'Fake Academy', 2024);
insert into public.profile_languages (user_id, name, read_level, write_level, speak_level) values
  ('a0000000-0000-0000-0000-000000000001', 'Bangla', 3, 3, 3),
  ('a0000000-0000-0000-0000-000000000001', 'English', 3, 2, 2);
insert into public.profile_projects (user_id, title, link, description, year) values
  ('a0000000-0000-0000-0000-000000000001', 'Fake library system', 'https://example.test/library', 'A small database project.', 2024);
insert into public.profile_references (user_id, name, position, organization, relation, contact) values
  ('a0000000-0000-0000-0000-000000000001', 'Fake Referee One', 'Lecturer', 'Fake University', 'Course teacher', 'referee.one@example.test');

-- ---------------------------------------------------------------- F4 opportunities (fake)
insert into public.companies (id, name, industry, country, is_verified) values
  ('c1000000-0000-0000-0000-0000000000a1', 'Fake Software Ltd', 'Software', 'Bangladesh', true)
on conflict (id) do nothing;
insert into public.alumni_open_to (user_id, referrals, mentoring)
  values ('a0000000-0000-0000-0000-000000000003', true, true)
on conflict (user_id) do nothing;
insert into public.opportunities (id, type, title, organization, company_id, posted_by, description, requirements,
                                  location, is_remote, has_referral, deadline_at, apply_url, apply_email, moderation, scam_score, reviewed_by, reviewed_at) values
  ('0f000000-0000-0000-0000-000000000001', 'job', 'Junior backend developer', 'Fake Software Ltd', 'c1000000-0000-0000-0000-0000000000a1',
   'a0000000-0000-0000-0000-000000000003', 'Build and test small services in Python. Fresh graduates are welcome. This is a fake post for local development.',
   '{"skills": ["Python", "SQL"], "min_cgpa": 3.0, "degree": "BSc"}', 'Dhaka', false, true, now() + interval '30 days',
   'https://example.test/jobs/backend', 'jobs@example.test', 'approved', 0, 'a0000000-0000-0000-0000-000000000004', now()),
  ('0f000000-0000-0000-0000-000000000002', 'internship', 'Data analyst intern', 'Fake Software Ltd', 'c1000000-0000-0000-0000-0000000000a1',
   'a0000000-0000-0000-0000-000000000003', 'A three month internship with the data team. Fake post for local development.',
   '{"skills": ["SQL"], "min_cgpa": null, "degree": null}', 'Dhaka', true, false, now() + interval '10 days',
   'https://example.test/jobs/data-intern', null, 'approved', 0, 'a0000000-0000-0000-0000-000000000004', now()),
  ('0f000000-0000-0000-0000-000000000003', 'scholarship', 'স্নাতক বৃত্তি (ফেক)', 'ফেক ফাউন্ডেশন', null,
   'a0000000-0000-0000-0000-000000000004', 'স্নাতক শিক্ষার্থীদের জন্য একটি কাল্পনিক বৃত্তি। এটি শুধু স্থানীয় উন্নয়নের জন্য।',
   '{"skills": [], "min_cgpa": 3.5, "degree": null}', 'Dhaka', false, false, now() + interval '60 days',
   'https://example.test/scholarship', null, 'approved', 0.15, 'a0000000-0000-0000-0000-000000000004', now()),
  ('0f000000-0000-0000-0000-000000000004', 'job', 'Earn daily from home (fake scam example)', 'Easy Money Co', null,
   'a0000000-0000-0000-0000-000000000002', 'Pay a registration fee first and send your NID. Contact on WhatsApp only. Apply today!',
   '{"skills": [], "min_cgpa": null, "degree": null}', null, true, false, null,
   'https://wa.me/8801700000000', null, 'flagged', 1, null, null);

-- F7: the fake alumna also offers meetings, so a student can ask her in the demo.
insert into public.alumni_open_to (user_id, referrals, office_hours, topics)
values ('a0000000-0000-0000-0000-000000000003', true, true, array['careers', 'backend'])
on conflict (user_id) do update set office_hours = true, topics = excluded.topics;

-- F11: fake business listings (three approved, one waiting for review). Fake names and links only.
insert into public.business_listings (id, owner_id, category_id, name, short_description, link_url, city,
                                      moderation, reviewed_by, reviewed_at)
select v.id::uuid, v.owner::uuid, c.id, v.name, v.descr, v.url, v.city, v.mod::public.moderation_status,
       case when v.mod = 'approved' then 'a0000000-0000-0000-0000-000000000004'::uuid end,
       case when v.mod = 'approved' then now() end
from (values
  ('b1000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000001', 'food-and-catering',
   'Fake Home Kitchen', 'Home-cooked lunch boxes for students and staff near campus (fake example).',
   'https://example.test/home-kitchen', 'Dhaka', 'approved'),
  ('b1000000-0000-0000-0000-000000000002', 'a0000000-0000-0000-0000-000000000003', 'tech-and-services',
   'Fake Web Studio', 'Small websites and landing pages for student clubs and new shops (fake example).',
   'https://example.test/web-studio', 'Dhaka', 'approved'),
  ('b1000000-0000-0000-0000-000000000003', 'a0000000-0000-0000-0000-000000000003', 'handmade-and-gifts',
   'Fake Craft Corner', 'Handmade cards, notebooks and small gifts made to order (fake example).',
   'https://example.test/craft-corner', 'Chattogram', 'approved'),
  ('b1000000-0000-0000-0000-000000000004', 'a0000000-0000-0000-0000-000000000002', 'art-and-design',
   'Fake Poster Design', 'Posters and social media graphics for events (fake example, waiting for review).',
   'https://example.test/poster-design', 'Dhaka', 'pending')
) as v(id, owner, slug, name, descr, url, city, mod)
join public.business_categories c on c.slug = v.slug;
