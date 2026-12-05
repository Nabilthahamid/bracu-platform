-- 0005 (P2): server-side rules for identity. Clients never write status or role columns;
-- they call these SECURITY DEFINER functions, each with a fixed (empty) search_path.

-- ---------------------------------------------------------------- internal helpers (not callable by clients)
create function public.log_audit(p_action text, p_entity_type text, p_entity_id uuid, p_meta jsonb default null)
returns void
language sql security definer set search_path = ''
as $$
  insert into public.audit_logs (actor_id, action, entity_type, entity_id, meta)
  values ((select auth.uid()), p_action, p_entity_type, p_entity_id, p_meta);
$$;

create function public.notify_user(p_user uuid, p_type text, p_title text, p_body text default null, p_link text default null)
returns void
language sql security definer set search_path = ''
as $$
  insert into public.notifications (user_id, type, title, body, deep_link)
  values (p_user, p_type, p_title, p_body, p_link);
$$;
revoke all on function public.log_audit(text, text, uuid, jsonb) from public, anon, authenticated;
revoke all on function public.notify_user(uuid, text, text, text, text) from public, anon, authenticated;

-- ---------------------------------------------------------------- sign-up: BRACU email OR an unclaimed alumni record
-- Replaces the 0003 guard. An alumnus whose personal email is in OCSAR's list may create an
-- account with it; confirming the email proves they own it. ASSUMPTION: to confirm with a lawyer.
create function public.can_sign_up(address text)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select public.is_bracu_email(address)
    or exists (
      select 1 from public.alumni_records r
      where lower(r.personal_email) = lower(address)
        and r.claimed_at is null
        and (r.claim_expires_at is null or r.claim_expires_at > now())
    );
$$;
revoke all on function public.can_sign_up(text) from public;
grant execute on function public.can_sign_up(text) to supabase_auth_admin, service_role;

create or replace function public.reject_non_bracu_signup()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.can_sign_up(new.email) then
    raise exception 'only BRACU email addresses can sign up' using errcode = 'P0001';
  end if;
  return new;
end;
$$;

create or replace function public.handle_auth_user()
returns trigger
language plpgsql security definer set search_path = ''
as $$
declare
  became_confirmed boolean :=
    new.email_confirmed_at is not null
    and (tg_op = 'INSERT' or old.email_confirmed_at is null);
  how public.verification_method;
begin
  if tg_op = 'INSERT' then
    if not public.can_sign_up(new.email) then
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
      how := case when public.is_bracu_email(new.email) then 'bracu_email' else 'alumni_record' end;
      insert into public.verifications (user_id, method, status, reviewed_at, note)
      values (new.id, how, 'approved', now(), 'email confirmed');
      -- Only @g.bracu.ac.bd addresses become students automatically. Staff and alumni
      -- roles are never automatic: alumni claim a record; staff are granted by an admin.
      if lower(new.email) like '%@g.bracu.ac.bd' then
        insert into public.user_roles (user_id, role_id, scope_type)
        select new.id, r.id, 'global' from public.roles r where r.code = 'student'
        on conflict do nothing;
      end if;
    end if;
  end if;
  return new;
end;
$$;

-- ---------------------------------------------------------------- alumni import (staff) and claim (alumnus)
create function public.import_alumni_batch(p_source text, p_rows jsonb)
returns table (out_student_id text, out_full_name text, out_personal_email text, out_claim_token text)
language plpgsql security definer set search_path = ''
as $$
declare
  batch uuid;
  r jsonb;
  tok text;
  dept uuid;
  sid text;
begin
  if not public.is_staff() then
    raise exception 'staff only' using errcode = '42501';
  end if;
  if jsonb_typeof(p_rows) <> 'array' or jsonb_array_length(p_rows) = 0 then
    raise exception 'rows must be a non-empty array' using errcode = '22023';
  end if;
  insert into public.alumni_import_batches (source, imported_by, total_rows, matched_rows)
  values (left(p_source, 60), (select auth.uid()), jsonb_array_length(p_rows), 0)
  returning id into batch;

  for r in select * from jsonb_array_elements(p_rows) loop
    sid := nullif(trim(r ->> 'student_id'), '');
    -- skip rows with no identity, or whose student id is already in the system
    if sid is null or exists (select 1 from public.alumni_records a where a.student_id = sid) then
      continue;
    end if;
    select d.id into dept from public.departments d where d.code = r ->> 'department_code';
    tok := 'brc_' || encode(extensions.gen_random_bytes(18), 'hex');
    insert into public.alumni_records (
      import_batch_id, student_id, full_name, personal_email, convocation_no,
      department_id, graduation_year, claim_token_hash, claim_expires_at
    ) values (
      batch, sid, r ->> 'full_name', lower(r ->> 'personal_email'), (r ->> 'convocation_no')::smallint,
      dept, (r ->> 'graduation_year')::smallint,
      encode(extensions.digest(tok, 'sha256'), 'hex'), now() + interval '30 days'
    );
    out_student_id := sid;
    out_full_name := r ->> 'full_name';
    out_personal_email := lower(r ->> 'personal_email');
    out_claim_token := tok;   -- shown to staff ONCE; only its hash is stored
    return next;
  end loop;
  perform public.log_audit('alumni_import', 'alumni_import_batch', batch,
    jsonb_build_object('rows', jsonb_array_length(p_rows)));
end;
$$;

create function public.claim_alumni_record(p_token text)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  uid uuid := (select auth.uid());
  u public.users%rowtype;
  rec public.alumni_records%rowtype;
begin
  if uid is null then
    raise exception 'login required' using errcode = '42501';
  end if;
  select * into u from public.users where id = uid and status = 'active' and deleted_at is null;
  if not found then
    raise exception 'confirm your email first' using errcode = '42501';
  end if;

  select * into rec from public.alumni_records
   where claim_token_hash = encode(extensions.digest(p_token, 'sha256'), 'hex')
     and claimed_at is null
     and (claim_expires_at is null or claim_expires_at > now())
   for update;
  if not found then
    raise exception 'invalid or expired claim token' using errcode = 'P0002';
  end if;
  -- The link was issued to a specific email. A different person cannot use a forwarded link.
  if rec.personal_email is not null
     and lower(rec.personal_email) <> lower(u.email)
     and not public.is_bracu_email(u.email) then
    raise exception 'this claim link was issued to a different email' using errcode = '42501';
  end if;

  update public.alumni_records
     set user_id = uid, claimed_at = now(), claim_token_hash = null
   where id = rec.id;
  update public.users set student_id = rec.student_id
   where id = uid and student_id is null
     and not exists (select 1 from public.users o where o.student_id = rec.student_id);
  insert into public.profiles (user_id, department_id, batch_year, is_alumni, updated_at)
  values (uid, rec.department_id, rec.graduation_year, true, now())
  on conflict (user_id) do update
    set is_alumni = true,
        department_id = coalesce(public.profiles.department_id, excluded.department_id),
        batch_year = coalesce(public.profiles.batch_year, excluded.batch_year),
        updated_at = now();
  insert into public.user_roles (user_id, role_id, scope_type)
  select uid, r.id, 'global' from public.roles r where r.code = 'alumni'
  on conflict do nothing;
  insert into public.verifications (user_id, method, status, reviewed_at, note)
  values (uid, 'alumni_record', 'approved', now(), 'claimed alumni record');
  update public.alumni_import_batches set matched_rows = coalesce(matched_rows, 0) + 1
   where id = rec.import_batch_id;
  perform public.log_audit('alumni_claim', 'alumni_record', rec.id, null);
  perform public.notify_user(uid, 'verification', 'You are verified as an alumnus', null, '/account');
end;
$$;

-- ---------------------------------------------------------------- manual verification queue (staff)
create function public.review_verification(p_verification uuid, p_approve boolean, p_note text default null)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  v public.verifications%rowtype;
begin
  if not public.is_staff() then
    raise exception 'staff only' using errcode = '42501';
  end if;
  update public.verifications
     set status = case when p_approve then 'approved'::public.verification_status else 'rejected'::public.verification_status end,
         reviewed_by = (select auth.uid()), reviewed_at = now(), note = coalesce(p_note, note)
   where id = p_verification and status = 'pending'
  returning * into v;
  if not found then
    raise exception 'no pending verification' using errcode = 'P0002';
  end if;
  if p_approve then
    update public.users set status = 'active' where id = v.user_id and status = 'pending' and deleted_at is null;
  end if;
  perform public.log_audit('verification_' || case when p_approve then 'approved' else 'rejected' end,
    'verification', v.id, null);
  perform public.notify_user(v.user_id, 'verification',
    case when p_approve then 'Your account was verified' else 'Your verification was not approved' end,
    p_note, '/account');
end;
$$;

-- ---------------------------------------------------------------- roles (admin only)
create function public.grant_role(p_user uuid, p_role text, p_scope_type text default 'global', p_scope_id uuid default null)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.has_role('admin') then
    raise exception 'admin only' using errcode = '42501';
  end if;
  insert into public.user_roles (user_id, role_id, scope_type, scope_id, granted_by)
  select p_user, r.id, p_scope_type, p_scope_id, (select auth.uid())
  from public.roles r where r.code = p_role;
  if not found then
    raise exception 'unknown role' using errcode = 'P0002';
  end if;
  perform public.log_audit('role_granted', 'user', p_user, jsonb_build_object('role', p_role));
exception when unique_violation then
  null;  -- already has the role
end;
$$;

create function public.revoke_role(p_user uuid, p_role text)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.has_role('admin') then
    raise exception 'admin only' using errcode = '42501';
  end if;
  delete from public.user_roles ur using public.roles r
   where ur.role_id = r.id and ur.user_id = p_user and r.code = p_role;
  perform public.log_audit('role_revoked', 'user', p_user, jsonb_build_object('role', p_role));
end;
$$;

-- ---------------------------------------------------------------- data-subject requests
drop policy dsr_staff_update on public.data_subject_requests;
revoke update on public.data_subject_requests from authenticated;

create function public.handle_data_request(p_request uuid, p_status public.request_status, p_note text default null)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'staff only' using errcode = '42501';
  end if;
  update public.data_subject_requests
     set status = p_status, handled_by = (select auth.uid()),
         completed_at = case when p_status in ('done', 'rejected') then now() else completed_at end,
         detail = case when p_note is null then detail else coalesce(detail || E'\n', '') || '[staff] ' || p_note end
   where id = p_request;
  if not found then
    raise exception 'unknown request' using errcode = 'P0002';
  end if;
  perform public.log_audit('data_request_' || p_status::text, 'data_subject_request', p_request, null);
end;
$$;

-- Erase a person's data (staff action for an 'erase' request). Keeps the users row, anonymised,
-- so audit logs and consent records stay valid. ASSUMPTION: consents are kept as proof (to confirm
-- with a lawyer). The login itself is removed by the server with the Auth admin API, and files by
-- the delete_storage_objects job queued here.
create function public.erase_user(p_user uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  keys jsonb;
begin
  if not public.is_staff() then
    raise exception 'staff only' using errcode = '42501';
  end if;
  select coalesce(jsonb_agg(jsonb_build_object('bucket', f.bucket, 'key', f.storage_key)), '[]'::jsonb)
    into keys from public.files f where f.owner_id = p_user;

  update public.profiles set avatar_file_id = null where user_id = p_user;
  update public.verifications set evidence_file_id = null, note = null where user_id = p_user;
  delete from public.profile_suggestions where user_id = p_user;
  delete from public.user_skills where user_id = p_user;
  delete from public.education_entries where user_id = p_user;
  delete from public.work_entries where user_id = p_user;
  delete from public.notification_preferences where user_id = p_user;
  delete from public.notifications where user_id = p_user;
  delete from public.devices where user_id = p_user;
  delete from public.files where owner_id = p_user;
  delete from public.profiles where user_id = p_user;
  update public.alumni_records
     set user_id = null, personal_email = null, full_name = null, claim_token_hash = null
   where user_id = p_user;
  delete from public.user_roles where user_id = p_user;
  update public.users
     set email = 'erased+' || id::text || '@invalid.example', full_name = 'Deleted user',
         phone = null, student_id = null, status = 'deactivated', deleted_at = now()
   where id = p_user;
  update public.data_subject_requests
     set status = 'done', completed_at = now(), handled_by = (select auth.uid())
   where user_id = p_user and kind = 'erase' and status in ('open', 'in_progress');

  insert into public.jobs (type, payload) values
    ('delete_storage_objects', jsonb_build_object('user_id', p_user, 'objects', keys)),
    ('delete_auth_user', jsonb_build_object('user_id', p_user));
  perform public.log_audit('user_erased', 'user', p_user, null);
end;
$$;

-- ---------------------------------------------------------------- private file storage
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'user-files', 'user-files', false, 10485760,
  array['application/pdf',
        'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
        'image/png', 'image/jpeg']
)
on conflict (id) do nothing;

-- Each person works only inside a folder named after their user id. Downloads are by
-- short-lived signed link (the app asks for one); nothing is public.
create policy user_files_insert on storage.objects for insert to authenticated
  with check (bucket_id = 'user-files' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy user_files_select on storage.objects for select to authenticated
  using (bucket_id = 'user-files' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy user_files_delete on storage.objects for delete to authenticated
  using (bucket_id = 'user-files' and (storage.foldername(name))[1] = (select auth.uid())::text);

-- Staff opening someone's private file: logged, then the server signs a link.
create function public.staff_open_file(p_file uuid)
returns table (out_bucket text, out_key text)
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'staff only' using errcode = '42501';
  end if;
  perform public.log_audit('staff_opened_file', 'file', p_file, null);
  return query select f.bucket::text, f.storage_key::text from public.files f where f.id = p_file;
end;
$$;

-- ---------------------------------------------------------------- job queue (server only)
create function public.enqueue_job(p_type text, p_payload jsonb default null, p_run_at timestamptz default now())
returns uuid
language sql security definer set search_path = ''
as $$
  insert into public.jobs (type, payload, run_at) values (p_type, p_payload, p_run_at) returning id;
$$;

create function public.claim_job(p_types text[] default null)
returns setof public.jobs
language sql security definer set search_path = ''
as $$
  update public.jobs j
     set status = 'running', locked_at = now(), attempts = attempts + 1
   where j.id = (
     select id from public.jobs
      where status = 'queued' and run_at <= now() and (p_types is null or type = any (p_types))
      order by run_at
      for update skip locked
      limit 1)
  returning j.*;
$$;

create function public.complete_job(p_job uuid)
returns void
language sql security definer set search_path = ''
as $$
  update public.jobs set status = 'done', locked_at = null where id = p_job;
$$;

-- Retry up to 3 attempts with a growing delay, then mark failed.
create function public.fail_job(p_job uuid, p_error text)
returns void
language sql security definer set search_path = ''
as $$
  update public.jobs
     set status = case when attempts >= 3 then 'failed'::public.job_status else 'queued'::public.job_status end,
         run_at = now() + (attempts * interval '1 minute'),
         locked_at = null, last_error = left(p_error, 2000)
   where id = p_job;
$$;

-- ---------------------------------------------------------------- privileges
revoke all on function
  public.import_alumni_batch(text, jsonb), public.claim_alumni_record(text),
  public.review_verification(uuid, boolean, text), public.grant_role(uuid, text, text, uuid),
  public.revoke_role(uuid, text), public.handle_data_request(uuid, public.request_status, text),
  public.erase_user(uuid), public.staff_open_file(uuid),
  public.enqueue_job(text, jsonb, timestamptz), public.claim_job(text[]),
  public.complete_job(uuid), public.fail_job(uuid, text)
from public, anon;

-- Callable by signed-in people (each function checks the role itself):
grant execute on function
  public.import_alumni_batch(text, jsonb), public.claim_alumni_record(text),
  public.review_verification(uuid, boolean, text), public.grant_role(uuid, text, text, uuid),
  public.revoke_role(uuid, text), public.handle_data_request(uuid, public.request_status, text),
  public.erase_user(uuid), public.staff_open_file(uuid)
to authenticated;

-- Server only (the AI service / workers use the service role):
revoke all on function
  public.enqueue_job(text, jsonb, timestamptz), public.claim_job(text[]),
  public.complete_job(uuid), public.fail_job(uuid, text)
from authenticated;
grant execute on function
  public.enqueue_job(text, jsonb, timestamptz), public.claim_job(text[]),
  public.complete_job(uuid), public.fail_job(uuid, text)
to service_role;
