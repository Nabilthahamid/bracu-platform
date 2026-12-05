-- 0014: sign-up no longer waits for an email confirmation (owner's request, pilot convenience).
-- A new account is created `active` at once. The BRACU-domain / alumni-list check still runs.
-- Trade-off: nobody proves they own the address, so we do NOT write an approved `verifications`
-- row at sign-up any more. Identity stays "unverified" until an alumnus claims a record with
-- their token (claim_alumni_record) or staff approve a verification. A student role is still
-- given to @g.bracu.ac.bd addresses (ASSUMPTION: acceptable for the pilot; to confirm with OCSAR).
create or replace function public.handle_auth_user()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  if tg_op = 'INSERT' then
    if not public.can_sign_up(new.email) then
      raise exception 'only BRACU email addresses can sign up' using errcode = 'P0001';
    end if;
    insert into public.users (id, email, full_name, status)
    values (
      new.id, lower(new.email),
      coalesce(nullif(trim(new.raw_user_meta_data ->> 'full_name'), ''), split_part(new.email, '@', 1)),
      'active'
    );
    if lower(new.email) like '%@g.bracu.ac.bd' then
      insert into public.user_roles (user_id, role_id, scope_type)
      select new.id, r.id, 'global' from public.roles r where r.code = 'student'
      on conflict do nothing;
    end if;
  end if;
  return new;
end;
$$;
