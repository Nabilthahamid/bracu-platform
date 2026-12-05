begin;
select plan(59);
-- Seed users: a..01 student.one, a..02 student.two, a..03 alumna.one (alumni), a..04 staff.one.
-- Seed forum: q..02 and q..06 are anonymous (both by student.two); q..01 is by student.one.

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

-- ================================================================ read access
select pg_temp.as_anon();
select throws_ok($$ select * from public.questions_public $$, '42501', null, 'signed out: the questions view is closed');
select throws_ok($$ select * from public.answers_public $$, '42501', null, 'signed out: the answers view is closed');
select throws_ok($$ select * from public.questions $$, '42501', null, 'signed out: the base table is closed');
reset role;

select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.questions_public), 10, 'a member sees the 10 approved public questions');
select is((select count(*)::int from public.questions), 0, 'a member reads no row of the questions base table');
select throws_ok($$ select author_id from public.questions $$, '42501', null, 'the author column of the base table is not selectable');
select is((select count(*)::int from public.answers), 0, 'a member reads no row of the answers base table');
select throws_ok($$ select author_id from public.answers $$, '42501', null, 'the author column of answers is not selectable');
select throws_ok($$ select author_id from public.comments $$, '42501', null, 'the author column of comments is not selectable');
select throws_ok($$ select reporter_id from public.content_reports $$, '42501', null, 'reporter ids are not selectable');
reset role;

-- a person whose account is not active reads nothing
update public.users set status = 'pending' where id = 'a0000000-0000-0000-0000-000000000002';
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.questions_public), 0, 'a pending account reads no questions');
select throws_ok($$ select public.post_question('A long enough title here', null, '{}', false) $$,
  '42501', 'not_allowed', 'a pending account cannot ask');
reset role;
update public.users set status = 'active' where id = 'a0000000-0000-0000-0000-000000000002';

-- ================================================================ anonymity
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select ok((select author_id is null and author_name is null and author_role is null
             from public.questions_public where id = 'f2000000-0000-0000-0000-000000000002'),
  'anonymous question: author id, name and role are null');
select ok((select created_at = date_trunc('day', created_at) from public.questions_public where id = 'f2000000-0000-0000-0000-000000000002'),
  'anonymous question: time is rounded to the day');
select is((select count(*)::int from public.questions_public where author_id = 'a0000000-0000-0000-0000-000000000002'), 3,
  'filtering by the anonymous author id finds only that person''s non-anonymous questions');
select is((select count(*)::int from public.questions_public where author_name = 'Fake Student Two'), 3,
  'filtering by the anonymous author name finds only non-anonymous questions');
select is((select count(*)::int from public.questions_public where is_anonymous and author_id is not null), 0,
  'no anonymous question carries an author id');
select ok((select author_role = 'student' from public.questions_public where id = 'f2000000-0000-0000-0000-000000000001'),
  'a normal question shows the author role');
select ok((select is_mine from public.questions_public where id = 'f2000000-0000-0000-0000-000000000001'),
  'is_mine is true for my own question');
reset role;

-- the asker of an anonymous question answers and comments on it: still hidden
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
create temp table t_ids as
  select public.post_answer('f2000000-0000-0000-0000-000000000002', 'Answering my own anonymous question to add detail.') as ans,
         public.post_comment('question', 'f2000000-0000-0000-0000-000000000002', 'A comment from the asker.') as com;
grant all on t_ids to public;
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select ok((select author_id is null and author_name is null and author_role is null
             from public.answers_public where id = (select ans from t_ids)),
  'the asker''s own answer on an anonymous question hides the author');
select ok((select author_id is null and author_name is null
             from public.comments_public where id = (select com from t_ids)),
  'the asker''s own comment on an anonymous question hides the author');
select is((select count(*)::int from public.answers_public where author_id = 'a0000000-0000-0000-0000-000000000002'), 0,
  'a join by author id on answers does not reveal the anonymous asker');
-- other people's answers on the same question keep their names
select ok((select author_name = 'Fake Alumna One' and author_role = 'alumnus'
             from public.answers_public where id = 'f3000000-0000-0000-0000-000000000003'),
  'an answer by someone else on an anonymous question shows its author and Alumni role');
reset role;

-- ================================================================ search
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.search_questions('scholarship')), 1,
  'English search finds the scholarship question');
select ok((select bool_and(author_id is null) from public.search_questions('masters scholarship') where is_anonymous),
  'search results for an anonymous question carry no author id');
select ok(exists (select 1 from public.search_questions('ইন্টার্নশিপ') where id = 'f2000000-0000-0000-0000-000000000004'),
  'Bangla search finds the Bangla question');
select ok(exists (select 1 from public.search_questions('স্কলারশিপ') where id = 'f2000000-0000-0000-0000-000000000006'),
  'Bangla search finds the anonymous Bangla question');
select is((select count(*)::int from public.search_questions(null, 'f1000000-0000-0000-0000-000000000003')), 2,
  'tag filter returns the two resume questions');
select ok((select bool_and(answer_count = 0 and accepted_answer_id is null) from public.search_questions(null, null, 'unanswered')),
  'the unanswered tab lists only unanswered questions');
select is((select count(*)::int from public.search_questions(null, null, 'newest', 5, 0)), 5, 'paging: 5 rows on the first page');
reset role;

-- ================================================================ votes
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.cast_vote('question', 'f2000000-0000-0000-0000-000000000001', 1) $$,
  '42501', 'not_allowed', 'you cannot vote on your own question');
select is(public.cast_vote('question', 'f2000000-0000-0000-0000-000000000004', 1), 1, 'an up vote on a question counts once');
select is(public.cast_vote('question', 'f2000000-0000-0000-0000-000000000004', 1), 1, 'voting the same way again does not double count');
select is(public.cast_vote('question', 'f2000000-0000-0000-0000-000000000004', -1), -1, 'changing the vote replaces it');
select is(public.cast_vote('question', 'f2000000-0000-0000-0000-000000000004', 0), 0, 'value 0 takes the vote back');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ update public.questions set score = 99 where id = 'f2000000-0000-0000-0000-000000000003' $$,
  '42501', null, 'a member cannot write the score directly');
select throws_ok($$ insert into public.votes (user_id, target_kind, target_id, value)
  values ('a0000000-0000-0000-0000-000000000002', 'question', 'f2000000-0000-0000-0000-000000000003', 1) $$,
  '42501', null, 'a member cannot insert a vote directly');
reset role;

-- ================================================================ accept
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select public.accept_answer('f2000000-0000-0000-0000-000000000001', 'f3000000-0000-0000-0000-000000000001') $$,
  '42501', 'not_allowed', 'only the asker can accept an answer');
select throws_ok($$ update public.questions set status = 'answered' where id = 'f2000000-0000-0000-0000-000000000001' $$,
  '42501', null, 'a member cannot write the status directly');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select lives_ok($$ select public.accept_answer('f2000000-0000-0000-0000-000000000001', 'f3000000-0000-0000-0000-000000000001') $$,
  'the asker accepts an answer');
reset role;
select is((select status::text from public.questions where id = 'f2000000-0000-0000-0000-000000000001'), 'answered',
  'accepting sets the question to answered');

-- ================================================================ reports
-- three different people report q..03 (by student.one); one person reporting three times is not enough
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select lives_ok($$ select public.report_content('question', 'f2000000-0000-0000-0000-000000000003', 'spam', null) $$, 'first report');
select throws_ok($$ select public.report_content('question', 'f2000000-0000-0000-0000-000000000003', 'spam', null) $$,
  '22023', 'invalid_already_reported', 'the same person cannot report the same item twice');
reset role;
select is((select moderation::text from public.questions where id = 'f2000000-0000-0000-0000-000000000003'), 'approved',
  'one reporter does not flag it');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select public.report_content('question', 'f2000000-0000-0000-0000-000000000003', 'scam', null);
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select public.report_content('question', 'f2000000-0000-0000-0000-000000000003', 'other', 'looks wrong');
reset role;
select is((select moderation::text from public.questions where id = 'f2000000-0000-0000-0000-000000000003'), 'flagged',
  'three different reporters flag the question');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.questions_public where id = 'f2000000-0000-0000-0000-000000000003'), 0,
  'a flagged question leaves the public view');
reset role;

-- ================================================================ staff
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select is((select count(*)::int from public.staff_report_queue()), 1, 'staff see one reported item in the queue');
select lives_ok($$ select public.staff_resolve_report((select report_id from public.staff_report_queue()), 'restore', 'fine') $$,
  'staff restore the item');
select is((select count(*)::int from public.audit_logs where action = 'forum.restore'), 1, 'the decision is audit-logged');
select is((select author_name from public.staff_reveal_author('f2000000-0000-0000-0000-000000000002')), 'Fake Student Two',
  'staff can reveal an anonymous author');
select is((select count(*)::int from public.audit_logs where action = 'forum.reveal_author'
            and entity_id = 'f2000000-0000-0000-0000-000000000002'), 1, 'the reveal wrote an audit row');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select * from public.staff_reveal_author('f2000000-0000-0000-0000-000000000002') $$,
  '42501', 'not_allowed', 'a student cannot reveal an author');
select throws_ok($$ select public.staff_manage_tag('Sneaky', true) $$, '42501', 'not_allowed', 'a student cannot manage tags');
select throws_ok($$ select * from public.staff_report_queue() $$, '42501', 'not_allowed', 'a student cannot open the moderation queue');
reset role;

-- ================================================================ daily limits
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ do $b$ begin for i in 1..10 loop
  perform public.post_question('Limit test question number ' || i, null, '{}', false); end loop; end $b$ $$,
  'ten questions in a day are allowed');
select throws_ok($$ select public.post_question('The eleventh question today', null, '{}', false) $$,
  'P0001', 'rate_limited', 'the 11th question in a day is refused');
select lives_ok($$ do $b$ begin for i in 1..30 loop
  perform public.post_answer('f2000000-0000-0000-0000-000000000008', 'Limit test answer ' || i); end loop; end $b$ $$,
  'thirty answers in a day are allowed');
select throws_ok($$ select public.post_answer('f2000000-0000-0000-0000-000000000008', 'The thirty first answer') $$,
  'P0001', 'rate_limited', 'the 31st answer in a day is refused');
select throws_ok($$ select public.post_question('Too many tags on this one', null,
  array(select id from public.tags limit 6), false) $$, '22023', 'invalid_tags', 'a question cannot carry six tags');
reset role;

select * from finish();
rollback;
