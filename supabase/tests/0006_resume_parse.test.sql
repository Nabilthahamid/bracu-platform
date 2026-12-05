begin;
select plan(17);
-- seed users: a..01 student with ai_processing consent, a..02 student without consent

create or replace function pg_temp.as_user(uid text) returns void language plpgsql as $f$
begin
  perform set_config('request.jwt.claims', json_build_object('sub', uid, 'role', 'authenticated')::text, true);
  set local role authenticated;
end $f$;

-- ---------------------------------------------------------------- guards
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok(
  $$ select public.request_resume_parse('a0000000-0000-0000-0000-000000000002/r.pdf', 'application/pdf', 100) $$,
  '42501', 'ai_processing consent required', 'no consent: refused');
reset role;

select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok(
  $$ select public.request_resume_parse('a0000000-0000-0000-0000-000000000002/r.pdf', 'application/pdf', 100) $$,
  '42501', 'file must be in your own folder', 'someone else''s folder: refused');
select throws_ok(
  $$ select public.request_resume_parse('a0000000-0000-0000-0000-000000000001/r.exe', 'application/x-msdownload', 100) $$,
  '22023', 'unsupported file type', 'bad file type: refused');

-- ---------------------------------------------------------------- happy path
create temp table made as
  select public.request_resume_parse('a0000000-0000-0000-0000-000000000001/resume/a.pdf', 'application/pdf', 1234) as id;
grant all on made to public;
select ok((select id is not null from made), 'a request returns a suggestion id');
select is((select parse_status from public.profile_suggestions where id = (select id from made)),
  'queued', 'new suggestion is queued');
reset role;

select is((select count(*)::int from public.jobs where type = 'resume_parse'
            and payload->>'suggestion_id' = (select id::text from made)),
  1, 'one resume_parse job was queued');

-- ---------------------------------------------------------------- clients cannot write results
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok(
  $$ select public.complete_resume_parse((select id from made), '{"headline":"x"}'::jsonb) $$,
  '42501', null, 'a client cannot complete a parse');
select throws_ok(
  $$ select public.fail_resume_parse((select id from made), 'x') $$,
  '42501', null, 'a client cannot fail a parse');
select throws_ok(
  $$ update public.profile_suggestions set parse_status = 'ready' where id = (select id from made) $$,
  '42501', null, 'a client cannot edit the status column');
reset role;

-- ---------------------------------------------------------------- the server writes the result
set local role service_role;
select lives_ok($$ select public.start_resume_parse((select id from made)) $$, 'server marks it running');
select lives_ok(
  $$ select public.complete_resume_parse((select id from made), '{"headline":"Fake engineer"}'::jsonb) $$,
  'server stores the result');
select throws_ok(
  $$ select public.complete_resume_parse((select id from made), '{"headline":"again"}'::jsonb) $$,
  'P0002', 'no such pending suggestion', 'a result cannot be replaced');
reset role;

select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select suggested->>'headline' from public.profile_suggestions where id = (select id from made)),
  'Fake engineer', 'the owner reads the result');
select is((select parse_status from public.profile_suggestions where id = (select id from made)),
  'ready', 'status is ready');
reset role;

select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.profile_suggestions), 0, 'another user sees nothing');
reset role;

-- ---------------------------------------------------------------- consent withdrawn
insert into public.consents (user_id, purpose, policy_version, granted, granted_at)
  values ('a0000000-0000-0000-0000-000000000001', 'ai_processing', 'draft-0', false, now() + interval '1 minute');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok(
  $$ select public.request_resume_parse('a0000000-0000-0000-0000-000000000001/resume/b.pdf', 'application/pdf', 10) $$,
  '42501', 'ai_processing consent required', 'withdrawn consent: refused at once');
reset role;

-- ---------------------------------------------------------------- daily limit
insert into public.consents (user_id, purpose, policy_version, granted, granted_at)
  values ('a0000000-0000-0000-0000-000000000001', 'ai_processing', 'draft-0', true, now() + interval '2 minutes');
insert into public.profile_suggestions (user_id)
  select 'a0000000-0000-0000-0000-000000000001' from generate_series(1, 4);
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok(
  $$ select public.request_resume_parse('a0000000-0000-0000-0000-000000000001/resume/c.pdf', 'application/pdf', 10) $$,
  '53400', 'daily resume limit reached', 'sixth request in a day: refused');
reset role;

select * from finish();
rollback;
