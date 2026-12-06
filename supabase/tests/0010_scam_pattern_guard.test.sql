begin;
select plan(4);

select lives_ok(
  $$ insert into public.scam_patterns (signal, pattern) values ('pressure', 'act now|last chance') $$,
  'a valid pattern is saved');
select throws_ok(
  $$ insert into public.scam_patterns (signal, pattern) values ('pressure', '(unclosed') $$,
  '22023', 'invalid_pattern', 'a broken regular expression is refused on insert');
select throws_ok(
  $$ update public.scam_patterns set pattern = '[bad' where pattern = 'act now|last chance' $$,
  '22023', 'invalid_pattern', 'and on update');
select ok((select prosecdef from pg_proc where proname = 'scam_pattern_guard'),
  'the guard is a SECURITY DEFINER function');

select * from finish();
rollback;
