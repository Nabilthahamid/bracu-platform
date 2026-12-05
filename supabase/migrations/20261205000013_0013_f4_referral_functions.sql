-- 0013 (F4): referrals and placements. referral_transition() is the only way a referral
-- status changes, and the only writer of referral_status_history (safety rule c).

-- ------------------------------------------------------------------ helpers
create function public.user_has_role(p_user uuid, p_role text)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (select 1 from public.user_roles ur join public.roles r on r.id = ur.role_id
                  where ur.user_id = p_user and r.code = p_role);
$$;

-- ------------------------------------------------------------------ candidates
-- Who can be asked: the alumnus who posted a post with has_referral, or an alumnus who works
-- there now and offers referrals in alumni_open_to.
create function public.referral_candidates(p_opportunity_id uuid)
returns table (user_id uuid, full_name varchar, headline varchar, reason text)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  if not exists (select 1 from public.opportunities_public v where v.id = p_opportunity_id) then
    perform public.forum_fail('not_found');
  end if;
  return query
  select distinct on (c.uid) c.uid, c.name, c.headline, c.reason
  from (
    select u.id as uid, u.full_name as name, p.headline as headline, 'poster'::text as reason, 1 as ord
      from public.opportunities o
      join public.users u on u.id = o.posted_by and u.status = 'active'
      left join public.profiles p on p.user_id = u.id
     where o.id = p_opportunity_id and o.has_referral
       and public.user_has_role(u.id, 'alumni')
    union all
    select u.id, u.full_name, p.headline, 'colleague'::text, 2
      from public.opportunities o
      join public.work_entries w on w.company_id = o.company_id and w.is_current
      join public.users u on u.id = w.user_id and u.status = 'active'
      join public.alumni_open_to a on a.user_id = u.id and a.referrals
      left join public.profiles p on p.user_id = u.id
     where o.id = p_opportunity_id and o.company_id is not null
       and public.user_has_role(u.id, 'alumni')
  ) c
  where c.uid <> me
  order by c.uid, c.ord;
end;
$$;

-- ------------------------------------------------------------------ request
create function public.request_referral(
  p_opportunity_id uuid, p_alumni_id uuid, p_resume_file_id uuid, p_message text default null)
returns uuid
language plpgsql security definer set search_path = ''
as $$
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
  -- ASSUMPTION (your decision): a resume still waiting for a scan ('pending') is accepted as
  -- well as 'clean'. Only 'infected' (or any other value) is refused.
  if p_resume_file_id is null or not exists (
       select 1 from public.files f
        where f.id = p_resume_file_id and f.owner_id = me and f.bucket = 'user-files'
          and f.scan_status in ('pending', 'clean')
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
$$;

-- ------------------------------------------------------------------ the only way to change a status
--   student  : requested | referred | interview -> withdrawn
--   alumnus  : requested -> referred | declined
--   either   : referred -> interview | outcome_rejected;  interview -> outcome_offer | outcome_rejected
--   nobody   : any move out of declined, withdrawn, outcome_offer, outcome_rejected
create function public.referral_transition(p_referral_id uuid, p_new_status public.referral_status, p_note text default null)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := public.forum_member();
  r public.referral_requests%rowtype;
  is_student boolean;
  is_alumnus boolean;
  allowed boolean := false;
  other uuid;
  opp_title text;
begin
  select * into r from public.referral_requests where id = p_referral_id for update;
  -- someone who is not in the request is told it does not exist
  if not found or (r.student_id <> me and r.alumni_id <> me) then perform public.forum_fail('not_found'); end if;
  is_student := r.student_id = me;
  is_alumnus := r.alumni_id = me;
  p_note := nullif(btrim(coalesce(p_note, '')), '');
  if p_note is not null and char_length(p_note) > 300 then perform public.forum_fail('invalid_note'); end if;

  allowed := case
    when p_new_status = 'withdrawn' then is_student and r.status in ('requested', 'referred', 'interview')
    when r.status = 'requested' and p_new_status in ('referred', 'declined') then is_alumnus
    when r.status = 'referred' and p_new_status in ('interview', 'outcome_rejected') then true
    when r.status = 'interview' and p_new_status in ('outcome_offer', 'outcome_rejected') then true
    else false end;
  if not allowed then perform public.forum_fail('invalid_transition'); end if;

  update public.referral_requests set status = p_new_status, updated_at = now() where id = p_referral_id;
  insert into public.referral_status_history (referral_id, from_status, to_status, changed_by, note)
  values (p_referral_id, r.status, p_new_status, me, p_note);

  other := case when is_student then r.alumni_id else r.student_id end;
  select o.title into opp_title from public.opportunities o where o.id = r.opportunity_id;
  perform public.notify_pref(other, 'referral_status', 'Referral update',
                             left(opp_title, 150) || ': ' || replace(p_new_status::text, '_', ' '),
                             case when is_student then '/referrals/inbox' else '/referrals/mine' end);
end;
$$;

-- ------------------------------------------------------------------ reading
create function public.my_referrals()
returns table (id uuid, opportunity_id uuid, opportunity_title varchar, organization varchar,
               alumni_name varchar, status text, message text, created_at timestamptz,
               updated_at timestamptz, events jsonb)
language plpgsql stable security definer set search_path = ''
as $$
begin
  perform public.forum_member();
  return query
  select r.id, r.opportunity_id, o.title, o.organization, a.full_name, r.status::text, r.message,
         r.created_at, r.updated_at,
         coalesce((select jsonb_agg(jsonb_build_object('from', h.from_status, 'to', h.to_status,
                                    'at', h.changed_at, 'note', h.note, 'by_me', h.changed_by = (select auth.uid()))
                                    order by h.changed_at, h.id)
                     from public.referral_status_history h where h.referral_id = r.id), '[]'::jsonb)
  from public.referral_requests r
  join public.opportunities o on o.id = r.opportunity_id
  join public.users a on a.id = r.alumni_id
  where r.student_id = (select auth.uid())
  order by r.updated_at desc;
end;
$$;

-- The alumnus sees the student's name and a short summary, and a resume reference only while
-- the request is open.
create function public.referral_inbox()
returns table (id uuid, opportunity_id uuid, opportunity_title varchar, student_name varchar,
               student_headline varchar, student_summary text, status text, message text,
               resume_file_id uuid, created_at timestamptz, updated_at timestamptz, events jsonb)
language plpgsql stable security definer set search_path = ''
as $$
begin
  perform public.forum_member();
  return query
  select r.id, r.opportunity_id, o.title, s.full_name, p.headline,
         nullif(concat_ws(' · ',
           (select concat_ws(', ', nullif(e.degree, ''), nullif(e.program, ''), nullif(e.institution, ''))
              from public.education_entries e where e.user_id = r.student_id
              order by e.end_year desc nulls first limit 1),
           (select string_agg(k.name, ', ') from (
              select sk.name from public.user_skills us join public.skills sk on sk.id = us.skill_id
               where us.user_id = r.student_id order by us.level desc nulls last, sk.name limit 5) k)), ''),
         r.status::text, r.message,
         case when r.status in ('requested', 'referred', 'interview') then r.resume_file_id end,
         r.created_at, r.updated_at,
         coalesce((select jsonb_agg(jsonb_build_object('from', h.from_status, 'to', h.to_status,
                                    'at', h.changed_at, 'note', h.note, 'by_me', h.changed_by = (select auth.uid()))
                                    order by h.changed_at, h.id)
                     from public.referral_status_history h where h.referral_id = r.id), '[]'::jsonb)
  from public.referral_requests r
  join public.opportunities o on o.id = r.opportunity_id
  join public.users s on s.id = r.student_id
  left join public.profiles p on p.user_id = r.student_id
  where r.alumni_id = (select auth.uid())
  order by (r.status in ('requested', 'referred', 'interview')) desc, r.updated_at desc;
end;
$$;

-- The alumnus asks where to download the resume. Works only while the request is open.
create function public.referral_resume_file(p_referral_id uuid)
returns table (out_bucket text, out_key text)
language plpgsql stable security definer set search_path = ''
as $$
begin
  perform public.forum_member();
  return query
  select f.bucket::text, f.storage_key::text
    from public.referral_requests r join public.files f on f.id = r.resume_file_id
   where r.id = p_referral_id and r.alumni_id = (select auth.uid())
     and r.status in ('requested', 'referred', 'interview');
  if not found then perform public.forum_fail('not_found'); end if;
end;
$$;

-- Storage rule: the alumnus of an open request may create a short-lived link to that one file.
create function public.referral_resume_readable(p_name text)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.referral_requests r join public.files f on f.id = r.resume_file_id
     where r.alumni_id = (select auth.uid()) and r.status in ('requested', 'referred', 'interview')
       and f.bucket = 'user-files' and f.storage_key = p_name);
$$;
create policy referral_resume_select on storage.objects for select to authenticated
  using (bucket_id = 'user-files' and public.referral_resume_readable(name));

-- ------------------------------------------------------------------ placements
create function public.create_placement_from_referral(p_referral_id uuid)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare
  r public.referral_requests%rowtype;
  o public.opportunities%rowtype;
  new_id uuid;
begin
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  select * into r from public.referral_requests where id = p_referral_id;
  if not found then perform public.forum_fail('not_found'); end if;
  if r.status <> 'outcome_offer' then perform public.forum_fail('invalid_status'); end if;
  if exists (select 1 from public.placements p where p.referral_id = p_referral_id) then
    perform public.forum_fail('invalid_duplicate');
  end if;
  select * into o from public.opportunities where id = r.opportunity_id;
  insert into public.placements (user_id, company_id, opportunity_id, referral_id, source, role_title, is_verified)
  values (r.student_id, o.company_id, o.id, r.id, 'referral', left(o.title, 150), false)
  returning id into new_id;
  perform public.log_audit('placement_created', 'placement', new_id, jsonb_build_object('referral_id', p_referral_id));
  return new_id;
end;
$$;

create function public.verify_placement(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  update public.placements set is_verified = true, verified_by = (select auth.uid()), verified_at = now()
   where id = p_id and not is_verified;
  if not found then perform public.forum_fail('not_found'); end if;
  perform public.log_audit('placement_verified', 'placement', p_id, null);
end;
$$;

-- Offers waiting for a placement, and placements waiting for verification.
create function public.placement_review_queue()
returns table (referral_id uuid, placement_id uuid, student_name varchar, opportunity_title varchar,
               organization varchar, alumni_name varchar, is_verified boolean, created_at timestamptz)
language plpgsql stable security definer set search_path = ''
as $$
begin
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  return query
  select r.id, p.id, s.full_name, o.title, o.organization, a.full_name, coalesce(p.is_verified, false), r.updated_at
    from public.referral_requests r
    join public.opportunities o on o.id = r.opportunity_id
    join public.users s on s.id = r.student_id
    join public.users a on a.id = r.alumni_id
    left join public.placements p on p.referral_id = r.id
   where r.status = 'outcome_offer' and (p.id is null or not p.is_verified)
  union all
  select null::uuid, p.id, s.full_name, p.role_title::varchar, null::varchar, null::varchar, p.is_verified, p.created_at
    from public.placements p join public.users s on s.id = p.user_id
   where p.referral_id is null and not p.is_verified
  order by 8;
end;
$$;

-- ------------------------------------------------------------------ who may call what
revoke all on function public.user_has_role(uuid, text) from public, anon, authenticated;
revoke all on function
  public.referral_candidates(uuid), public.request_referral(uuid, uuid, uuid, text),
  public.referral_transition(uuid, public.referral_status, text), public.my_referrals(),
  public.referral_inbox(), public.referral_resume_file(uuid), public.referral_resume_readable(text),
  public.create_placement_from_referral(uuid), public.verify_placement(uuid), public.placement_review_queue()
  from public, anon;
grant execute on function
  public.referral_candidates(uuid), public.request_referral(uuid, uuid, uuid, text),
  public.referral_transition(uuid, public.referral_status, text), public.my_referrals(),
  public.referral_inbox(), public.referral_resume_file(uuid), public.referral_resume_readable(text),
  public.create_placement_from_referral(uuid), public.verify_placement(uuid), public.placement_review_queue()
  to authenticated;
