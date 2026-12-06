-- 0020 (F11): business showcase tables. A directory of member businesses: a card, a category, a
-- link that leaves the app. No payments, orders, prices, cart, reviews or chat.
-- Rows change only through the functions in migration 0021 (safety rule c).
-- "Listed by a member, not verified by OCSAR" (to confirm with OCSAR before the pilot).

-- ------------------------------------------------------------------ categories
create table public.business_categories (
  id uuid primary key default gen_random_uuid(),
  name varchar(80) not null unique,
  slug varchar(80) not null unique,
  sort_order smallint not null default 0,
  is_active boolean not null default true
);

insert into public.business_categories (name, slug, sort_order) values
  ('Food and Catering', 'food-and-catering', 1),
  ('Fashion and Clothing', 'fashion-and-clothing', 2),
  ('Tech and Services', 'tech-and-services', 3),
  ('Education and Tutoring', 'education-and-tutoring', 4),
  ('Art and Design', 'art-and-design', 5),
  ('Handmade and Gifts', 'handmade-and-gifts', 6),
  ('Events and Photography', 'events-and-photography', 7),
  ('Other', 'other', 8);

-- ------------------------------------------------------------------ listings
create table public.business_listings (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references public.users (id),
  category_id uuid not null references public.business_categories (id),
  name varchar(120) not null,
  short_description varchar(280) not null,
  details text check (details is null or char_length(details) <= 2000),
  link_url varchar(500) not null,
  logo_file_id uuid references public.files (id),
  city varchar(80),
  contact_email varchar(200),
  contact_phone varchar(40),
  show_contact boolean not null default false,
  moderation public.moderation_status not null default 'pending',
  reviewed_by uuid references public.users (id),
  reviewed_at timestamptz,
  reject_reason varchar(300),
  is_hidden boolean not null default false,
  click_count integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  search tsvector generated always as (
    setweight(to_tsvector('simple', coalesce(name, '')), 'A') ||
    setweight(to_tsvector('simple', coalesce(short_description, '')), 'B') ||
    setweight(to_tsvector('simple', coalesce(city, '')), 'C') ||
    setweight(to_tsvector('simple', coalesce(details, '')), 'D')
  ) stored
);
create index business_listings_category_idx on public.business_listings (category_id, moderation);
create index business_listings_owner_idx on public.business_listings (owner_id);
create index business_listings_search_idx on public.business_listings using gin (search);

-- ------------------------------------------------------------------ reports and clicks
create table public.business_reports (
  listing_id uuid not null references public.business_listings (id),
  reporter_id uuid not null references public.users (id),
  reason varchar(30) not null check (reason in ('scam', 'offensive', 'wrong_link', 'not_a_business', 'other')),
  detail varchar(300),
  created_at timestamptz not null default now(),
  primary key (listing_id, reporter_id)
);

-- One row per member, listing and day: the second tap on the same day adds nothing.
create table public.business_clicks (
  listing_id uuid not null references public.business_listings (id),
  user_id uuid not null references public.users (id),
  day date not null,
  primary key (listing_id, user_id, day)
);

-- ================================================================== row level security
alter table public.business_categories enable row level security;
alter table public.business_listings enable row level security;
alter table public.business_reports enable row level security;
alter table public.business_clicks enable row level security;

revoke all on public.business_categories, public.business_listings, public.business_reports,
  public.business_clicks from anon, authenticated;

-- Categories: active members read the active ones; staff read all. Only the functions write.
grant select on public.business_categories to authenticated;
create policy business_categories_select on public.business_categories for select to authenticated
  using (public.is_active_user() and (is_active or public.is_staff()));

-- Listings: the owner reads their own rows, staff read all. Everyone else reads only
-- business_listings_public. No client write of any column.
grant select on public.business_listings to authenticated;
create policy business_listings_select on public.business_listings for select to authenticated
  using (owner_id = (select auth.uid()) or public.is_staff());

-- Reports and clicks: staff only (through the functions members cannot read who reported).
grant select on public.business_reports to authenticated;
create policy business_reports_select on public.business_reports for select to authenticated
  using (public.is_staff());
grant select on public.business_clicks to authenticated;
create policy business_clicks_select on public.business_clicks for select to authenticated
  using (public.is_staff());

-- ================================================================== the public view
-- Approved, visible, not deleted. Contact details only when the owner switched them on, and
-- only for an active member. The owner is shown by name and as student or alumnus: no email,
-- no student id. logo_key is only a storage path; the picture needs a signed link.
create view public.business_listings_public as
select l.id, l.category_id, c.name::text as category_name, l.name, l.short_description, l.details,
       l.link_url, f.storage_key as logo_key, l.city,
       case when l.show_contact and public.is_active_user() then l.contact_email end as contact_email,
       case when l.show_contact and public.is_active_user() then l.contact_phone end as contact_phone,
       u.full_name as owner_name,
       case when exists (select 1 from public.user_roles ur join public.roles r on r.id = ur.role_id
                         where ur.user_id = l.owner_id and r.code = 'alumni')
            then 'alumnus' else 'student' end as owner_role,
       l.created_at, l.updated_at, (l.owner_id = (select auth.uid())) as is_mine, l.search
from public.business_listings l
join public.business_categories c on c.id = l.category_id
join public.users u on u.id = l.owner_id
left join public.files f on f.id = l.logo_file_id
where public.is_active_user()
  and l.moderation = 'approved'
  and not l.is_hidden
  and l.deleted_at is null
  and c.is_active;
revoke all on public.business_listings_public from public, anon;
grant select on public.business_listings_public to authenticated;

-- ================================================================== logo pictures
-- A private bucket: PNG or JPG, at most 2 MB. Pictures are opened only by short-lived signed
-- link (safety rule g). A member may sign the logo of a visible listing; the owner and staff
-- may sign their own / any.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('business-logos', 'business-logos', false, 2097152, array['image/png', 'image/jpeg'])
on conflict (id) do nothing;

create function public.biz_logo_visible(p_key text)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select public.is_active_user() and exists (
    select 1
    from public.business_listings l
    join public.files f on f.id = l.logo_file_id
    join public.business_categories c on c.id = l.category_id
    where f.bucket = 'business-logos' and f.storage_key = p_key
      and l.moderation = 'approved' and not l.is_hidden and l.deleted_at is null and c.is_active);
$$;
revoke all on function public.biz_logo_visible(text) from public, anon;
grant execute on function public.biz_logo_visible(text) to authenticated;

create policy business_logos_insert on storage.objects for insert to authenticated
  with check (bucket_id = 'business-logos' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy business_logos_select on storage.objects for select to authenticated
  using (bucket_id = 'business-logos' and (
    (storage.foldername(name))[1] = (select auth.uid())::text
    or public.is_staff()
    or public.biz_logo_visible(name)));
create policy business_logos_delete on storage.objects for delete to authenticated
  using (bucket_id = 'business-logos' and (storage.foldername(name))[1] = (select auth.uid())::text);
