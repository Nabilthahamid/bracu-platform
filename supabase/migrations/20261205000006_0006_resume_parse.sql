-- 0006: resume import. A person uploads a resume to their private folder, asks for it to be
-- read, and later reviews suggested profile fields. The reading is done by the AI service
-- through the job queue. Nothing here lets a client write a status or a result.

-- Progress of the reading, kept apart from the person's accept/reject decision.
alter table public.profile_suggestions
  add column parse_status text not null default 'queued'
    check (parse_status in ('queued', 'running', 'ready', 'failed')),
  add column error_code text;

-- ------------------------------------------------------------------ request
-- Checks login, consent and that the file is in the caller's own folder; then records the
-- file, a suggestion row and a queued job. Returns the suggestion id.
create function public.request_resume_parse(p_storage_key text, p_mime_type text, p_size_bytes bigint)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare
  v_uid uuid := (select auth.uid());
  v_file uuid;
  v_suggestion uuid;
  v_consent boolean;
begin
  if v_uid is null then
    raise exception 'login required' using errcode = '42501';
  end if;
  if p_storage_key is null or split_part(p_storage_key, '/', 1) <> v_uid::text then
    raise exception 'file must be in your own folder' using errcode = '42501';
  end if;
  if p_mime_type not in ('application/pdf',
       'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
       'image/png', 'image/jpeg') then
    raise exception 'unsupported file type' using errcode = '22023';
  end if;

  -- newest consent row wins, so a withdrawal takes effect at once
  select c.granted and c.revoked_at is null into v_consent
    from public.consents c
   where c.user_id = v_uid and c.purpose = 'ai_processing'
   order by c.granted_at desc, c.id desc limit 1;
  if v_consent is not true then
    raise exception 'ai_processing consent required' using errcode = '42501';
  end if;

  -- at most 5 requests a day per person
  if (select count(*) from public.profile_suggestions
       where user_id = v_uid and created_at > now() - interval '1 day') >= 5 then
    raise exception 'daily resume limit reached' using errcode = '53400';
  end if;

  insert into public.files (owner_id, bucket, storage_key, mime_type, size_bytes)
  values (v_uid, 'user-files', p_storage_key, p_mime_type, p_size_bytes)
  returning id into v_file;

  insert into public.profile_suggestions (user_id, source_file_id)
  values (v_uid, v_file) returning id into v_suggestion;

  perform public.enqueue_job('resume_parse', jsonb_build_object(
    'suggestion_id', v_suggestion, 'user_id', v_uid, 'bucket', 'user-files',
    'key', p_storage_key, 'mime', p_mime_type));
  return v_suggestion;
end;
$$;

-- ------------------------------------------------------------ worker results
-- Called only by the AI service (service_role). The result holds suggested fields, never the
-- raw resume text.
create function public.start_resume_parse(p_suggestion uuid)
returns void
language sql security definer set search_path = ''
as $$
  update public.profile_suggestions set parse_status = 'running'
   where id = p_suggestion and parse_status in ('queued', 'running');
$$;

create function public.complete_resume_parse(p_suggestion uuid, p_result jsonb)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  update public.profile_suggestions
     set suggested = p_result, parse_status = 'ready', error_code = null
   where id = p_suggestion and parse_status in ('queued', 'running');
  if not found then
    raise exception 'no such pending suggestion' using errcode = 'P0002';
  end if;
end;
$$;

create function public.fail_resume_parse(p_suggestion uuid, p_error_code text)
returns void
language sql security definer set search_path = ''
as $$
  update public.profile_suggestions
     set parse_status = 'failed', error_code = left(p_error_code, 60)
   where id = p_suggestion and parse_status in ('queued', 'running');
$$;

revoke all on function public.request_resume_parse(text, text, bigint) from public, anon;
grant execute on function public.request_resume_parse(text, text, bigint) to authenticated;
revoke all on function
  public.start_resume_parse(uuid), public.complete_resume_parse(uuid, jsonb),
  public.fail_resume_parse(uuid, text)
  from public, anon, authenticated;
grant execute on function
  public.start_resume_parse(uuid), public.complete_resume_parse(uuid, jsonb),
  public.fail_resume_parse(uuid, text)
  to service_role;

-- Clients only read their suggestions. Writes come from the functions above, so take away
-- the table privileges too (RLS already blocks them; this makes a refused write an error).
revoke insert, update, delete, truncate on public.profile_suggestions from authenticated, anon;
