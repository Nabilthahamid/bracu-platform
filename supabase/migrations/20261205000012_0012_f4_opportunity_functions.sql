-- 0012 (F4): posting, moderation, scam rules, search and fit. SECURITY DEFINER with a fixed
-- (empty) search_path. Errors are plain keys (not_allowed, not_found, invalid_<field>,
-- limit_reached) that the app maps to OpportunityError. forum_fail() raises them.

-- ------------------------------------------------------------------ scam keyword lists
-- Case-insensitive POSIX regular expressions, English and Bangla. Staff edit the table scam_patterns.
insert into public.scam_patterns (signal, pattern) values
  ('upfront_fee', '\m(registration|processing|joining|security|application|admission|training|visa|medical)\M\s+(fee|fees|charge|charges|deposit|payment|money)'),
  ('upfront_fee', '\m(pay|send|deposit|transfer)\M.{0,40}\m(fee|fees|deposit|money|taka|tk|bdt)\M.{0,40}\m(before|first|upfront|in advance|to confirm|to secure|to book)\M'),
  ('upfront_fee', '\m(fee|deposit)\M.{0,30}\m(before|upfront|in advance)\M'),
  ('upfront_fee', '(নিবন্ধন|রেজিস্ট্রেশন|প্রসেসিং|ভর্তি|জয়েনিং|নিরাপত্তা)\s*(ফি|চার্জ|জামানত|টাকা)'),
  ('upfront_fee', '(আগে|অগ্রিম).{0,20}(টাকা|ফি|জমা)'),
  ('chat_app_only', '\m(whatsapp|whats app|telegram|imo|messenger|viber)\M'),
  ('chat_app_only', '(হোয়াটসঅ্যাপ|হোয়াটসআপ|টেলিগ্রাম|ইমো|মেসেঞ্জার)'),
  ('sensitive_data', '\m(nid|national id|passport|otp|pin)\M.{0,40}\m(send|share|provide|submit|give|number|photo|copy)\M'),
  ('sensitive_data', '\m(send|share|provide|submit|give)\M.{0,40}\m(nid|national id|passport|otp|bank account|bkash|nagad|rocket|card number)\M'),
  ('sensitive_data', '\m(bank account|bkash|nagad|rocket|mobile banking|card number|cvv)\M.{0,40}\m(number|details|info|pin|send|share)\M'),
  ('sensitive_data', '\motp\M'),
  ('sensitive_data', '(এনআইডি|জাতীয় পরিচয়|পাসপোর্ট|ওটিপি|বিকাশ|নগদ|রকেট|ব্যাংক\s*(একাউন্ট|অ্যাকাউন্ট)).{0,30}(পাঠান|দিন|শেয়ার|নম্বর|নাম্বার|তথ্য)'),
  ('sensitive_data', '(পাঠান|দিন|শেয়ার).{0,30}(এনআইডি|পাসপোর্ট|ওটিপি|বিকাশ|নগদ)'),
  ('pressure', '\m(urgent|urgently|immediately|limited seats?|limited slots?|apply today|hurry|last chance|act now)\M'),
  ('pressure', '(জরুরি|জরুরী|অবিলম্বে|সীমিত আসন|আজই আবেদন|এখনই)'),
  ('too_good', '\m(earn|income|salary)\M.{0,30}\d[\d,]*\s*(tk|taka|bdt|usd|\$)?\s*(per|a|/|every)\s*(day|daily|week|weekly)'),
  ('too_good', '\m(guaranteed|sure)\M\s+(job|placement|selection|visa|income)'),
  ('too_good', '\m(daily|weekly)\M\s+(income|earning|earnings|payment)'),
  ('too_good', '(প্রতিদিন|দৈনিক|সাপ্তাহিক).{0,20}(আয়|ইনকাম|টাকা)'),
  ('too_good', '(নিশ্চিত|গ্যারান্টি).{0,15}(চাকরি|চাকুরি|ভিসা|নিয়োগ)');

-- ------------------------------------------------------------------ small helpers
-- A link must be https, at most 500 characters, with a real host name (no IP address, no user
-- info, no known URL shortener). javascript: and data: fail because they are not https.
create function public.opp_valid_url(p_url text)
returns boolean
language plpgsql immutable set search_path = ''
as $$
declare host text;
begin
  if p_url is null or char_length(p_url) > 500 or p_url ~ '\s' then return false; end if;
  if lower(p_url) !~ '^https://' then return false; end if;
  host := lower(substring(p_url from '^[hH][tT][tT][pP][sS]://([^/?#]+)'));
  if host is null or host like '%@%' or host like '[%' then return false; end if;
  host := regexp_replace(host, ':[0-9]*$', '');
  if host !~ '^[a-z0-9]([a-z0-9-]*[a-z0-9])?(\.[a-z0-9]([a-z0-9-]*[a-z0-9])?)+$' then return false; end if;
  if host ~ '^[0-9.]+$' then return false; end if;
  if host ~ '(^|\.)(bit\.ly|tinyurl\.com|t\.co|goo\.gl|cutt\.ly|is\.gd)$' then return false; end if;
  return true;
end;
$$;

create function public.opp_valid_email(p_email text)
returns boolean
language sql immutable set search_path = ''
as $$
  select p_email is not null and char_length(p_email) <= 200
     and p_email ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$';
$$;

-- In-app notification that respects notification_preferences (a disabled in_app row wins).
-- Never put a resume link or a phone number in p_body.
create function public.notify_pref(p_user uuid, p_type text, p_title text, p_body text, p_link text)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if exists (select 1 from public.notification_preferences
              where user_id = p_user and type = p_type and channel = 'in_app' and enabled = false) then
    return;
  end if;
  perform public.notify_user(p_user, p_type, left(p_title, 200), left(p_body, 500), p_link);
end;
$$;

create function public.notify_staff(p_type text, p_title text, p_body text, p_link text)
returns void
language plpgsql security definer set search_path = ''
as $$
declare s uuid;
begin
  for s in select distinct ur.user_id from public.user_roles ur
             join public.roles r on r.id = ur.role_id and r.code in ('ocsar_staff', 'admin')
  loop
    perform public.notify_pref(s, p_type, p_title, p_body, p_link);
  end loop;
end;
$$;

-- Checks every form field and returns the requirements object {skills, min_cgpa, degree}.
create function public.opp_check_fields(
  p_title text, p_organization text, p_description text, p_skills text[], p_min_cgpa numeric,
  p_degree text, p_location text, p_deadline timestamptz, p_apply_url text, p_apply_email text)
returns jsonb
language plpgsql stable set search_path = ''
as $$
declare sk text[];
begin
  if p_title is null or char_length(btrim(p_title)) not between 5 and 250 then perform public.forum_fail('invalid_title'); end if;
  if p_organization is null or char_length(btrim(p_organization)) not between 2 and 200 then
    perform public.forum_fail('invalid_organization');
  end if;
  if p_description is null or char_length(btrim(p_description)) not between 20 and 5000 then
    perform public.forum_fail('invalid_description');
  end if;
  select coalesce(array_agg(distinct btrim(s)), array[]::text[]) into sk
    from unnest(coalesce(p_skills, array[]::text[])) s where btrim(s) <> '';
  if cardinality(sk) > 15 or exists (select 1 from unnest(sk) s where char_length(s) > 60) then
    perform public.forum_fail('invalid_skills');
  end if;
  if p_min_cgpa is not null and (p_min_cgpa < 0 or p_min_cgpa > 4) then perform public.forum_fail('invalid_min_cgpa'); end if;
  if p_degree is not null and char_length(p_degree) > 100 then perform public.forum_fail('invalid_degree'); end if;
  if p_location is not null and char_length(p_location) > 150 then perform public.forum_fail('invalid_location'); end if;
  if p_deadline is not null and p_deadline <= now() then perform public.forum_fail('invalid_deadline'); end if;
  p_apply_url := nullif(btrim(coalesce(p_apply_url, '')), '');
  p_apply_email := nullif(btrim(coalesce(p_apply_email, '')), '');
  if p_apply_url is null and p_apply_email is null then perform public.forum_fail('invalid_contact'); end if;
  if p_apply_url is not null and not public.opp_valid_url(p_apply_url) then perform public.forum_fail('invalid_link'); end if;
  if p_apply_email is not null and not public.opp_valid_email(p_apply_email) then perform public.forum_fail('invalid_email'); end if;
  return jsonb_build_object('skills', to_jsonb(sk), 'min_cgpa', p_min_cgpa,
                            'degree', nullif(btrim(coalesce(p_degree, '')), ''));
end;
$$;

-- ------------------------------------------------------------------ settings
create function public.get_opportunity_posting()
returns text
language plpgsql stable security definer set search_path = ''
as $$
begin
  perform public.forum_member();
  return coalesce((select value #>> '{}' from public.app_settings where key = 'opportunity_posting'),
                  'verified_users');
end;
$$;

-- Staff (ocsar_staff or admin) change who may post. ASSUMPTION: the spec says "staff" for the
-- setting and "admin" for the screen; both roles are allowed.
create function public.staff_set_opportunity_posting(p_value text)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  if p_value not in ('verified_users', 'alumni_and_staff', 'staff_only') then perform public.forum_fail('invalid_value'); end if;
  insert into public.app_settings (key, value, updated_by, updated_at)
  values ('opportunity_posting', to_jsonb(p_value), (select auth.uid()), now())
  on conflict (key) do update set value = excluded.value, updated_by = excluded.updated_by, updated_at = now();
  perform public.log_audit('opportunity_posting_changed', 'app_settings', null, jsonb_build_object('value', p_value));
end;
$$;

create function public.opp_can_post()
returns boolean
language plpgsql stable security definer set search_path = ''
as $$
declare mode text := coalesce((select value #>> '{}' from public.app_settings where key = 'opportunity_posting'), 'verified_users');
begin
  if (select auth.uid()) is null or not public.is_active_user() then return false; end if;
  return case mode
    when 'staff_only' then public.is_staff()
    when 'alumni_and_staff' then public.is_staff() or public.has_role('alumni')
    else true end;
end;
$$;

-- ------------------------------------------------------------------ scam score
-- Internal. Adds up the fixed signals (cap 1), stores them in scam_checks, writes the score on
-- the post and flags it at 0.6 or more. A hint for staff, never proof.
create function public.score_opportunity(p_id uuid)
returns numeric
language plpgsql security definer set search_path = ''
as $$
declare
  o public.opportunities%rowtype;
  txt text;
  host text;
  total numeric := 0;
  sigs jsonb := '{}'::jsonb;
  w record;
  hit boolean;
  chat_host constant text := '(^|\.)(wa\.me|whatsapp\.com|t\.me|telegram\.(me|org)|m\.me|imo\.im|viber\.com)$';
  result_mod public.moderation_status;
begin
  select * into o from public.opportunities where id = p_id;
  if not found then return null; end if;
  txt := lower(coalesce(o.title, '') || E'\n' || coalesce(o.organization, '') || E'\n' || coalesce(o.description, ''));
  host := lower(coalesce(substring(o.apply_url from '^[hH][tT][tT][pP][sS]?://([^/?#]+)'), ''));

  for w in select signal, weight from public.scam_signals order by signal loop
    hit := false;
    if w.signal = 'unverified_company' then
      hit := o.company_id is null
         and not exists (select 1 from public.companies c where lower(c.name) = lower(btrim(coalesce(o.organization, ''))));
    elsif w.signal = 'chat_app_only' then
      -- chat app named (in the text or the link) and no email and no ordinary website
      hit := (exists (select 1 from public.scam_patterns p where p.signal = 'chat_app_only' and p.is_active and txt ~* p.pattern)
              or host ~ chat_host)
         and o.apply_email is null
         and (o.apply_url is null or host ~ chat_host);
    else
      hit := exists (select 1 from public.scam_patterns p where p.signal = w.signal and p.is_active and txt ~* p.pattern);
    end if;
    if hit then
      total := total + w.weight;
      sigs := sigs || jsonb_build_object(w.signal, w.weight);
    end if;
  end loop;
  total := least(total, 1);

  result_mod := o.moderation;
  if total >= 0.6 and o.moderation in ('pending', 'approved') then result_mod := 'flagged'; end if;
  update public.opportunities set scam_score = total, moderation = result_mod where id = p_id;
  insert into public.scam_checks (target_kind, target_id, score, signals, decision)
  values ('opportunity', p_id, total, sigs, result_mod);
  return total;
end;
$$;

-- ------------------------------------------------------------------ posting
create function public.create_opportunity(
  p_type public.opportunity_type, p_title text, p_organization text, p_description text,
  p_skills text[], p_min_cgpa numeric, p_degree text, p_location text, p_is_remote boolean,
  p_deadline timestamptz, p_apply_url text, p_apply_email text, p_has_referral boolean)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := public.forum_member();
  req jsonb;
  cid uuid;
  new_id uuid;
begin
  if not public.opp_can_post() then perform public.forum_fail('not_allowed'); end if;
  req := public.opp_check_fields(p_title, p_organization, p_description, p_skills, p_min_cgpa,
                                 p_degree, p_location, p_deadline, p_apply_url, p_apply_email);
  -- only an alumnus (or staff) can promise referrals
  if coalesce(p_has_referral, false) and not (public.has_role('alumni') or public.is_staff()) then
    perform public.forum_fail('invalid_has_referral');
  end if;
  -- ASSUMPTION: at most 5 posts in any 24 hours per person, to slow spam.
  if (select count(*) from public.opportunities where posted_by = me and created_at > now() - interval '24 hours') >= 5 then
    perform public.forum_fail('limit_reached');
  end if;
  select c.id into cid from public.companies c where lower(c.name) = lower(btrim(p_organization)) limit 1;

  insert into public.opportunities (type, title, organization, company_id, posted_by, description, requirements,
                                    location, is_remote, has_referral, deadline_at, apply_url, apply_email, moderation)
  values (p_type, btrim(p_title), btrim(p_organization), cid, me, btrim(p_description), req,
          nullif(btrim(coalesce(p_location, '')), ''), p_is_remote, coalesce(p_has_referral, false), p_deadline,
          nullif(btrim(coalesce(p_apply_url, '')), ''), nullif(btrim(coalesce(p_apply_email, '')), ''), 'pending')
  returning id into new_id;

  perform public.score_opportunity(new_id);
  perform public.notify_staff('opportunity_pending', 'New opportunity to review', left(btrim(p_title), 150), '/staff/opportunities');
  return new_id;
end;
$$;

create function public.update_opportunity(
  p_id uuid, p_type public.opportunity_type, p_title text, p_organization text, p_description text,
  p_skills text[], p_min_cgpa numeric, p_degree text, p_location text, p_is_remote boolean,
  p_deadline timestamptz, p_apply_url text, p_apply_email text, p_has_referral boolean)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := public.forum_member();
  o public.opportunities%rowtype;
  req jsonb;
  cid uuid;
  sensitive boolean;
  new_mod public.moderation_status;
begin
  select * into o from public.opportunities where id = p_id and posted_by = me;
  if not found then perform public.forum_fail('not_found'); end if;
  if o.closed_at is not null or o.moderation = 'removed' then perform public.forum_fail('not_allowed'); end if;
  req := public.opp_check_fields(p_title, p_organization, p_description, p_skills, p_min_cgpa,
                                 p_degree, p_location, p_deadline, p_apply_url, p_apply_email);
  if coalesce(p_has_referral, false) and not (public.has_role('alumni') or public.is_staff()) then
    perform public.forum_fail('invalid_has_referral');
  end if;
  select c.id into cid from public.companies c where lower(c.name) = lower(btrim(p_organization)) limit 1;

  -- a change to what people read or click sends an approved or rejected post back to review
  sensitive := o.title is distinct from btrim(p_title)
    or o.organization is distinct from btrim(p_organization)
    or o.description is distinct from btrim(p_description)
    or o.apply_url is distinct from nullif(btrim(coalesce(p_apply_url, '')), '')
    or o.apply_email is distinct from nullif(btrim(coalesce(p_apply_email, '')), '');
  new_mod := o.moderation;
  if sensitive and o.moderation in ('approved', 'rejected') then new_mod := 'pending'; end if;

  update public.opportunities set
    type = p_type, title = btrim(p_title), organization = btrim(p_organization), company_id = cid,
    description = btrim(p_description), requirements = req,
    location = nullif(btrim(coalesce(p_location, '')), ''), is_remote = p_is_remote,
    has_referral = coalesce(p_has_referral, false), deadline_at = p_deadline,
    apply_url = nullif(btrim(coalesce(p_apply_url, '')), ''),
    apply_email = nullif(btrim(coalesce(p_apply_email, '')), ''),
    moderation = new_mod, reject_reason = case when new_mod = 'pending' then null else reject_reason end,
    updated_at = now()
  where id = p_id;

  if sensitive then
    perform public.score_opportunity(p_id);
    if new_mod = 'pending' then
      perform public.notify_staff('opportunity_pending', 'Opportunity edited, review again', left(btrim(p_title), 150), '/staff/opportunities');
    end if;
  end if;
end;
$$;

create function public.close_opportunity(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := public.forum_member();
  owner uuid;
begin
  select posted_by into owner from public.opportunities where id = p_id and closed_at is null;
  if owner is null then perform public.forum_fail('not_found'); end if;
  if owner <> me and not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  update public.opportunities set closed_at = now(), updated_at = now() where id = p_id;
  if owner <> me then perform public.log_audit('opportunity_closed', 'opportunity', p_id, null); end if;
end;
$$;

-- ------------------------------------------------------------------ reading
create function public.my_opportunities()
returns table (id uuid, type public.opportunity_type, title varchar, organization varchar, description text,
               requirements jsonb, location varchar, is_remote boolean, has_referral boolean,
               deadline_at timestamptz, apply_url varchar, apply_email varchar, status text,
               reject_reason varchar, closed_at timestamptz, created_at timestamptz, updated_at timestamptz)
language plpgsql stable security definer set search_path = ''
as $$
begin
  perform public.forum_member();
  return query
  select o.id, o.type, o.title, o.organization, o.description, o.requirements, o.location, o.is_remote,
         o.has_referral, o.deadline_at, o.apply_url, o.apply_email, o.moderation::text, o.reject_reason,
         o.closed_at, o.created_at, o.updated_at
  from public.opportunities o
  where o.posted_by = (select auth.uid())
  order by o.created_at desc;
end;
$$;

create function public.search_opportunities(
  p_query text default null, p_type public.opportunity_type default null, p_remote boolean default null,
  p_location text default null, p_has_referral boolean default null, p_deadline_soon boolean default false,
  p_sort text default 'newest', p_limit int default 20, p_offset int default 0)
returns setof public.opportunities_public
language plpgsql stable security definer set search_path = ''
as $$
declare tsq tsquery;
begin
  perform public.forum_member();
  if p_sort not in ('newest', 'deadline') then perform public.forum_fail('invalid_sort'); end if;
  p_limit := least(greatest(coalesce(p_limit, 20), 1), 20);
  p_offset := greatest(coalesce(p_offset, 0), 0);
  if nullif(btrim(coalesce(p_query, '')), '') is not null then
    select to_tsquery('simple', string_agg(quote_literal(w) || ':*', ' & '))
      into tsq
      from regexp_split_to_table(
             regexp_replace(left(p_query, 200), '[''\\&|!():*<>"]', ' ', 'g'), '\s+') w
     where w <> '';
  end if;
  return query
  select v.*
  from public.opportunities_public v
  where (tsq is null or v.search @@ tsq)
    and (p_type is null or v.type = p_type)
    and (p_remote is null or v.is_remote is not distinct from p_remote)
    and (nullif(btrim(coalesce(p_location, '')), '') is null
         or v.location ilike '%' || replace(replace(btrim(p_location), '%', ''), '_', '') || '%')
    and (p_has_referral is null or v.has_referral is not distinct from p_has_referral)
    and (not coalesce(p_deadline_soon, false) or (v.deadline_at is not null and v.deadline_at < now() + interval '7 days'))
  order by
    case when tsq is not null then ts_rank(v.search, tsq) end desc nulls last,
    case when p_sort = 'deadline' then v.deadline_at end asc nulls last,
    v.created_at desc, v.id
  limit p_limit offset p_offset;
end;
$$;

-- ------------------------------------------------------------------ fit score (rules only)
-- Uses only skills, CGPA and degree. Never gender, religion or any other personal trait.
create function public.my_opportunity_fit(p_opportunity_id uuid)
returns table (have_skills text[], missing_skills text[], eligibility_ok boolean, score int, reason text)
language plpgsql stable security definer set search_path = ''
as $$
declare
  me uuid := public.forum_member();
  req jsonb;
  need text[];
  have text[];
  miss text[];
  min_cgpa numeric;
  deg text;
  best numeric;
  has_edu boolean;
  cgpa_ok boolean := true;
  degree_ok boolean := true;
  elig boolean;
  pct int;
begin
  select o.requirements into req from public.opportunities o
   where o.id = p_opportunity_id and (o.posted_by = me or public.is_staff()
         or (o.moderation = 'approved' and o.closed_at is null));
  if not found then perform public.forum_fail('not_found'); end if;

  select coalesce(array_agg(distinct s), array[]::text[]) into need
    from jsonb_array_elements_text(coalesce(req -> 'skills', '[]'::jsonb)) s;
  select coalesce(array_agg(n order by n), array[]::text[]) into have
    from unnest(need) n
   where exists (select 1 from public.user_skills us join public.skills sk on sk.id = us.skill_id
                  where us.user_id = me and lower(sk.name) = lower(n));
  select coalesce(array_agg(n order by n), array[]::text[]) into miss
    from unnest(need) n where not (n = any (have));

  min_cgpa := nullif(req ->> 'min_cgpa', '')::numeric;
  deg := nullif(btrim(coalesce(req ->> 'degree', '')), '');
  select exists (select 1 from public.education_entries e where e.user_id = me) into has_edu;

  if min_cgpa is not null then
    select max(e.gpa * 4.0 / e.cgpa_scale) into best
      from public.education_entries e where e.user_id = me and e.result_kind = 'cgpa' and e.cgpa_scale > 0;
    cgpa_ok := case when best is null then null else best >= min_cgpa end;
  end if;
  if deg is not null then
    degree_ok := case when not has_edu then null else exists (
      select 1 from public.education_entries e where e.user_id = me
         and (lower(coalesce(e.degree, '')) like '%' || lower(deg) || '%'
              or lower(coalesce(e.program, '')) like '%' || lower(deg) || '%')) end;
  end if;
  elig := case when cgpa_ok is false or degree_ok is false then false
               when cgpa_ok is null or degree_ok is null then null
               else true end;

  pct := case when cardinality(need) = 0 then 100 else round(100.0 * cardinality(have) / cardinality(need))::int end;
  return query select have, miss, elig, pct,
    case when cardinality(need) = 0 then 'No specific skills are required.'
         else 'You have ' || cardinality(have) || ' of ' || cardinality(need) || ' required skills.'
              || case when cardinality(miss) > 0 then ' Missing: ' || array_to_string(miss, ', ') || '.' else '' end end;
end;
$$;

-- ------------------------------------------------------------------ reports
-- Replaces the F6 function so opportunities can be reported too. Three different people hide
-- an approved post until staff decide.
create or replace function public.report_content(
  p_target_kind public.entity_kind, p_target_id uuid, p_reason text, p_detail text default null)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := public.forum_member();
  owner uuid;
  n int;
begin
  if p_target_kind not in ('question', 'answer', 'comment', 'opportunity') then perform public.forum_fail('invalid_target'); end if;
  if p_reason not in ('scam', 'spam', 'harassment', 'wrong_info', 'other') then
    perform public.forum_fail('invalid_reason');
  end if;
  p_detail := nullif(btrim(coalesce(p_detail, '')), '');
  if p_detail is not null and char_length(p_detail) > 1000 then perform public.forum_fail('invalid_detail'); end if;

  -- the target must be something this person can see
  if p_target_kind = 'opportunity' then
    select o.posted_by into owner from public.opportunities o
     where o.id = p_target_id and o.moderation = 'approved' and o.closed_at is null;
  elsif p_target_kind = 'comment' then
    select c.author_id into owner from public.comments c
     where c.id = p_target_id and c.moderation = 'approved' and c.deleted_at is null
       and public.forum_visible_question(c.target_kind, c.target_id) is not null;
  elsif public.forum_visible_question(p_target_kind, p_target_id) is not null then
    if p_target_kind = 'question' then
      select author_id into owner from public.questions where id = p_target_id;
    else
      select author_id into owner from public.answers where id = p_target_id;
    end if;
  end if;
  if owner is null then perform public.forum_fail('not_found'); end if;
  if owner = me then perform public.forum_fail('not_allowed'); end if;
  if exists (select 1 from public.content_reports
              where reporter_id = me and target_kind = p_target_kind and target_id = p_target_id) then
    perform public.forum_fail('invalid_already_reported');
  end if;

  insert into public.content_reports (reporter_id, target_kind, target_id, reason, detail)
  values (me, p_target_kind, p_target_id, p_reason, p_detail);

  select count(distinct reporter_id) into n from public.content_reports
   where target_kind = p_target_kind and target_id = p_target_id and status = 'pending';
  if n >= 3 then
    if p_target_kind = 'question' then
      update public.questions set moderation = 'flagged' where id = p_target_id and moderation = 'approved';
    elsif p_target_kind = 'answer' then
      update public.answers set moderation = 'flagged' where id = p_target_id and moderation = 'approved';
    elsif p_target_kind = 'opportunity' then
      update public.opportunities set moderation = 'flagged' where id = p_target_id and moderation = 'approved';
    else
      update public.comments set moderation = 'flagged' where id = p_target_id and moderation = 'approved';
    end if;
  end if;
end;
$$;

-- ------------------------------------------------------------------ staff
create function public.staff_opportunity_queue()
returns table (id uuid, type public.opportunity_type, title varchar, organization varchar, description text,
               location varchar, apply_url varchar, apply_email varchar, deadline_at timestamptz,
               status text, scam_score numeric, signals jsonb, poster_name varchar, report_count bigint,
               created_at timestamptz)
language plpgsql stable security definer set search_path = ''
as $$
begin
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  return query
  select o.id, o.type, o.title, o.organization, o.description, o.location, o.apply_url, o.apply_email,
         o.deadline_at, o.moderation::text, o.scam_score,
         (select sc.signals from public.scam_checks sc
           where sc.target_kind = 'opportunity' and sc.target_id = o.id order by sc.checked_at desc limit 1),
         u.full_name,
         (select count(*) from public.content_reports cr
           where cr.target_kind = 'opportunity' and cr.target_id = o.id and cr.status = 'pending'),
         o.created_at
  from public.opportunities o
  join public.users u on u.id = o.posted_by
  where o.moderation in ('pending', 'flagged') and o.closed_at is null
  order by (o.moderation = 'flagged') desc, o.scam_score desc nulls last, o.created_at;
end;
$$;

create function public.staff_review_opportunity(p_id uuid, p_action text, p_reason text default null)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := (select auth.uid());
  o public.opportunities%rowtype;
  new_mod public.moderation_status;
begin
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  if p_action not in ('approve', 'reject', 'hold') then perform public.forum_fail('invalid_action'); end if;
  p_reason := nullif(btrim(coalesce(p_reason, '')), '');
  if p_action = 'reject' and p_reason is null then perform public.forum_fail('invalid_reason'); end if;
  if p_reason is not null and char_length(p_reason) > 300 then perform public.forum_fail('invalid_reason'); end if;
  select * into o from public.opportunities where id = p_id for update;
  if not found or o.closed_at is not null then perform public.forum_fail('not_found'); end if;

  -- hold keeps the post hidden and in the queue, and records who looked
  new_mod := case p_action when 'approve' then 'approved' when 'reject' then 'rejected' else 'pending' end::public.moderation_status;
  update public.opportunities
     set moderation = new_mod, reviewed_by = me, reviewed_at = now(), updated_at = now(),
         reject_reason = case when p_action = 'reject' then p_reason else null end
   where id = p_id;
  -- staff have decided on any reports against it
  update public.content_reports set status = case when p_action = 'approve' then 'rejected' else 'removed' end::public.moderation_status,
         handled_by = me, handled_at = now()
   where target_kind = 'opportunity' and target_id = p_id and status = 'pending' and p_action <> 'hold';
  perform public.log_audit('opportunity_' || p_action, 'opportunity', p_id,
                           jsonb_build_object('reason', p_reason, 'scam_score', o.scam_score));
  if p_action = 'approve' then
    perform public.notify_pref(o.posted_by, 'opportunity_approved', 'Your post was approved', left(o.title, 200), '/opportunities/' || p_id);
  elsif p_action = 'reject' then
    perform public.notify_pref(o.posted_by, 'opportunity_rejected', 'Your post was not approved',
                               left(o.title, 120) || ': ' || p_reason, '/opportunities/mine');
  end if;
end;
$$;

-- ------------------------------------------------------------------ who may call what
revoke all on function
  public.opp_valid_url(text), public.opp_valid_email(text), public.notify_pref(uuid, text, text, text, text),
  public.notify_staff(text, text, text, text),
  public.opp_check_fields(text, text, text, text[], numeric, text, text, timestamptz, text, text),
  public.score_opportunity(uuid)
  from public, anon, authenticated;
revoke all on function
  public.opp_can_post(),
  public.get_opportunity_posting(), public.staff_set_opportunity_posting(text),
  public.create_opportunity(public.opportunity_type, text, text, text, text[], numeric, text, text, boolean, timestamptz, text, text, boolean),
  public.update_opportunity(uuid, public.opportunity_type, text, text, text, text[], numeric, text, text, boolean, timestamptz, text, text, boolean),
  public.close_opportunity(uuid), public.my_opportunities(),
  public.search_opportunities(text, public.opportunity_type, boolean, text, boolean, boolean, text, int, int),
  public.my_opportunity_fit(uuid), public.staff_opportunity_queue(),
  public.staff_review_opportunity(uuid, text, text)
  from public, anon;
-- opp_can_post() is read-only; the app uses it to show or hide the Post button.
grant execute on function
  public.opp_can_post(),
  public.get_opportunity_posting(), public.staff_set_opportunity_posting(text),
  public.create_opportunity(public.opportunity_type, text, text, text, text[], numeric, text, text, boolean, timestamptz, text, text, boolean),
  public.update_opportunity(uuid, public.opportunity_type, text, text, text, text[], numeric, text, text, boolean, timestamptz, text, text, boolean),
  public.close_opportunity(uuid), public.my_opportunities(),
  public.search_opportunities(text, public.opportunity_type, boolean, text, boolean, boolean, text, int, int),
  public.my_opportunity_fit(uuid), public.staff_opportunity_queue(),
  public.staff_review_opportunity(uuid, text, text)
  to authenticated;
