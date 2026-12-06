-- 0021 (F11): every write to the business showcase goes through one of these functions
-- (safety rule c). All are SECURITY DEFINER with a fixed (empty) search_path.
-- Errors are plain keys: not_allowed, not_found, limit_reached, invalid_<field>.
-- A person who is not an active member gets not_allowed. Staff = ocsar_staff or admin.

-- ------------------------------------------------------------------ helpers (not callable by clients)
-- LINK RULES, enforced here and not only in the app: https only; at most 500 characters; a host
-- with a dot; not an IP address; no user:pass@; no known shortener; no javascript: or data:
-- (they are not https). Spaces around the link are trimmed and the host is lowercased.
create function public.biz_check_link(p_url text)
returns text
language plpgsql stable set search_path = ''
as $$
declare u text := btrim(coalesce(p_url, '')); host text;
begin
  if not public.opp_valid_url(u) then perform public.forum_fail('invalid_link'); end if;
  host := substring(u from '^[hH][tT][tT][pP][sS]://([^/?#]+)');
  return 'https://' || lower(host) || substring(u from char_length(host) + 9);
end;
$$;

create function public.biz_check_fields(
  p_name text, p_short text, p_details text, p_city text, p_email text, p_phone text, p_show boolean)
returns void
language plpgsql stable set search_path = ''
as $$
begin
  if p_name is null or char_length(btrim(p_name)) not between 2 and 120 then perform public.forum_fail('invalid_name'); end if;
  if p_short is null or char_length(btrim(p_short)) not between 10 and 280 then perform public.forum_fail('invalid_short_description'); end if;
  if p_details is not null and char_length(p_details) > 2000 then perform public.forum_fail('invalid_details'); end if;
  if p_city is not null and char_length(btrim(p_city)) > 80 then perform public.forum_fail('invalid_city'); end if;
  if nullif(btrim(coalesce(p_email, '')), '') is not null and not public.opp_valid_email(btrim(p_email)) then
    perform public.forum_fail('invalid_email');
  end if;
  if nullif(btrim(coalesce(p_phone, '')), '') is not null and btrim(p_phone) !~ '^[0-9+() -]{6,40}$' then
    perform public.forum_fail('invalid_phone');
  end if;
  if coalesce(p_show, false) and nullif(btrim(coalesce(p_email, '')), '') is null
     and nullif(btrim(coalesce(p_phone, '')), '') is null then
    perform public.forum_fail('invalid_contact');
  end if;
end;
$$;

-- A logo must be the person's own PNG or JPG, at most 2 MB, in the business-logos bucket, and not
-- infected. ASSUMPTION (your decision): 'pending' or 'clean' is accepted, as for resumes in F4,
-- because nothing sets 'clean' yet.
create function public.biz_check_logo(p_file uuid, p_owner uuid)
returns void
language plpgsql stable set search_path = ''
as $$
begin
  if p_file is null then return; end if;
  if not exists (select 1 from public.files f
                  where f.id = p_file and f.owner_id = p_owner and f.bucket = 'business-logos'
                    and f.mime_type in ('image/png', 'image/jpeg') and f.size_bytes <= 2097152
                    and f.scan_status in ('pending', 'clean')) then
    perform public.forum_fail('invalid_logo');
  end if;
end;
$$;

create function public.biz_visible(p_id uuid)
returns public.business_listings
language sql stable security definer set search_path = ''
as $$
  select l.* from public.business_listings l
  join public.business_categories c on c.id = l.category_id
  where l.id = p_id and l.moderation = 'approved' and not l.is_hidden and l.deleted_at is null and c.is_active;
$$;

-- ------------------------------------------------------------------ logo registration
-- After the app uploads the picture to <my id>/..., this records it. The size and type come from
-- storage itself, not from the app.
create function public.register_business_logo(p_key text)
returns uuid
language plpgsql security definer set search_path = ''
as $$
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
  insert into public.files (owner_id, bucket, storage_key, mime_type, size_bytes, scan_status)
  values (me, 'business-logos', p_key, mime, size, 'pending') returning id into fid;
  return fid;
end;
$$;

-- ------------------------------------------------------------------ create, update, hide, delete
create function public.create_listing(
  p_category uuid, p_name text, p_short text, p_details text, p_link text, p_logo uuid,
  p_city text, p_email text, p_phone text, p_show_contact boolean)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := public.forum_member();
  link text;
  new_id uuid;
begin
  perform public.biz_check_fields(p_name, p_short, p_details, p_city, p_email, p_phone, p_show_contact);
  link := public.biz_check_link(p_link);
  if not exists (select 1 from public.business_categories where id = p_category and is_active) then
    perform public.forum_fail('invalid_category');
  end if;
  perform public.biz_check_logo(p_logo, me);
  -- at most 3 listings that are not deleted; at most 5 new ones in any 24 hours (deleted ones count)
  if (select count(*) from public.business_listings where owner_id = me and deleted_at is null) >= 3 then
    perform public.forum_fail('limit_reached');
  end if;
  if (select count(*) from public.business_listings where owner_id = me and created_at > now() - interval '24 hours') >= 5 then
    perform public.forum_fail('limit_reached');
  end if;
  insert into public.business_listings (owner_id, category_id, name, short_description, details, link_url,
      logo_file_id, city, contact_email, contact_phone, show_contact, moderation)
  values (me, p_category, btrim(p_name), btrim(p_short), nullif(btrim(coalesce(p_details, '')), ''), link, p_logo,
      nullif(btrim(coalesce(p_city, '')), ''), nullif(btrim(coalesce(p_email, '')), ''),
      nullif(btrim(coalesce(p_phone, '')), ''), coalesce(p_show_contact, false), 'pending')
  returning id into new_id;
  perform public.notify_staff('business_pending', 'New business listing to review', left(btrim(p_name), 150), '/staff/business');
  return new_id;
end;
$$;

create function public.update_listing(
  p_id uuid, p_category uuid, p_name text, p_short text, p_details text, p_link text, p_logo uuid,
  p_city text, p_email text, p_phone text, p_show_contact boolean)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := public.forum_member();
  l public.business_listings%rowtype;
  link text;
  sensitive boolean;
  new_mod public.moderation_status;
begin
  select * into l from public.business_listings where id = p_id and owner_id = me and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  perform public.biz_check_fields(p_name, p_short, p_details, p_city, p_email, p_phone, p_show_contact);
  link := public.biz_check_link(p_link);
  if not exists (select 1 from public.business_categories where id = p_category and is_active) then
    perform public.forum_fail('invalid_category');
  end if;
  perform public.biz_check_logo(p_logo, me);
  -- a change to what people read, see or tap sends the listing back to review
  sensitive := l.name is distinct from btrim(p_name)
    or l.short_description is distinct from btrim(p_short)
    or l.details is distinct from nullif(btrim(coalesce(p_details, '')), '')
    or l.link_url is distinct from link
    or l.logo_file_id is distinct from p_logo;
  new_mod := l.moderation;
  if sensitive and l.moderation in ('approved', 'rejected', 'flagged') then new_mod := 'pending'; end if;
  update public.business_listings set
    category_id = p_category, name = btrim(p_name), short_description = btrim(p_short),
    details = nullif(btrim(coalesce(p_details, '')), ''), link_url = link, logo_file_id = p_logo,
    city = nullif(btrim(coalesce(p_city, '')), ''), contact_email = nullif(btrim(coalesce(p_email, '')), ''),
    contact_phone = nullif(btrim(coalesce(p_phone, '')), ''), show_contact = coalesce(p_show_contact, false),
    moderation = new_mod,
    reject_reason = case when new_mod = 'pending' then null else l.reject_reason end,
    updated_at = now()
  where id = p_id;
  if new_mod = 'pending' and l.moderation <> 'pending' then
    perform public.notify_staff('business_pending', 'A business listing was changed', left(btrim(p_name), 150), '/staff/business');
  end if;
end;
$$;

create function public.set_listing_hidden(p_id uuid, p_hidden boolean)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); l public.business_listings%rowtype;
begin
  select * into l from public.business_listings
   where id = p_id and deleted_at is null and (owner_id = me or public.is_staff());
  if not found then perform public.forum_fail('not_found'); end if;
  update public.business_listings set is_hidden = coalesce(p_hidden, false), updated_at = now() where id = p_id;
  if l.owner_id <> me then
    perform public.log_audit(case when p_hidden then 'business_hidden' else 'business_unhidden' end, 'business_listing', p_id, null);
  end if;
end;
$$;

create function public.delete_listing(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); l public.business_listings%rowtype;
begin
  select * into l from public.business_listings
   where id = p_id and deleted_at is null and (owner_id = me or public.is_staff());
  if not found then perform public.forum_fail('not_found'); end if;
  update public.business_listings set deleted_at = now(), updated_at = now() where id = p_id;
  if l.owner_id <> me then
    perform public.log_audit('business_deleted', 'business_listing', p_id, null);
  end if;
end;
$$;

create function public.my_listings()
returns table (
  id uuid, category_id uuid, category_name text, name text, short_description text, details text,
  link_url text, logo_key text, city text, contact_email text, contact_phone text, show_contact boolean,
  moderation text, reject_reason text, is_hidden boolean, click_count int, created_at timestamptz,
  updated_at timestamptz)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  return query
  select l.id, l.category_id, c.name::text, l.name::text, l.short_description::text, l.details,
         l.link_url::text, f.storage_key::text, l.city::text, l.contact_email::text, l.contact_phone::text,
         l.show_contact, l.moderation::text, l.reject_reason::text, l.is_hidden, l.click_count,
         l.created_at, l.updated_at
  from public.business_listings l
  join public.business_categories c on c.id = l.category_id
  left join public.files f on f.id = l.logo_file_id
  where l.owner_id = me and l.deleted_at is null
  order by l.created_at desc;
end;
$$;

-- ------------------------------------------------------------------ staff
create function public.staff_review_listing(p_id uuid, p_action text, p_reason text default null)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); l public.business_listings%rowtype;
begin
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  if p_action not in ('approve', 'reject', 'hold') then perform public.forum_fail('invalid_action'); end if;
  select * into l from public.business_listings where id = p_id and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  p_reason := nullif(btrim(coalesce(p_reason, '')), '');
  if p_action = 'reject' and (p_reason is null or char_length(p_reason) not between 3 and 300) then
    perform public.forum_fail('invalid_reason');
  end if;
  if p_action = 'approve' then
    update public.business_listings set moderation = 'approved', reviewed_by = me, reviewed_at = now(),
           reject_reason = null, updated_at = now() where id = p_id;
  elsif p_action = 'reject' then
    update public.business_listings set moderation = 'rejected', reviewed_by = me, reviewed_at = now(),
           reject_reason = p_reason, updated_at = now() where id = p_id;
  end if;
  -- hold changes nothing; it only records that staff looked
  perform public.log_audit('business_' || p_action, 'business_listing', p_id, jsonb_build_object('reason', p_reason));
  if p_action <> 'hold' then
    -- the notification names the listing only; it never carries the link
    perform public.notify_pref(l.owner_id, 'business_reviewed',
      case when p_action = 'approve' then 'Your listing was approved' else 'Your listing was not approved' end,
      left(l.name, 120) || case when p_action = 'reject' then ': ' || p_reason else '' end, '/business/mine');
  end if;
end;
$$;

create function public.staff_business_queue()
returns table (
  id uuid, name text, short_description text, link_url text, link_host text, category_name text,
  owner_name text, moderation text, report_count int, reasons text[], created_at timestamptz)
language plpgsql stable security definer set search_path = ''
as $$
begin
  perform public.forum_member();
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  return query
  select l.id, l.name::text, l.short_description::text, l.link_url::text,
         lower(substring(l.link_url from '^https://([^/?#]+)')), c.name::text, u.full_name::text,
         l.moderation::text,
         (select count(*)::int from public.business_reports r where r.listing_id = l.id),
         coalesce((select array_agg(distinct r.reason::text) from public.business_reports r where r.listing_id = l.id), '{}'),
         l.created_at
  from public.business_listings l
  join public.business_categories c on c.id = l.category_id
  join public.users u on u.id = l.owner_id
  where l.deleted_at is null and l.moderation in ('pending', 'flagged')
  order by (l.moderation = 'flagged') desc, l.created_at, l.id;
end;
$$;

create function public.staff_manage_category(
  p_action text, p_id uuid default null, p_name text default null, p_sort int default null)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare
  cid uuid := p_id;
  slug text;
begin
  perform public.forum_member();
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  if p_action not in ('create', 'rename', 'reorder', 'disable', 'enable', 'delete') then
    perform public.forum_fail('invalid_action');
  end if;
  p_name := nullif(btrim(coalesce(p_name, '')), '');
  if p_action in ('create', 'rename') and (p_name is null or char_length(p_name) not between 2 and 80) then
    perform public.forum_fail('invalid_name');
  end if;
  if p_action <> 'create' and not exists (select 1 from public.business_categories where id = p_id) then
    perform public.forum_fail('not_found');
  end if;
  begin
    if p_action = 'create' then
      slug := trim(both '-' from regexp_replace(lower(p_name), '[^a-z0-9]+', '-', 'g'));
      if slug = '' then slug := 'c-' || substr(gen_random_uuid()::text, 1, 8); end if;
      insert into public.business_categories (name, slug, sort_order)
      values (p_name, slug, coalesce(p_sort, (select coalesce(max(sort_order), 0) + 1 from public.business_categories)))
      returning id into cid;
    elsif p_action = 'rename' then
      update public.business_categories set name = p_name where id = p_id;
    elsif p_action = 'reorder' then
      if p_sort is null or p_sort not between 0 and 1000 then perform public.forum_fail('invalid_sort'); end if;
      update public.business_categories set sort_order = p_sort where id = p_id;
    elsif p_action = 'disable' then
      update public.business_categories set is_active = false where id = p_id;
    elsif p_action = 'enable' then
      update public.business_categories set is_active = true where id = p_id;
    else
      -- a category that has (or ever had) listings can only be disabled
      if exists (select 1 from public.business_listings where category_id = p_id) then
        perform public.forum_fail('invalid_in_use');
      end if;
      delete from public.business_categories where id = p_id;
    end if;
  exception when unique_violation then
    perform public.forum_fail('invalid_name');
  end;
  perform public.log_audit('business_category_' || p_action, 'business_category', cid, null);
  return cid;
end;
$$;

-- ------------------------------------------------------------------ report, click, search
create function public.report_listing(p_id uuid, p_reason text, p_detail text default null)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := public.forum_member();
  l public.business_listings%rowtype;
  n int;
begin
  if p_reason not in ('scam', 'offensive', 'wrong_link', 'not_a_business', 'other') then
    perform public.forum_fail('invalid_reason');
  end if;
  p_detail := nullif(btrim(coalesce(p_detail, '')), '');
  if p_detail is not null and char_length(p_detail) > 300 then perform public.forum_fail('invalid_detail'); end if;
  l := public.biz_visible(p_id);
  if l.id is null then perform public.forum_fail('not_found'); end if;
  if l.owner_id = me then perform public.forum_fail('not_allowed'); end if;
  begin
    insert into public.business_reports (listing_id, reporter_id, reason, detail) values (p_id, me, p_reason, p_detail);
  exception when unique_violation then
    perform public.forum_fail('invalid_duplicate');
  end;
  -- reports made since staff last decided; 3 different members take it out of the public view
  select count(*) into n from public.business_reports r
   where r.listing_id = p_id and r.created_at > coalesce(l.reviewed_at, '-infinity'::timestamptz);
  if n >= 3 then
    update public.business_listings set moderation = 'flagged', updated_at = now()
     where id = p_id and moderation = 'approved';
    perform public.notify_staff('business_flagged', 'A business listing was reported', left(l.name, 150), '/staff/business');
  end if;
end;
$$;

-- One count per member, listing and day. The owner tapping their own card adds nothing.
create function public.record_click(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); l public.business_listings%rowtype; n int;
begin
  l := public.biz_visible(p_id);
  if l.id is null then perform public.forum_fail('not_found'); end if;
  if l.owner_id = me then return; end if;
  insert into public.business_clicks (listing_id, user_id, day)
  values (p_id, me, (now() at time zone 'Asia/Dhaka')::date)
  on conflict do nothing;
  get diagnostics n = row_count;
  if n = 1 then
    update public.business_listings set click_count = click_count + 1 where id = p_id;
  end if;
end;
$$;

create function public.search_listings(
  p_category uuid default null, p_text text default null, p_city text default null, p_page int default 0)
returns setof public.business_listings_public
language plpgsql stable security definer set search_path = ''
as $$
declare tsq tsquery;
begin
  perform public.forum_member();
  p_page := greatest(coalesce(p_page, 0), 0);
  if nullif(btrim(coalesce(p_text, '')), '') is not null then
    -- 'simple' configuration: words are matched as typed, so Bangla and English both work
    select to_tsquery('simple', string_agg(quote_literal(w) || ':*', ' & '))
      into tsq
      from regexp_split_to_table(
             regexp_replace(left(p_text, 200), '[''\\&|!():*<>"]', ' ', 'g'), '\s+') w
     where w <> '';
  end if;
  return query
  select v.*
  from public.business_listings_public v
  where (p_category is null or v.category_id = p_category)
    and (tsq is null or v.search @@ tsq)
    and (nullif(btrim(coalesce(p_city, '')), '') is null
         or v.city ilike '%' || replace(replace(btrim(p_city), '%', ''), '_', '') || '%')
  order by v.created_at desc, v.id
  limit 20 offset p_page * 20;
end;
$$;

-- ------------------------------------------------------------------ who may call what
revoke all on function
  public.biz_check_link(text),
  public.biz_check_fields(text, text, text, text, text, text, boolean),
  public.biz_check_logo(uuid, uuid), public.biz_visible(uuid)
  from public, anon, authenticated;
revoke all on function
  public.register_business_logo(text),
  public.create_listing(uuid, text, text, text, text, uuid, text, text, text, boolean),
  public.update_listing(uuid, uuid, text, text, text, text, uuid, text, text, text, boolean),
  public.set_listing_hidden(uuid, boolean), public.delete_listing(uuid), public.my_listings(),
  public.staff_review_listing(uuid, text, text), public.staff_business_queue(),
  public.staff_manage_category(text, uuid, text, int),
  public.report_listing(uuid, text, text), public.record_click(uuid),
  public.search_listings(uuid, text, text, int)
  from public, anon;
grant execute on function
  public.register_business_logo(text),
  public.create_listing(uuid, text, text, text, text, uuid, text, text, text, boolean),
  public.update_listing(uuid, uuid, text, text, text, text, uuid, text, text, text, boolean),
  public.set_listing_hidden(uuid, boolean), public.delete_listing(uuid), public.my_listings(),
  public.staff_review_listing(uuid, text, text), public.staff_business_queue(),
  public.staff_manage_category(text, uuid, text, int),
  public.report_listing(uuid, text, text), public.record_click(uuid),
  public.search_listings(uuid, text, text, int)
  to authenticated;
