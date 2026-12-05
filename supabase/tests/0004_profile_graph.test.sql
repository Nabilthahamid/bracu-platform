begin;
select plan(17);
-- users: a..01 student (bracu_only profile), a..02 student (private profile), a..03 alumna (public), a..04 staff.

select is_empty($$ select c.relname from pg_class c join pg_namespace n on n.oid = c.relnamespace
  where n.nspname = 'public' and c.relkind in ('r','p')
    and (not c.relrowsecurity or not exists (select 1 from pg_policy p where p.polrelid = c.oid)) $$,
  'every public table has RLS and a policy');

set local role anon;
select throws_ok($$ select count(*) from public.user_skills $$, '42501', null, 'anon cannot read user_skills');
select throws_ok($$ select count(*) from public.jobs $$, '42501', null, 'anon cannot read jobs');
reset role;

set local role authenticated;
set local request.jwt.claims = '{"sub":"a0000000-0000-0000-0000-000000000001","role":"authenticated"}';

-- visibility follows the profile
select is((select count(*)::int from public.user_skills where user_id = 'a0000000-0000-0000-0000-000000000003'), 1,
  'a public profile''s skills are visible to an active user');
select is((select count(*)::int from public.user_skills where user_id = 'a0000000-0000-0000-0000-000000000002'), 0,
  'a private profile''s skills are hidden');
select is((select count(*)::int from public.work_entries where user_id = 'a0000000-0000-0000-0000-000000000003'), 1,
  'work history of a public profile is visible');

-- own data
select lives_ok($$ insert into public.education_entries (user_id, institution) values ('a0000000-0000-0000-0000-000000000001', 'Fake U') $$,
  'a user can add their own education');
select throws_ok($$ insert into public.education_entries (user_id, institution) values ('a0000000-0000-0000-0000-000000000002', 'Fake U') $$,
  '42501', null, 'a user cannot add education for someone else');
select throws_ok($$ insert into public.education_entries (user_id, start_year, end_year) values ('a0000000-0000-0000-0000-000000000001', 2020, 2019) $$,
  '23514', null, 'end year before start year is refused');
select throws_ok($$ insert into public.user_skills (user_id, skill_id, level, source) values ('a0000000-0000-0000-0000-000000000001', 'd1000000-0000-0000-0000-000000000002', 3, 'ai_extracted') $$,
  '42501', null, 'a client cannot claim a skill was AI-extracted');
select throws_ok($$ insert into public.user_skills (user_id, skill_id, level) values ('a0000000-0000-0000-0000-000000000001', 'd1000000-0000-0000-0000-000000000002', 9) $$,
  '23514', null, 'skill level must be 1 to 5');

-- shared catalogue
select throws_ok($$ insert into public.skills (name) values ('Hacking') $$, '42501', null, 'a student cannot add to the skills catalogue');
select throws_ok($$ insert into public.companies (name, is_verified) values ('Self-verified Ltd', true) $$,
  '42501', null, 'a user cannot create a pre-verified company');
select lives_ok($$ insert into public.companies (name) values ('New Co') $$, 'a user can add an unverified company');

-- internal tables
select is((select count(*)::int from public.jobs), 0, 'a student cannot read the job queue');
select throws_ok($$ insert into public.notifications (user_id, title) values ('a0000000-0000-0000-0000-000000000001', 'spam myself') $$,
  '42501', null, 'a client cannot create notifications');
select throws_ok($$ select public.decide_profile_suggestion('00000000-0000-0000-0000-000000000000', true) $$,
  'P0002', 'no pending suggestion', 'deciding a suggestion that is not yours or not pending fails');
reset role;

select * from finish();
rollback;
