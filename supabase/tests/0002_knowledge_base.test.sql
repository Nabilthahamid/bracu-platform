begin;
select plan(12);

-- seed: source ...01 approved, ...02 draft. Users: a...01 student, a...04 staff.
insert into public.knowledge_chunks (source_id, chunk_index, content, embedding) values
  ('c0000000-0000-0000-0000-000000000001', 0, 'approved chunk', array_fill(0.1::float4, array[1024])::extensions.vector),
  ('c0000000-0000-0000-0000-000000000002', 0, 'draft chunk', array_fill(0.1::float4, array[1024])::extensions.vector);

select is_empty(
  $$ select c.relname from pg_class c join pg_namespace n on n.oid = c.relnamespace
     where n.nspname = 'public' and c.relkind in ('r','p')
       and (not c.relrowsecurity or not exists (select 1 from pg_policy p where p.polrelid = c.oid)) $$,
  'every public table still has RLS and a policy');

set local role anon;
select throws_ok($$ select count(*) from public.knowledge_chunks $$, '42501', null, 'anon cannot read chunks');
select throws_ok($$ select count(*) from public.knowledge_sources $$, '42501', null, 'anon cannot read sources');
reset role;

set local role authenticated;
set local request.jwt.claims = '{"sub":"a0000000-0000-0000-0000-000000000001","role":"authenticated"}';
select is((select count(*)::int from public.knowledge_sources), 1, 'a student sees only approved sources');
select is((select count(*)::int from public.knowledge_chunks), 1, 'a student sees only chunks of approved sources');
select is((select count(*)::int from public.match_chunks(array_fill(0.1::float4, array[1024])::extensions.vector, 5)), 1,
  'match_chunks never returns draft sources');
select throws_ok($$ insert into public.knowledge_sources (title, approval) values ('x', 'approved') $$,
  '42501', null, 'a student cannot add a source');
select throws_ok($$ select public.set_knowledge_source_approval('c0000000-0000-0000-0000-000000000002', 'approved') $$,
  '42501', 'staff only', 'a student cannot approve a source');
reset role;

set local role authenticated;
set local request.jwt.claims = '{"sub":"a0000000-0000-0000-0000-000000000004","role":"authenticated"}';
select is((select count(*)::int from public.knowledge_sources), 2, 'staff see draft and approved sources');
select throws_ok($$ insert into public.knowledge_sources (title, approval) values ('x', 'approved') $$,
  '42501', null, 'staff cannot insert an already-approved source directly');
select lives_ok($$ select public.set_knowledge_source_approval('c0000000-0000-0000-0000-000000000002', 'approved') $$,
  'staff can approve through the function');
reset role;
select is((select count(*)::int from public.audit_logs where action = 'knowledge_source_approved'), 1,
  'the approval wrote an audit log row');

select * from finish();
rollback;
