begin;
select no_plan();
-- Asker: a..01 (seeded ai_processing consent). a..02 another student. Alumni b1..b5 created here.

create or replace function pg_temp.as_user(uid text) returns void language plpgsql as $f$
begin
  perform set_config('request.jwt.claims', json_build_object('sub', uid, 'role', 'authenticated')::text, true);
  set local role authenticated;
end $f$;
create temp table ids (k text primary key, v text);
grant all on ids to public;
create function pg_temp.id(k text) returns text language sql stable as $f$ select v from ids where k = $1 $f$;
create function pg_temp.al(n int) returns uuid language sql immutable as $f$ select ('ab000000-0000-0000-0000-00000000000' || n)::uuid $f$;

update public.alumni_open_to set mentoring = false;  -- only the people made below take part
insert into public.users (id, email, student_id, full_name, status)
  select pg_temp.al(n), 'ask.al' || n || '@example.test', '9000000' || n, 'Fake Alum ' || n, 'active' from generate_series(1, 5) n;
insert into public.user_roles (user_id, role_id)
  select pg_temp.al(n), r.id from generate_series(1, 5) n, public.roles r where r.code = 'alumni';
insert into public.alumni_open_to (user_id, mentoring) select pg_temp.al(n), true from generate_series(1, 5) n;
-- 1 to 4 consent; 5 does not
insert into public.consents (user_id, purpose, policy_version, granted)
  select pg_temp.al(n), 'ai_processing', 'draft-0', true from generate_series(1, 4) n;

select is((select count(*)::int from pg_class c join pg_namespace n on n.oid = c.relnamespace
            where n.nspname = 'public' and c.relname in ('ask_requests', 'question_routes') and c.relrowsecurity), 2, 'RLS on for both tables');

select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
insert into ids select 'q1', public.post_question('How do I prepare for a backend interview?', 'Python roles', '{}', true);
insert into ids select 'q2', public.post_question('How do I write my first resume well?', null, '{}');
insert into ids select 'q3', public.post_question('Which skills matter for data jobs?', null, '{}');
insert into ids select 'q4', public.post_question('Is a masters degree worth it for me?', null, '{}');
reset role;

-- ================================================================ asking
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select public.ask_alumni(pg_temp.id('q1')::uuid) $$, 'P0002', null, 'you can only send your own question');
select throws_ok($$ select * from public.ask_status(pg_temp.id('q1')::uuid) $$, '42501', null, 'nor read its status');
reset role;
insert into public.consents (user_id, purpose, policy_version, granted, granted_at)
  values ('a0000000-0000-0000-0000-000000000001', 'ai_processing', 'draft-0', false, now() + interval '1 second');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.ask_alumni(pg_temp.id('q1')::uuid) $$, '22023', 'consent_required', 'no consent, no AI');
reset role;
insert into public.consents (user_id, purpose, policy_version, granted, granted_at)
  values ('a0000000-0000-0000-0000-000000000001', 'ai_processing', 'draft-0', true, now() + interval '2 seconds');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select lives_ok($$ select public.ask_alumni(pg_temp.id('q1')::uuid) $$, 'the asker sends the question');
select throws_ok($$ select public.ask_alumni(pg_temp.id('q1')::uuid) $$, '22023', 'already_requested', 'only once per question');
select is((select status from public.ask_status(pg_temp.id('q1')::uuid)), 'queued', 'it is waiting for the AI');
select throws_ok($$ insert into public.question_routes (question_id, alumni_id, expires_at) values (pg_temp.id('q1')::uuid, pg_temp.al(1), now()) $$, '42501', null, 'no direct writes to routes');
select throws_ok($$ select public.ask_route_input(pg_temp.id('q1')::uuid) $$, '42501', null, 'clients cannot read the candidate list');
select throws_ok($$ select public.complete_ask_route(pg_temp.id('q1')::uuid, '[]') $$, '42501', null, 'clients cannot pick alumni');
reset role;
select is((select count(*)::int from public.jobs j, jsonb_object_keys(j.payload) k where j.type = 'ask_route' and k not in ('question_id', 'user_id')), 0, 'the job carries ids only');

-- ================================================================ what the AI service gets
select is((select count(*)::int from jsonb_array_elements(public.ask_route_input(pg_temp.id('q1')::uuid) -> 'candidates')), 4, 'only consenting alumni are candidates');
select ok(public.ask_route_input(pg_temp.id('q1')::uuid)::text !~* 'Fake Alum|Fake Student|@example', 'no names or emails go to the model');
update public.alumni_open_to set mentoring = false where user_id = pg_temp.al(4);
select ok(not public.f3_eligible(pg_temp.al(4)), 'mentoring off: not a candidate');
update public.alumni_open_to set mentoring = true where user_id = pg_temp.al(4);
select ok(not public.f3_eligible(pg_temp.al(5)), 'no consent: not a candidate');

-- alumnus 4 pauses
select pg_temp.as_user(pg_temp.al(4)::text);
select lives_ok($$ select public.set_ask_settings(true, true, 3) $$, 'an alumnus pauses');
select is((select paused from public.my_ask_settings()), true, 'and sees it');
select throws_ok($$ select public.set_ask_settings(true, false, 0) $$, '22023', 'invalid_limit', 'weekly limit 1 to 10');
reset role;
select ok(not public.f3_eligible(pg_temp.al(4)), 'paused: not a candidate');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.set_ask_settings(true, false, 3) $$, '42501', null, 'a student has no alumni settings');
reset role;

-- ================================================================ routing
-- the AI (here: a fixed list) names five people; paused and non-consenting ones are dropped, at most 3 kept
select is(public.complete_ask_route(pg_temp.id('q1')::uuid, jsonb_build_array(
    jsonb_build_object('alumni_id', pg_temp.al(5), 'score', 0.99, 'reason', 'x'),
    jsonb_build_object('alumni_id', pg_temp.al(4), 'score', 0.98, 'reason', 'x'),
    jsonb_build_object('alumni_id', pg_temp.al(1), 'score', 0.9, 'reason', 'Matches your skills: Python'),
    jsonb_build_object('alumni_id', pg_temp.al(2), 'score', 0.8, 'reason', 'x'),
    jsonb_build_object('alumni_id', pg_temp.al(3), 'score', 7, 'reason', 'x'))), 3, 'three eligible alumni are asked');
select is((select count(*)::int from public.notifications where type = 'ask_offer'), 3, 'each is notified');
select is((select fit_score from public.question_routes where alumni_id = pg_temp.al(3)), 1.0000, 'a wild score is clamped');

select pg_temp.as_user(pg_temp.al(1)::text);
select is((select count(*)::int from public.my_ask_inbox()), 1, 'the alumnus sees the offer');
select is((select count(*)::int from public.question_routes), 1, 'and only their own route');
select is((select count(*)::int from public.ask_requests), 0, 'but not who asked');
insert into ids select 'r1', route_id from public.my_ask_inbox();
reset role;
select pg_temp.as_user(pg_temp.al(2)::text);
select throws_ok($$ select public.respond_ask(pg_temp.id('r1')::uuid, true) $$, 'P0002', null, 'cannot answer someone else''s offer');
reset role;
select pg_temp.as_user(pg_temp.al(1)::text);
select lives_ok($$ select public.respond_ask(pg_temp.id('r1')::uuid, true) $$, 'accept');
select throws_ok($$ select public.respond_ask(pg_temp.id('r1')::uuid, false) $$, '22023', 'not_open', 'cannot change the answer');
reset role;
select is((select count(*)::int from public.notifications where type = 'ask_accepted' and user_id = 'a0000000-0000-0000-0000-000000000001'), 1, 'the asker is told');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select accepted from public.ask_status(pg_temp.id('q1')::uuid)), 1, 'the asker sees one accepted');
reset role;

-- ================================================================ decline and expiry move on
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select public.ask_alumni(pg_temp.id('q2')::uuid);
reset role;
select public.complete_ask_route(pg_temp.id('q2')::uuid, jsonb_build_array(jsonb_build_object('alumni_id', pg_temp.al(2), 'score', 0.5, 'reason', 'x')));
select pg_temp.as_user(pg_temp.al(2)::text);
select public.respond_ask((select route_id from public.my_ask_inbox() where question_id = pg_temp.id('q2')::uuid), false);
reset role;
select is((select status || ':' || round_no from public.ask_requests where question_id = pg_temp.id('q2')::uuid), 'queued:2', 'all declined: a second round is queued');
select ok(public.ask_route_input(pg_temp.id('q2')::uuid)::text not like '%' || pg_temp.al(2) || '%', 'who declined is not asked again');
select public.complete_ask_route(pg_temp.id('q2')::uuid, jsonb_build_array(jsonb_build_object('alumni_id', pg_temp.al(3), 'score', 0.5, 'reason', 'x')));
update public.question_routes set expires_at = now() - interval '1 minute' where question_id = pg_temp.id('q2')::uuid and status = 'offered';
select is(public.expire_ask_routes(), 1, 'an unanswered offer expires');
select is((select round_no::int from public.ask_requests where question_id = pg_temp.id('q2')::uuid), 3, 'third round queued');
select public.complete_ask_route(pg_temp.id('q2')::uuid, '[]');
select is((select status from public.ask_requests where question_id = pg_temp.id('q2')::uuid), 'no_match', 'nobody left: no_match');
select is((select count(*)::int from public.notifications where type = 'ask_no_match'), 1, 'the asker is told');

-- ================================================================ limits
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select lives_ok($$ select public.ask_alumni(pg_temp.id('q3')::uuid) $$, 'third ask this week');
select throws_ok($$ select public.ask_alumni(pg_temp.id('q4')::uuid) $$, 'P0001', 'rate_limited', 'the fourth is refused');
reset role;
update public.alumni_open_to set ask_weekly_limit = 1 where user_id = pg_temp.al(1);
select ok(not public.f3_eligible(pg_temp.al(1)), 'an alumnus at their weekly limit is skipped');
select public.fail_ask_route(pg_temp.id('q3')::uuid, 'model_error');
select is((select status from public.ask_requests where question_id = pg_temp.id('q3')::uuid), 'failed', 'a failure is recorded');

select * from finish();
rollback;
