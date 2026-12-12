begin;
select no_plan();
-- Seed users: s1 = a..01 student.one (dept 1, batch 2024), s2 = a..02 student.two, alumna = a..03 (dept 1, batch 2019), staff = a..04.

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
create temp table ids (k text primary key, v uuid);
grant all on ids to public;
create function pg_temp.id(k text) returns uuid language sql stable as $f$ select v from ids where k = $1 $f$;

-- fixtures: the alumna is not a mentor yet
insert into public.alumni_open_to (user_id, mentoring, max_mentees, topics) values ('a0000000-0000-0000-0000-000000000003', false, 1, array['machine learning','backend'])
  on conflict (user_id) do update set mentoring = false, max_mentees = 1, topics = array['machine learning','backend'];

-- ================================================================ signed out and wrong role
select pg_temp.as_anon();
select throws_ok($$ select * from public.f2_my_goals() $$, '42501', null, 'anon cannot call f2_my_goals');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.f2_save_goal('software_job', 'Backend developer', null) $$, '42501', 'not_allowed', 'an alumna cannot save a goal');
reset role;

-- ================================================================ goals
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.f2_save_goal('party', 'Backend developer', null) $$, '22023', 'invalid_type', 'an unknown goal type is refused');
select throws_ok($$ select public.f2_save_goal('software_job', 'ab', null) $$, '22023', 'invalid_text', 'a too-short goal is refused');
select throws_ok($$ select public.f2_save_goal('software_job', 'Backend developer', current_date - 1) $$, '22023', 'invalid_date', 'a date in the past is refused');
insert into ids select 'g1', public.f2_save_goal('software_job', 'Backend developer working on machine learning', null);
select ok(pg_temp.id('g1') is not null, 'a student saves a goal');
insert into ids select 'g2', public.f2_save_goal('other', 'Learn to cook', null);
insert into ids select 'g3', public.f2_save_goal('research', 'Publish a paper', null);
select throws_ok($$ select public.f2_save_goal('startup', 'Start a company', null) $$, '22023', 'limit_reached', 'a fourth active goal is refused');
select is((select count(*)::int from public.f2_my_goals()), 3, 'the student sees three goals');
select lives_ok($$ select public.f2_remove_goal(pg_temp.id('g3')) $$, 'a goal can be removed');
select is((select count(*)::int from public.f2_my_goals()), 2, 'and it disappears from the list');
reset role;

select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.user_goals), 0, 'another student cannot read the goals table');
select throws_ok($$ select public.f2_remove_goal(pg_temp.id('g1')) $$, 'P0002', 'not_found', 'nor remove their goal');
select throws_ok($$ select * from public.f2_suggest_mentors(pg_temp.id('g1')) $$, 'P0002', 'not_found', 'nor get suggestions for it');
select throws_ok($$ insert into public.user_goals (user_id, goal_type, target_text) values (auth.uid(), 'other', 'Direct insert') $$,
  '42501', null, 'goals cannot be written directly');
reset role;

-- ================================================================ suggestions
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.f2_suggest_mentors(pg_temp.id('g1'))), 0, 'nobody is suggested until an alumna switches mentoring on');
reset role;
update public.alumni_open_to set mentoring = true where user_id = 'a0000000-0000-0000-0000-000000000003';
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.f2_suggest_mentors(pg_temp.id('g1'))), 1, 'the alumna is suggested');
select ok((select score from public.f2_suggest_mentors(pg_temp.id('g1'))) > 0.5, 'a goal that matches her topics scores high');
select ok((select reasons::text from public.f2_suggest_mentors(pg_temp.id('g1'))) like '%Works on%', 'the reasons say why');
select ok((select score from public.f2_suggest_mentors(pg_temp.id('g2'))) < (select score from public.f2_suggest_mentors(pg_temp.id('g1'))),
  'an unrelated goal scores lower');
reset role;
update public.profiles set visibility = 'private' where user_id = 'a0000000-0000-0000-0000-000000000003';
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.f2_suggest_mentors(pg_temp.id('g1'))), 0, 'a private profile is never suggested');
reset role;
update public.profiles set visibility = 'public' where user_id = 'a0000000-0000-0000-0000-000000000003';
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select throws_ok($$ select * from public.f2_suggest_mentors(pg_temp.id('g1')) $$, '42501', 'not_allowed', 'staff cannot ask for suggestions');
reset role;

-- ================================================================ requesting
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.f2_request_mentor('a0000000-0000-0000-0000-000000000004', pg_temp.id('g1'), null) $$,
  '22023', 'invalid_candidate', 'someone who is not a mentor cannot be asked');
select throws_ok($$ select public.f2_request_mentor('a0000000-0000-0000-0000-000000000001', pg_temp.id('g1'), null) $$,
  '22023', 'invalid_candidate', 'you cannot ask yourself');
select throws_ok(format($$ select public.f2_request_mentor('a0000000-0000-0000-0000-000000000003', %L, null) $$, gen_random_uuid()),
  'P0002', 'not_found', 'an unknown goal is refused');
select throws_ok(format($$ select public.f2_request_mentor('a0000000-0000-0000-0000-000000000003', %L, %L) $$, pg_temp.id('g1'), repeat('x', 501)),
  '22023', 'invalid_message', 'a long message is refused');
insert into ids select 'm1', public.f2_request_mentor('a0000000-0000-0000-0000-000000000003', pg_temp.id('g1'), 'Hello, could you mentor me?');
select ok(pg_temp.id('m1') is not null, 'a student asks for a mentor');
select throws_ok($$ select public.f2_request_mentor('a0000000-0000-0000-0000-000000000003', pg_temp.id('g1'), null) $$,
  '22023', 'duplicate', 'a second open request to the same mentor is refused');
select is((select match_status from public.f2_suggest_mentors(pg_temp.id('g1'))), 'requested', 'the suggestion now shows the request');
select throws_ok($$ update public.mentor_matches set status = 'accepted' $$, '42501', null, 'the student cannot change a status directly');
reset role;
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000003' and type = 'mentor_request'), 1,
  'the alumna is notified');

-- ================================================================ privacy
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.f2_my_matches()), 0, 'another student sees none of it');
select is((select count(*)::int from public.mentor_matches), 0, 'and cannot read the table');
select throws_ok($$ select public.f2_respond(pg_temp.id('m1'), true) $$, 'P0002', 'not_found', 'an outsider cannot answer');
select throws_ok($$ select public.f2_cancel(pg_temp.id('m1')) $$, 'P0002', 'not_found', 'nor cancel');
reset role;

-- ================================================================ answering and the cap
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.f2_respond(pg_temp.id('m1'), true) $$, 'P0002', 'not_found', 'the student cannot accept their own request');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select is((select count(*)::int from public.f2_my_matches() where my_role = 'mentor' and status = 'requested'), 1, 'the alumna sees the request');
select is((select pending from public.f2_mentor_summary()), 1, 'her summary counts one pending request');
select lives_ok($$ select public.f2_respond(pg_temp.id('m1'), true) $$, 'she accepts');
select is((select accepted from public.f2_mentor_summary()), 1, 'her summary counts one mentee');
select throws_ok($$ select public.f2_respond(pg_temp.id('m1'), false) $$, '22023', 'invalid_transition', 'an answered request cannot be answered again');
reset role;
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000001' and type = 'mentor_accepted'), 1,
  'the student is told');

-- the alumna's limit is 1 mentee: the next student's request cannot be accepted, and she drops out of suggestions
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
insert into ids select 'g4', public.f2_save_goal('software_job', 'Backend developer', null);
select is((select count(*)::int from public.f2_suggest_mentors(pg_temp.id('g4'))), 0, 'a full mentor is no longer suggested');
select throws_ok(format($$ select public.f2_request_mentor('a0000000-0000-0000-0000-000000000003', %L, null) $$, pg_temp.id('g4')),
  '22023', 'invalid_candidate', 'and cannot be asked');
reset role;
update public.alumni_open_to set max_mentees = 2 where user_id = 'a0000000-0000-0000-0000-000000000003';
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
insert into ids select 'm2', public.f2_request_mentor('a0000000-0000-0000-0000-000000000003', pg_temp.id('g4'), null);
reset role;
update public.alumni_open_to set max_mentees = 1 where user_id = 'a0000000-0000-0000-0000-000000000003';
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.f2_respond(pg_temp.id('m2'), true) $$, '22023', 'mentor_full', 'she cannot accept past her limit');
select lives_ok($$ select public.f2_respond(pg_temp.id('m2'), false) $$, 'but she can decline');
reset role;
select is((select status::text from public.mentor_matches where id = pg_temp.id('m2')), 'declined', 'the request is declined');

-- ================================================================ ending
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select public.f2_cancel(pg_temp.id('m2')) $$, '22023', 'invalid_transition', 'a declined request cannot be cancelled');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select lives_ok($$ select public.f2_cancel(pg_temp.id('m1')) $$, 'the student ends an accepted mentoring');
select is((select status::text from public.mentor_matches where id = pg_temp.id('m1')), 'ended', 'it is ended');
reset role;
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000003' and type = 'mentor_ended'), 1,
  'the alumna is told');

-- ================================================================ student limit and withdrawing
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
insert into ids select 'm3', public.f2_request_mentor('a0000000-0000-0000-0000-000000000003', pg_temp.id('g1'), null);
select lives_ok($$ select public.f2_cancel(pg_temp.id('m3')) $$, 'a student can withdraw a pending request');
select is((select status::text from public.mentor_matches where id = pg_temp.id('m3')), 'cancelled', 'it is cancelled');
reset role;

select * from finish();
rollback;
