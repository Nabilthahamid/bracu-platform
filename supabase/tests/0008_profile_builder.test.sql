begin;
select plan(42);
-- Seed: a..01 student.one (bracu_only, full sections, phone and blood group hidden),
-- a..02 student.two (private profile), a..03 alumna.one (public), a..04 staff.one.
-- The seeded education entry d3000000-...01 belongs to student.one.

create or replace function pg_temp.as_user(uid text) returns void language plpgsql as $f$
begin
  perform set_config('request.jwt.claims', json_build_object('sub', uid, 'role', 'authenticated')::text, true);
  set local role authenticated;
end $f$;

-- student.two becomes a normal visible member for the cross-user checks
update public.profiles set visibility = 'bracu_only' where user_id = 'a0000000-0000-0000-0000-000000000002';

-- ================================================================ isolation
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.profile_references), 0, 'another member reads no references');
select is((select count(*)::int from public.profile_field_visibility), 0, 'another member reads no visibility settings');
select is((select count(*)::int from public.profiles where user_id = 'a0000000-0000-0000-0000-000000000001'), 0,
  'the profiles table is closed to other members');
select throws_ok($$ insert into public.profile_trainings (user_id, title) values ('a0000000-0000-0000-0000-000000000001', 'x') $$,
  '42501', null, 'cannot add a row to someone else''s profile');
select throws_ok($$ insert into public.profile_references (user_id, name) values ('a0000000-0000-0000-0000-000000000001', 'x') $$,
  '42501', null, 'cannot add a reference to someone else''s profile');
update public.profile_trainings set title = 'hacked' where user_id = 'a0000000-0000-0000-0000-000000000001';
delete from public.profile_projects where user_id = 'a0000000-0000-0000-0000-000000000001';
update public.profiles set bio = 'hacked' where user_id = 'a0000000-0000-0000-0000-000000000001';
reset role;
select is((select title from public.profile_trainings where user_id = 'a0000000-0000-0000-0000-000000000001'), 'Fake SQL course', 'another member cannot change a training');
select is((select count(*)::int from public.profile_projects where user_id = 'a0000000-0000-0000-0000-000000000001'), 1, 'another member cannot delete a project');
select is((select bio from public.profiles where user_id = 'a0000000-0000-0000-0000-000000000001'), 'I like building small data tools.', 'another member cannot change a bio');

-- ================================================================ hidden fields
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select phone from public.profiles_public where user_id = 'a0000000-0000-0000-0000-000000000001'), null, 'a hidden phone is null for others');
select is((select blood_group from public.profiles_public where user_id = 'a0000000-0000-0000-0000-000000000001'), null, 'a hidden blood group is null for others');
select is((select contact_email from public.profiles_public where user_id = 'a0000000-0000-0000-0000-000000000001'), 'student.one.public@example.test',
  'a field with no setting is shown to members');
select ok(not (public.get_member_profile('a0000000-0000-0000-0000-000000000001') ? 'references'), 'the member profile has no references');
select is(public.get_member_profile('a0000000-0000-0000-0000-000000000001') -> 'profile' -> 'phone', 'null'::jsonb, 'the member profile hides the phone');
select ok(not (public.get_member_profile('a0000000-0000-0000-0000-000000000001') ? 'cv'), 'the member profile has no CV');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select phone from public.profiles_public where user_id = 'a0000000-0000-0000-0000-000000000001'), '+8801700000001', 'the owner sees their own hidden phone');
select is(jsonb_array_length(public.get_my_profile_bundle() -> 'references'), 1, 'the owner''s bundle has the reference');
select is(public.get_my_profile_bundle() -> 'visibility' ->> 'phone', 'hidden', 'the owner''s bundle has the visibility settings');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select is((select count(*)::int from public.profile_references), 1, 'staff can read references');
reset role;

-- ================================================================ verified columns
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ update public.education_entries set verified_at = now() where id = 'd3000000-0000-0000-0000-000000000001' $$,
  '42501', null, 'a client cannot set verified_at');
select throws_ok($$ insert into public.education_entries (user_id, institution, verified_by) values ('a0000000-0000-0000-0000-000000000001', 'X', 'a0000000-0000-0000-0000-000000000004') $$,
  '42501', null, 'a client cannot insert verified_by');
select throws_ok($$ update public.profiles set cv_file_id = gen_random_uuid() where user_id = 'a0000000-0000-0000-0000-000000000001' $$,
  '42501', null, 'a client cannot set the CV file directly');
select throws_ok($$ select public.verify_education('d3000000-0000-0000-0000-000000000001') $$,
  '42501', 'not_allowed', 'a student cannot verify education');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select lives_ok($$ select public.verify_education('d3000000-0000-0000-0000-000000000001') $$, 'staff verify an entry');
reset role;
select ok((select verified_at is not null and verified_by = 'a0000000-0000-0000-0000-000000000004' from public.education_entries where id = 'd3000000-0000-0000-0000-000000000001'),
  'the entry is marked verified by that staff member');
select is((select count(*)::int from public.audit_logs where action = 'education.verify'), 1, 'verification is audit-logged');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
update public.education_entries set degree = 'MSc' where id = 'd3000000-0000-0000-0000-000000000001';
reset role;
select is((select verified_at from public.education_entries where id = 'd3000000-0000-0000-0000-000000000001'), null, 'editing a verified entry clears the mark');

-- ================================================================ validation and limits
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ update public.profiles set linkedin_url = 'http://linkedin.com/in/x' where user_id = 'a0000000-0000-0000-0000-000000000001' $$,
  '23514', null, 'a LinkedIn link must be https');
select throws_ok($$ update public.profiles set portfolio_url = 'javascript:alert(1)' where user_id = 'a0000000-0000-0000-0000-000000000001' $$,
  '23514', null, 'a portfolio link must be https');
select throws_ok($$ update public.profiles set bio = repeat('x', 501) where user_id = 'a0000000-0000-0000-0000-000000000001' $$,
  '23514', null, 'a bio over 500 characters is refused');
select throws_ok($$ update public.profiles set objective = repeat('x', 301) where user_id = 'a0000000-0000-0000-0000-000000000001' $$,
  '22001', null, 'an objective over 300 characters is refused');
reset role;
-- 30 skills allowed, the 31st refused
insert into public.skills (name) select 'Fake skill ' || i from generate_series(1, 31) i;
insert into public.user_skills (user_id, skill_id, level, source)
  select 'a0000000-0000-0000-0000-000000000003', id, 3, 'self' from public.skills
   where name in (select 'Fake skill ' || i from generate_series(1, 28) i);
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ insert into public.user_skills (user_id, skill_id, level) select 'a0000000-0000-0000-0000-000000000003', id, 3 from public.skills where name = 'Fake skill 30' $$,
  'the 30th skill is allowed');
select throws_ok($$ insert into public.user_skills (user_id, skill_id, level) select 'a0000000-0000-0000-0000-000000000003', id, 3 from public.skills where name = 'Fake skill 31' $$,
  '22023', 'profile_list_full', 'the 31st skill is refused');
reset role;

-- ================================================================ files
create temp table other_file as
  with f as (insert into public.files (owner_id, bucket, storage_key, mime_type, size_bytes)
    values ('a0000000-0000-0000-0000-000000000001', 'user-files', 'a0000000-0000-0000-0000-000000000001/cert/x.pdf', 'application/pdf', 1000)
    returning id) select id from f;
grant all on other_file to public;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select public.register_profile_file('cv', 'a0000000-0000-0000-0000-000000000002/cv/a.docx', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document', 1000) $$,
  '22023', 'invalid_cv', 'a CV must be a PDF');
select throws_ok($$ select public.register_profile_file('cv', 'a0000000-0000-0000-0000-000000000002/cv/a.pdf', 'application/pdf', 6000000) $$,
  '22023', 'invalid_cv', 'a CV over 5 MB is refused');
select throws_ok($$ select public.register_profile_file('cv', 'a0000000-0000-0000-0000-000000000001/cv/a.pdf', 'application/pdf', 1000) $$,
  '42501', null, 'a file in someone else''s folder is refused');
select lives_ok($$ select public.register_profile_file('cv', 'a0000000-0000-0000-0000-000000000002/cv/a.pdf', 'application/pdf', 1000) $$, 'a valid CV is registered');
select ok((select cv_file_id is not null from public.profiles where user_id = 'a0000000-0000-0000-0000-000000000002'), 'the CV is linked to the profile');
select throws_ok($$ insert into public.profile_trainings (user_id, title, file_id)
  select 'a0000000-0000-0000-0000-000000000002', 'Cert', id from other_file $$,
  '42501', 'not_allowed', 'a certificate must be one of your own files');
reset role;

-- ================================================================ completeness
-- student.two: personal (15) + objective (5) + education (20) = 40, plus the CV (10) = 50
insert into public.files (owner_id, bucket, storage_key, mime_type, size_bytes)
  values ('a0000000-0000-0000-0000-000000000002', 'user-files', 'a0000000-0000-0000-0000-000000000002/avatar/a.png', 'image/png', 1000);
update public.profiles set date_of_birth = '2002-01-01', nationality = 'Bangladeshi', bio = 'Bio text', objective = 'Goal',
  avatar_file_id = (select id from public.files where storage_key like '%/avatar/a.png')
 where user_id = 'a0000000-0000-0000-0000-000000000002';
insert into public.education_entries (user_id, institution) values ('a0000000-0000-0000-0000-000000000002', 'BRAC University');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((public.get_profile_completeness('a0000000-0000-0000-0000-000000000002') ->> 'score')::int, 50, 'completeness adds the weights of the finished sections');
select ok((public.get_profile_completeness('a0000000-0000-0000-0000-000000000002') -> 'missing') @> '["contact","employment","skills"]'::jsonb,
  'completeness lists the missing sections');
select throws_ok($$ select public.get_profile_completeness('a0000000-0000-0000-0000-000000000001') $$, '42501', 'not_allowed',
  'a member cannot read another member''s completeness');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select lives_ok($$ select public.get_profile_completeness('a0000000-0000-0000-0000-000000000002') $$, 'staff can read a completeness score');
reset role;

select * from finish();
rollback;
