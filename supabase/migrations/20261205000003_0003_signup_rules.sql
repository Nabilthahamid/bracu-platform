-- 0003: server-side sign-up rules (F1).
-- 1. Only BRACU email addresses may create an account.
-- 2. Every auth user gets a public.users row (status 'pending').
-- 3. When the email is confirmed the account becomes 'active' and a verification is recorded.
-- The Flutter app repeats the domain check only to show a friendlier message.

-- ASSUMPTION: BRACU student addresses end in @g.bracu.ac.bd and staff in @bracu.ac.bd.
-- To confirm with OCSAR (open-questions.md). Alumni with personal emails join through an
-- alumni_records claim token in a later phase, not through this path.
create function public.is_bracu_email(address text)
returns boolean
language sql immutable set search_path = ''
as $$
  select address ~* '^[^@\s]+@(g\.)?bracu\.ac\.bd$';
$$;

create function public.handle_auth_user()
returns trigger
language plpgsql security definer set search_path = ''
as $$
declare
  became_confirmed boolean :=
    new.email_confirmed_at is not null
    and (tg_op = 'INSERT' or old.email_confirmed_at is null);
begin
  if tg_op = 'INSERT' then
    if not public.is_bracu_email(new.email) then
      raise exception 'only BRACU email addresses can sign up' using errcode = 'P0001';
    end if;
    insert into public.users (id, email, full_name, status)
    values (
      new.id, lower(new.email),
      coalesce(nullif(trim(new.raw_user_meta_data ->> 'full_name'), ''), split_part(new.email, '@', 1)),
      'pending'
    );
  end if;

  if became_confirmed then
    update public.users set status = 'active'
     where id = new.id and status = 'pending' and deleted_at is null;
    if found then
      insert into public.verifications (user_id, method, status, reviewed_at, note)
      values (new.id, 'bracu_email', 'approved', now(), 'email confirmed');
    end if;
  end if;
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_auth_user();
create trigger on_auth_user_confirmed
  after update of email_confirmed_at on auth.users
  for each row execute function public.handle_auth_user();

-- Reject bad domains before GoTrue stores anything (clearer failure than an after-insert error).
create function public.reject_non_bracu_signup()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_bracu_email(new.email) then
    raise exception 'only BRACU email addresses can sign up' using errcode = 'P0001';
  end if;
  return new;
end;
$$;
create trigger before_auth_user_created
  before insert on auth.users
  for each row execute function public.reject_non_bracu_signup();

revoke all on function public.is_bracu_email(text) from public;
grant execute on function public.is_bracu_email(text) to authenticated, service_role, supabase_auth_admin;
