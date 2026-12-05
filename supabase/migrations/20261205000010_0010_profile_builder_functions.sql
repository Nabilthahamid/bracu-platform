-- 0010: Profile builder functions. SECURITY DEFINER with a fixed search_path.
--   get_my_profile_bundle()          the signed-in person: every section in ONE call
--   get_member_profile(user)         another member, with hidden fields removed
--   get_profile_completeness(user)   score 0..100 and the missing sections (owner or staff)
--   register_profile_file(...)       registers an uploaded CV, photo or certificate
--   verify_education(entry, bool)    staff only; audit-logged

-- ------------------------------------------------------------------ completeness
-- Weights: personal 15, contact 10, objective 5, education 20, employment 15, skills 15,
-- CV 10, other 10 (trainings 3, languages 4, projects 3). A section counts when complete.
create function public.profile_completeness_of(p_user uuid)
returns jsonb
language plpgsql stable security definer set search_path = ''
as $$
declare
  p public.profiles%rowtype;
  nm text;
  score int := 0;
  missing text[] := array[]::text[];
begin
  select * into p from public.profiles where user_id = p_user;
  select full_name into nm from public.users where id = p_user;

  if nm is not null and p.date_of_birth is not null and nullif(btrim(coalesce(p.nationality, '')), '') is not null
     and nullif(btrim(coalesce(p.bio, '')), '') is not null and p.avatar_file_id is not null then
    score := score + 15; else missing := array_append(missing, 'personal'); end if;

  if (p.phone is not null or p.contact_email is not null)
     and nullif(btrim(coalesce(p.current_city, '')), '') is not null
     and nullif(btrim(coalesce(p.current_country, '')), '') is not null then
    score := score + 10; else missing := array_append(missing, 'contact'); end if;

  if nullif(btrim(coalesce(p.objective, '')), '') is not null then
    score := score + 5; else missing := array_append(missing, 'objective'); end if;

  if exists (select 1 from public.education_entries where user_id = p_user) then
    score := score + 20; else missing := array_append(missing, 'education'); end if;

  if exists (select 1 from public.work_entries where user_id = p_user) then
    score := score + 15; else missing := array_append(missing, 'employment'); end if;

  if (select count(*) from public.user_skills where user_id = p_user) >= 3 then
    score := score + 15; else missing := array_append(missing, 'skills'); end if;

  if p.cv_file_id is not null then
    score := score + 10; else missing := array_append(missing, 'cv'); end if;

  if exists (select 1 from public.profile_trainings where user_id = p_user) then
    score := score + 3; else missing := array_append(missing, 'trainings'); end if;
  if exists (select 1 from public.profile_languages where user_id = p_user) then
    score := score + 4; else missing := array_append(missing, 'languages'); end if;
  if exists (select 1 from public.profile_projects where user_id = p_user) then
    score := score + 3; else missing := array_append(missing, 'projects'); end if;

  return jsonb_build_object('score', score, 'missing', to_jsonb(missing));
end;
$$;

create function public.get_profile_completeness(p_user uuid)
returns jsonb
language plpgsql stable security definer set search_path = ''
as $$
begin
  if (select auth.uid()) is null or not (p_user = (select auth.uid()) or public.is_staff()) then
    raise exception 'not_allowed' using errcode = '42501';
  end if;
  return public.profile_completeness_of(p_user);
end;
$$;

-- ------------------------------------------------------------------ the owner's bundle
create function public.get_my_profile_bundle()
returns jsonb
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := (select auth.uid());
begin
  if me is null then raise exception 'not_allowed' using errcode = '42501'; end if;
  return jsonb_build_object(
    'profile', (select to_jsonb(p) - 'embedding' - 'embedding_updated_at' from public.profiles p where p.user_id = me),
    'full_name', (select full_name from public.users where id = me),
    'visibility', coalesce((select jsonb_object_agg(field, level) from public.profile_field_visibility where user_id = me), '{}'::jsonb),
    'education', coalesce((select jsonb_agg(to_jsonb(e) order by e.end_year desc nulls first, e.start_year desc nulls last)
                           from public.education_entries e where e.user_id = me), '[]'::jsonb),
    'employment', coalesce((select jsonb_agg(to_jsonb(w) order by w.start_date desc nulls last)
                            from public.work_entries w where w.user_id = me), '[]'::jsonb),
    'trainings', coalesce((select jsonb_agg(to_jsonb(t) order by t.year desc nulls last)
                           from public.profile_trainings t where t.user_id = me), '[]'::jsonb),
    'skills', coalesce((select jsonb_agg(jsonb_build_object('skill_id', s.id, 'name', s.name, 'level', us.level) order by s.name)
                        from public.user_skills us join public.skills s on s.id = us.skill_id where us.user_id = me), '[]'::jsonb),
    'languages', coalesce((select jsonb_agg(to_jsonb(l) order by l.name) from public.profile_languages l where l.user_id = me), '[]'::jsonb),
    'projects', coalesce((select jsonb_agg(to_jsonb(j) order by j.year desc nulls last) from public.profile_projects j where j.user_id = me), '[]'::jsonb),
    'references', coalesce((select jsonb_agg(to_jsonb(r) order by r.name) from public.profile_references r where r.user_id = me), '[]'::jsonb),
    'completeness', public.profile_completeness_of(me)
  );
end;
$$;

-- ------------------------------------------------------------------ another member
-- Uses profiles_public for the masked fields. References and the CV are never included.
create function public.get_member_profile(p_user uuid)
returns jsonb
language plpgsql stable security definer set search_path = ''
as $$
declare prof jsonb;
begin
  if (select auth.uid()) is null or not public.is_active_user() then
    raise exception 'not_allowed' using errcode = '42501';
  end if;
  select to_jsonb(v) into prof from public.profiles_public v where v.user_id = p_user;
  if prof is null then raise exception 'not_found' using errcode = 'P0002'; end if;
  return jsonb_build_object(
    'profile', prof,
    'education', coalesce((select jsonb_agg(jsonb_build_object(
        'id', e.id, 'institution', e.institution, 'degree', e.degree, 'program', e.program, 'field', e.field,
        'start_year', e.start_year, 'end_year', e.end_year, 'is_ongoing', e.is_ongoing,
        'result_kind', e.result_kind, 'gpa', e.gpa, 'cgpa_scale', e.cgpa_scale, 'result_class', e.result_class,
        'verified', e.verified_at is not null) order by e.end_year desc nulls first)
        from public.education_entries e where e.user_id = p_user), '[]'::jsonb),
    'employment', coalesce((select jsonb_agg(to_jsonb(w) - 'user_id' order by w.start_date desc nulls last)
        from public.work_entries w where w.user_id = p_user), '[]'::jsonb),
    'trainings', coalesce((select jsonb_agg(jsonb_build_object('id', t.id, 'title', t.title, 'provider', t.provider, 'year', t.year)
        order by t.year desc nulls last) from public.profile_trainings t where t.user_id = p_user), '[]'::jsonb),
    'skills', coalesce((select jsonb_agg(jsonb_build_object('skill_id', s.id, 'name', s.name, 'level', us.level) order by s.name)
        from public.user_skills us join public.skills s on s.id = us.skill_id where us.user_id = p_user), '[]'::jsonb),
    'languages', coalesce((select jsonb_agg(to_jsonb(l) - 'user_id' order by l.name)
        from public.profile_languages l where l.user_id = p_user), '[]'::jsonb),
    'projects', coalesce((select jsonb_agg(to_jsonb(j) - 'user_id' order by j.year desc nulls last)
        from public.profile_projects j where j.user_id = p_user), '[]'::jsonb)
  );
end;
$$;

-- ------------------------------------------------------------------ files: CV, photo, certificate
-- The app uploads to <uid>/<kind>/<name> in the private bucket, then calls this. CV: PDF up to
-- 5 MB. Photo: png or jpg up to 2 MB. Certificate: pdf, png or jpg up to 5 MB.
create function public.register_profile_file(p_kind text, p_storage_key text, p_mime text, p_size bigint)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := (select auth.uid());
  fid uuid;
begin
  if me is null then raise exception 'not_allowed' using errcode = '42501'; end if;
  if p_kind not in ('cv', 'avatar', 'certificate') then raise exception 'invalid_kind' using errcode = '22023'; end if;
  if p_storage_key is null or split_part(p_storage_key, '/', 1) <> me::text then
    raise exception 'file must be in your own folder' using errcode = '42501';
  end if;
  if p_kind = 'cv' and (p_mime <> 'application/pdf' or p_size > 5 * 1024 * 1024) then
    raise exception 'invalid_cv' using errcode = '22023';
  end if;
  if p_kind = 'avatar' and (p_mime not in ('image/png', 'image/jpeg') or p_size > 2 * 1024 * 1024) then
    raise exception 'invalid_photo' using errcode = '22023';
  end if;
  if p_kind = 'certificate' and (p_mime not in ('application/pdf', 'image/png', 'image/jpeg') or p_size > 5 * 1024 * 1024) then
    raise exception 'invalid_certificate' using errcode = '22023';
  end if;

  insert into public.files (owner_id, bucket, storage_key, mime_type, size_bytes)
  values (me, 'user-files', p_storage_key, p_mime, p_size) returning id into fid;

  if p_kind in ('cv', 'avatar') then
    insert into public.profiles (user_id) values (me) on conflict (user_id) do nothing;
    if p_kind = 'cv' then
      update public.profiles set cv_file_id = fid, updated_at = now() where user_id = me;
    else
      update public.profiles set avatar_file_id = fid, updated_at = now() where user_id = me;
    end if;
  end if;
  return fid;
end;
$$;

-- ------------------------------------------------------------------ staff verifies education
-- Staff check a BRAC University entry against the student ID on the account, then mark it.
create function public.verify_education(p_entry uuid, p_verified boolean default true)
returns void
language plpgsql security definer set search_path = ''
as $$
declare owner uuid;
begin
  if not public.is_staff() then raise exception 'not_allowed' using errcode = '42501'; end if;
  select user_id into owner from public.education_entries where id = p_entry;
  if owner is null then raise exception 'not_found' using errcode = 'P0002'; end if;
  if p_verified then
    update public.education_entries set verified_at = now(), verified_by = (select auth.uid()) where id = p_entry;
  else
    update public.education_entries set verified_at = null, verified_by = null where id = p_entry;
  end if;
  perform public.log_audit(case when p_verified then 'education.verify' else 'education.unverify' end,
    'education_entry', p_entry, jsonb_build_object('user_id', owner));
end;
$$;

-- ------------------------------------------------------------------ who may call what
revoke all on function public.profile_completeness_of(uuid) from public, anon, authenticated;
revoke all on function public.get_profile_completeness(uuid), public.get_my_profile_bundle(),
  public.get_member_profile(uuid), public.register_profile_file(text, text, text, bigint),
  public.verify_education(uuid, boolean) from public, anon;
grant execute on function public.get_profile_completeness(uuid), public.get_my_profile_bundle(),
  public.get_member_profile(uuid), public.register_profile_file(text, text, text, bigint),
  public.verify_education(uuid, boolean) to authenticated;
