-- 0022 (L1 Classroom): classes, members, class announcements, materials, teacher requests.
-- NOTE: public.announcements is F10 (platform news). The class table is class_announcements.
-- Every table: RLS on in this file. Clients get SELECT only (through is_class_member /
-- is_class_teacher); every write is a SECURITY DEFINER function in 0023.
-- Classroom module: planned, not yet approved by OCSAR (to confirm with OCSAR).

insert into public.roles (code, description) values ('teacher', 'Approved teacher of a class');

-- ------------------------------------------------------------------ tables
create table public.courses (
  id uuid primary key default gen_random_uuid(),
  code varchar(20) not null unique,
  title varchar(200) not null,
  department_id uuid references public.departments (id),
  created_by uuid references public.users (id),
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table public.classes (
  id uuid primary key default gen_random_uuid(),
  course_id uuid not null references public.courses (id),
  teacher_id uuid not null references public.users (id),
  section varchar(10) not null,
  term varchar(20) not null,
  join_code varchar(8) not null unique,
  join_enabled boolean not null default true,
  status varchar(10) not null default 'active' check (status in ('active', 'archived')),
  created_at timestamptz not null default now(),
  archived_at timestamptz
);
create index classes_teacher_idx on public.classes (teacher_id);
create index classes_course_idx on public.classes (course_id);

create table public.class_members (
  class_id uuid not null references public.classes (id),
  user_id uuid not null references public.users (id),
  role varchar(10) not null check (role in ('teacher', 'ta', 'student')),
  status varchar(10) not null default 'active' check (status in ('active', 'removed')),
  joined_at timestamptz not null default now(),
  removed_at timestamptz,
  removed_by uuid references public.users (id),
  last_seen_at timestamptz not null default now(),
  primary key (class_id, user_id)
);
create index class_members_user_idx on public.class_members (user_id);

create table public.class_announcements (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id),
  author_id uuid not null references public.users (id),
  title varchar(200) not null,
  body varchar(4000) not null,
  is_pinned boolean not null default false,
  created_at timestamptz not null default now(),
  edited_at timestamptz,
  deleted_at timestamptz
);
create index class_announcements_class_idx on public.class_announcements (class_id, created_at desc);

create table public.class_materials (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id),
  author_id uuid not null references public.users (id),
  title varchar(200) not null,
  kind varchar(10) not null check (kind in ('file', 'link', 'text')),
  file_id uuid references public.files (id),
  url varchar(500) check (url is null or url ~ '^https://'),
  body varchar(10000),
  topic varchar(80),
  is_published boolean not null default false,
  created_at timestamptz not null default now(),
  deleted_at timestamptz,
  check ((kind = 'file' and file_id is not null) or (kind = 'link' and url is not null) or (kind = 'text' and body is not null))
);
create index class_materials_class_idx on public.class_materials (class_id, created_at desc);

create table public.teacher_requests (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users (id),
  department_id uuid references public.departments (id),
  note varchar(500),
  status varchar(10) not null default 'pending' check (status in ('pending', 'approved', 'rejected')),
  reviewed_by uuid references public.users (id),
  reviewed_at timestamptz,
  reject_reason varchar(300),
  created_at timestamptz not null default now()
);
-- one open request per user
create unique index teacher_requests_one_open on public.teacher_requests (user_id) where status = 'pending';

-- Wrong join-code tries, kept so the limit (10 per user per hour) survives restarts.
create table public.class_join_attempts (
  id bigint generated always as identity primary key,
  user_id uuid not null references public.users (id),
  attempted_at timestamptz not null default now()
);
create index class_join_attempts_user_idx on public.class_join_attempts (user_id, attempted_at desc);

-- ------------------------------------------------------------------ helpers used by every policy
create function public.is_class_member(p_class uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (select 1 from public.class_members m
                  where m.class_id = p_class and m.user_id = (select auth.uid()) and m.status = 'active');
$$;

create function public.is_class_teacher(p_class uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (select 1 from public.class_members m
                  where m.class_id = p_class and m.user_id = (select auth.uid())
                    and m.status = 'active' and m.role = 'teacher');
$$;

-- teacher or ta: may post and add materials
create function public.is_class_writer(p_class uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (select 1 from public.class_members m
                  where m.class_id = p_class and m.user_id = (select auth.uid())
                    and m.status = 'active' and m.role in ('teacher', 'ta'));
$$;
revoke all on function public.is_class_member(uuid), public.is_class_teacher(uuid), public.is_class_writer(uuid) from public, anon;
grant execute on function public.is_class_member(uuid), public.is_class_teacher(uuid), public.is_class_writer(uuid) to authenticated;

-- ------------------------------------------------------------------ RLS
alter table public.courses enable row level security;
alter table public.classes enable row level security;
alter table public.class_members enable row level security;
alter table public.class_announcements enable row level security;
alter table public.class_materials enable row level security;
alter table public.teacher_requests enable row level security;
alter table public.class_join_attempts enable row level security;

revoke all on public.courses, public.classes, public.class_members, public.class_announcements,
  public.class_materials, public.teacher_requests, public.class_join_attempts from anon, authenticated;

-- Clients read only. join_code and join_enabled are NOT granted: a teacher gets them from my_classes().
grant select on public.courses to authenticated;
grant select (id, course_id, teacher_id, section, term, status, created_at, archived_at) on public.classes to authenticated;
grant select (class_id, user_id, role, status, joined_at) on public.class_members to authenticated;
grant select on public.class_announcements, public.class_materials, public.teacher_requests to authenticated;
-- class_join_attempts: no client grant at all (policy exists for the RLS check; it can match nobody)

create policy courses_select on public.courses for select to authenticated
  using (public.is_active_user() and is_active);
create policy classes_member_select on public.classes for select to authenticated
  using (public.is_class_member(id));
create policy classes_staff_select on public.classes for select to authenticated
  using (public.is_staff());
create policy class_members_select on public.class_members for select to authenticated
  using (status = 'active' and public.is_class_member(class_id));
create policy class_announcements_select on public.class_announcements for select to authenticated
  using (deleted_at is null and public.is_class_member(class_id));
create policy class_materials_select on public.class_materials for select to authenticated
  using (deleted_at is null and (public.is_class_writer(class_id)
         or (is_published and public.is_class_member(class_id))));
create policy teacher_requests_select on public.teacher_requests for select to authenticated
  using (user_id = (select auth.uid()) or public.is_staff());
create policy class_join_attempts_none on public.class_join_attempts for select to authenticated
  using (false);

-- ------------------------------------------------------------------ private bucket for class files
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('class-files', 'class-files', false, 20971520,
  array['application/pdf', 'image/png', 'image/jpeg',
        'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
        'application/vnd.openxmlformats-officedocument.presentationml.presentation', 'application/zip'])
on conflict (id) do nothing;

-- A file is readable by its owner, or by an active member of a class where it is a published
-- material (writers see unpublished ones too). Served through short-lived signed links only.
create function public.class_file_visible(p_key text)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.class_materials m
    join public.files f on f.id = m.file_id
    where f.bucket = 'class-files' and f.storage_key = p_key and f.scan_status = 'clean'
      and m.deleted_at is null
      and (public.is_class_writer(m.class_id) or (m.is_published and public.is_class_member(m.class_id))));
$$;
revoke all on function public.class_file_visible(text) from public, anon;
grant execute on function public.class_file_visible(text) to authenticated;

create policy class_files_insert on storage.objects for insert to authenticated
  with check (bucket_id = 'class-files' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy class_files_select on storage.objects for select to authenticated
  using (bucket_id = 'class-files' and (
    (storage.foldername(name))[1] = (select auth.uid())::text or public.class_file_visible(name)));
create policy class_files_delete on storage.objects for delete to authenticated
  using (bucket_id = 'class-files' and (storage.foldername(name))[1] = (select auth.uid())::text);
