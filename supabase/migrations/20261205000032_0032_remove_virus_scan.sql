-- 0032: remove virus scanning (owner's decision, 2026-12-11).
-- No scanner was ever built, so class files stayed 'pending' and could not be used.
-- Uploads are NOT checked for viruses. Who may open a file is unchanged.

drop policy files_insert_own on public.files;
create policy files_insert_own on public.files for insert to authenticated
  with check (owner_id = (select auth.uid()));

CREATE OR REPLACE FUNCTION public.biz_check_logo(p_file uuid, p_owner uuid)
 RETURNS void
 LANGUAGE plpgsql
 STABLE
 SET search_path TO ''
AS $function$
begin
  if p_file is null then return; end if;
  if not exists (select 1 from public.files f
                  where f.id = p_file and f.owner_id = p_owner and f.bucket = 'business-logos'
                    and f.mime_type in ('image/png', 'image/jpeg') and f.size_bytes <= 2097152) then
    perform public.forum_fail('invalid_logo');
  end if;
end;
$function$;

CREATE OR REPLACE FUNCTION public.class_check_material(p_kind text, p_file uuid, p_url text, p_body text, p_me uuid)
 RETURNS text
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
begin
  if p_kind = 'link' then
    p_url := btrim(coalesce(p_url, ''));
    if not public.opp_valid_url(p_url) then perform public.forum_fail('invalid_link'); end if;
    return p_url;
  elsif p_kind = 'file' then
    -- the file must be the caller's own, in the class bucket
    if p_file is null or not exists (select 1 from public.files f
         where f.id = p_file and f.owner_id = p_me and f.bucket = 'class-files') then
      perform public.forum_fail('invalid_file');
    end if;
  elsif p_kind = 'text' then
    if p_body is null or char_length(btrim(p_body)) not between 1 and 10000 then perform public.forum_fail('invalid_body'); end if;
  else
    perform public.forum_fail('invalid_kind');
  end if;
  return null;
end;
$function$;

CREATE OR REPLACE FUNCTION public.class_file_visible(p_key text)
 RETURNS boolean
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
  select exists (
    select 1 from public.class_materials m
    join public.files f on f.id = m.file_id
    where f.bucket = 'class-files' and f.storage_key = p_key
      and m.deleted_at is null
      and (public.is_class_writer(m.class_id) or (m.is_published and public.is_class_member(m.class_id))));
$function$;

CREATE OR REPLACE FUNCTION public.class_material_file_key(p_material uuid)
 RETURNS text
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare k text;
begin
  perform public.forum_member();
  select f.storage_key into k
    from public.class_materials m join public.files f on f.id = m.file_id
   where m.id = p_material and m.deleted_at is null and f.bucket = 'class-files'
     and (public.is_class_writer(m.class_id) or (m.is_published and public.is_class_member(m.class_id)));
  if k is null then perform public.forum_fail('not_found'); end if;
  return k;
end;
$function$;

CREATE OR REPLACE FUNCTION public.publish_material(p_id uuid, p_publish boolean DEFAULT true)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare m public.class_materials%rowtype; c public.classes%rowtype;
begin
  perform public.forum_member();
  select * into m from public.class_materials where id = p_id and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(m.class_id);
  update public.class_materials set is_published = coalesce(p_publish, true) where id = p_id;
  if coalesce(p_publish, true) and not m.is_published then
    perform public.class_notify_students(m.class_id, 'class_material', left(m.title, 200), null, '/classes/' || m.class_id);
  end if;
end;
$function$;

CREATE OR REPLACE FUNCTION public.register_business_logo(p_key text)
 RETURNS uuid
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  me uuid := public.forum_member();
  meta jsonb; mime text; size bigint; fid uuid;
begin
  if p_key is null or split_part(p_key, '/', 1) <> me::text then perform public.forum_fail('invalid_logo'); end if;
  select o.metadata into meta from storage.objects o where o.bucket_id = 'business-logos' and o.name = p_key;
  if not found then perform public.forum_fail('invalid_logo'); end if;
  mime := meta ->> 'mimetype';
  size := (meta ->> 'size')::bigint;
  if mime not in ('image/png', 'image/jpeg') or size is null or size > 2097152 then
    perform public.forum_fail('invalid_logo');
  end if;
  insert into public.files (owner_id, bucket, storage_key, mime_type, size_bytes)
  values (me, 'business-logos', p_key, mime, size) returning id into fid;
  return fid;
end;
$function$;

CREATE OR REPLACE FUNCTION public.register_class_file(p_key text)
 RETURNS uuid
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare me uuid := public.forum_member(); meta jsonb; mime text; size bigint; fid uuid;
begin
  if not public.has_role('teacher') and not exists (
       select 1 from public.class_members m where m.user_id = me and m.status = 'active' and m.role = 'ta') then
    perform public.forum_fail('not_allowed');
  end if;
  if p_key is null or split_part(p_key, '/', 1) <> me::text then perform public.forum_fail('invalid_file'); end if;
  select o.metadata into meta from storage.objects o where o.bucket_id = 'class-files' and o.name = p_key;
  if not found then perform public.forum_fail('invalid_file'); end if;
  mime := meta ->> 'mimetype'; size := (meta ->> 'size')::bigint;
  if size is null or size > 20971520 then perform public.forum_fail('invalid_file'); end if;
  insert into public.files (owner_id, bucket, storage_key, mime_type, size_bytes)
    values (me, 'class-files', p_key, mime, size) returning id into fid;
  return fid;
end;
$function$;

CREATE OR REPLACE FUNCTION public.register_submission_file(p_key text)
 RETURNS uuid
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare me uuid := public.forum_member(); meta jsonb; mime text; size bigint; fid uuid;
begin
  if not exists (select 1 from public.class_members m where m.user_id = me and m.status = 'active' and m.role = 'student') then
    perform public.forum_fail('not_allowed');
  end if;
  if p_key is null or split_part(p_key, '/', 1) <> me::text then perform public.forum_fail('invalid_file'); end if;
  select o.metadata into meta from storage.objects o where o.bucket_id = 'class-files' and o.name = p_key;
  if not found then perform public.forum_fail('invalid_file'); end if;
  mime := meta ->> 'mimetype'; size := (meta ->> 'size')::bigint;
  if mime not in ('application/pdf', 'image/png', 'image/jpeg', 'application/zip',
                  'application/vnd.openxmlformats-officedocument.wordprocessingml.document')
     or size is null or size > 20971520 then
    perform public.forum_fail('invalid_file');
  end if;
  insert into public.files (owner_id, bucket, storage_key, mime_type, size_bytes)
    values (me, 'class-files', p_key, mime, size) returning id into fid;
  return fid;
end;
$function$;

CREATE OR REPLACE FUNCTION public.request_referral(p_opportunity_id uuid, p_alumni_id uuid, p_resume_file_id uuid, p_message text DEFAULT NULL::text)
 RETURNS uuid
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  me uuid := public.forum_member();
  new_id uuid;
  opp_title text;
begin
  if not public.has_role('student') then perform public.forum_fail('not_allowed'); end if;
  if not exists (select 1 from public.opportunities_public v where v.id = p_opportunity_id) then
    perform public.forum_fail('not_found');
  end if;
  p_message := nullif(btrim(coalesce(p_message, '')), '');
  if p_message is not null and char_length(p_message) > 500 then perform public.forum_fail('invalid_message'); end if;
  if not exists (select 1 from public.referral_candidates(p_opportunity_id) c where c.user_id = p_alumni_id) then
    perform public.forum_fail('invalid_candidate');
  end if;
  if p_resume_file_id is null or not exists (
       select 1 from public.files f
        where f.id = p_resume_file_id and f.owner_id = me and f.bucket = 'user-files'
          and f.mime_type in ('application/pdf',
                              'application/vnd.openxmlformats-officedocument.wordprocessingml.document')) then
    perform public.forum_fail('invalid_resume');
  end if;
  if exists (select 1 from public.referral_requests r
              where r.opportunity_id = p_opportunity_id and r.student_id = me and r.alumni_id = p_alumni_id) then
    perform public.forum_fail('invalid_duplicate');
  end if;
  if (select count(*) from public.referral_requests r
       where r.student_id = me and r.status in ('requested', 'referred', 'interview')) >= 3 then
    perform public.forum_fail('limit_reached');
  end if;

  insert into public.referral_requests (opportunity_id, student_id, alumni_id, resume_file_id, message)
  values (p_opportunity_id, me, p_alumni_id, p_resume_file_id, p_message)
  returning id into new_id;
  insert into public.referral_status_history (referral_id, from_status, to_status, changed_by)
  values (new_id, null, 'requested', me);

  select o.title into opp_title from public.opportunities o where o.id = p_opportunity_id;
  perform public.notify_pref(p_alumni_id, 'referral_requested', 'New referral request', left(opp_title, 200), '/referrals/inbox');
  return new_id;
end;
$function$;

CREATE OR REPLACE FUNCTION public.submission_file_key(p_submission uuid, p_file uuid)
 RETURNS text
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare me uuid := public.forum_member(); k text; owner uuid;
begin
  select s.student_id into owner from public.submissions s where s.id = p_submission;
  if not found then perform public.forum_fail('not_found'); end if;
  select f.storage_key into k from public.submission_files sf join public.files f on f.id = sf.file_id
   where sf.submission_id = p_submission and sf.file_id = p_file
     and (owner = me or public.is_class_writer(public.submission_class_id(p_submission)));
  if k is null then perform public.forum_fail('not_found'); end if;
  return k;
end;
$function$;

CREATE OR REPLACE FUNCTION public.submission_file_visible(p_key text)
 RETURNS boolean
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
  select exists (
    select 1 from public.files f
    join public.submission_files sf on sf.file_id = f.id
    where f.bucket = 'class-files' and f.storage_key = p_key
      and public.is_class_writer(public.submission_class_id(sf.submission_id)));
$function$;

-- the returned columns change, so the function must be dropped first
drop function public.submission_files_of(uuid);

CREATE OR REPLACE FUNCTION public.submission_files_of(p_submission uuid)
 RETURNS TABLE(file_id uuid, file_name text, mime_type text, size_bytes bigint)
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare me uuid := public.forum_member(); owner uuid; writer boolean;
begin
  select s.student_id into owner from public.submissions s where s.id = p_submission;
  if not found then perform public.forum_fail('not_found'); end if;
  writer := public.is_class_writer(public.submission_class_id(p_submission));
  if owner <> me and not writer then perform public.forum_fail('not_allowed'); end if;
  return query
  select f.id, regexp_replace(f.storage_key, '^.*/', '')::text, f.mime_type::text, f.size_bytes
    from public.submission_files sf join public.files f on f.id = sf.file_id
   where sf.submission_id = p_submission;
end;
$function$;

revoke all on function public.submission_files_of(uuid) from public, anon, authenticated;
grant execute on function public.submission_files_of(uuid) to authenticated, service_role;

alter table public.files drop column scan_status;
