-- 0015: a staff-typed scam keyword is a regular expression. A broken one would make every
-- post fail at scoring time, so refuse it when it is saved.
create function public.scam_pattern_guard()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  begin
    perform '' ~* new.pattern;
  exception when others then
    raise exception 'invalid_pattern' using errcode = '22023';
  end;
  return new;
end;
$$;
revoke all on function public.scam_pattern_guard() from public, anon, authenticated;

create trigger scam_patterns_guard
  before insert or update of pattern on public.scam_patterns
  for each row execute function public.scam_pattern_guard();
