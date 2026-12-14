-- DEMO ONLY (fake data). Creates demo accounts in the hosted demo project. The OWNER runs this:
-- Supabase dashboard > SQL Editor, after `npx supabase db push`.
-- 1. Replace CHANGE-ME below with your own password (at least 12 characters). Do not commit it.
-- 2. Run. It is safe to run again: accounts that already exist are left alone.
do $$
declare
  pw text := 'CHANGE-ME';
  a record; uid uuid;
begin
  if pw = 'CHANGE-ME' or length(pw) < 12 then
    raise exception 'Set your own password (12 characters or more) in the line: pw text := ...';
  end if;
  set local session_replication_role = replica;  -- example.test addresses skip the BRACU-only sign-up check
  for a in
    select * from (values
      ('student.one@example.test', 'Fake Student One', 'student'),
      ('student.two@example.test', 'Fake Student Two', 'student'),
      ('alumna.one@example.test',  'Fake Alumna One',  'alumni'),
      ('teacher.demo@example.test','Fake Teacher Demo','teacher'),
      ('staff.one@example.test',   'Fake Staff One',   'ocsar_staff')
    ) t(email, name, role)
  loop
    if exists (select 1 from auth.users u where u.email = a.email) then continue; end if;
    uid := gen_random_uuid();
    insert into auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at,
      raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token,
      email_change_token_new, email_change)
    values (uid, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', a.email,
      extensions.crypt(pw, extensions.gen_salt('bf')), now(),
      '{"provider":"email","providers":["email"]}'::jsonb, '{}'::jsonb, now(), now(), '', '', '', '');
    insert into auth.identities (provider_id, user_id, identity_data, provider, created_at, updated_at, last_sign_in_at)
    values (uid::text, uid, jsonb_build_object('sub', uid::text, 'email', a.email), 'email', now(), now(), now());
    insert into public.users (id, email, full_name, status) values (uid, a.email, a.name, 'active');
    insert into public.user_roles (user_id, role_id, scope_type)
    select uid, r.id, 'global' from public.roles r where r.code = a.role;
    if a.role = 'alumni' then
      insert into public.alumni_open_to (user_id, mentoring, max_mentees, topics)
      values (uid, true, 3, array['backend','machine learning','careers']);
    end if;
  end loop;
end $$;
