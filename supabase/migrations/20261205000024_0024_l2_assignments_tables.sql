-- 0024 (L2 Classroom): assignments, submissions, grades, exams. RLS in this file.
-- Clients read only; every write is a SECURITY DEFINER function (0025).
-- Planned, not yet approved by OCSAR (to confirm with OCSAR). Grades and submissions are student
-- education records (to confirm with a lawyer).

create table public.assignments (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id),
  author_id uuid not null references public.users (id),
  title varchar(200) not null,
  instructions varchar(6000) not null default '',
  due_at timestamptz not null,
  max_points numeric(6,2) not null check (max_points > 0),
  allow_late boolean not null default false,
  late_penalty_percent smallint not null default 0 check (late_penalty_percent between 0 and 100),
  allow_resubmit boolean not null default false,
  kind varchar(5) not null default 'text' check (kind in ('text', 'file', 'both')),
  status varchar(10) not null default 'draft' check (status in ('draft', 'published', 'closed')),
  published_at timestamptz,
  created_at timestamptz not null default now(),
  deleted_at timestamptz
);
create index assignments_class_idx on public.assignments (class_id, due_at);

create table public.assignment_rubric_items (
  id uuid primary key default gen_random_uuid(),
  assignment_id uuid not null references public.assignments (id),
  label varchar(200) not null,
  max_points numeric(6,2) not null check (max_points > 0),
  sort_order smallint not null default 0
);
create index rubric_assignment_idx on public.assignment_rubric_items (assignment_id, sort_order);

create table public.submissions (
  id uuid primary key default gen_random_uuid(),
  assignment_id uuid not null references public.assignments (id),
  student_id uuid not null references public.users (id),
  body varchar(10000),
  status varchar(10) not null check (status in ('submitted', 'late', 'returned')),
  submitted_at timestamptz not null default now(),
  version smallint not null default 1,
  return_note varchar(500),
  unique (assignment_id, student_id)
);
create index submissions_student_idx on public.submissions (student_id);

create table public.submission_files (
  submission_id uuid not null references public.submissions (id),
  file_id uuid not null references public.files (id),
  primary key (submission_id, file_id)
);

create table public.submission_history (
  id uuid primary key default gen_random_uuid(),
  submission_id uuid not null references public.submissions (id),
  version smallint not null,
  body varchar(10000),
  status varchar(10) not null,
  submitted_at timestamptz not null,
  file_ids uuid[] not null default '{}',
  saved_at timestamptz not null default now()
);
create index submission_history_idx on public.submission_history (submission_id, version);

create table public.grades (
  id uuid primary key default gen_random_uuid(),
  submission_id uuid not null unique references public.submissions (id),
  points numeric(6,2) not null check (points >= 0),
  feedback varchar(3000),
  rubric_scores jsonb,
  graded_by uuid not null references public.users (id),
  graded_at timestamptz not null default now(),
  is_published boolean not null default false,
  published_at timestamptz
);

create table public.exams (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id),
  title varchar(200) not null,
  kind varchar(10) not null check (kind in ('midterm', 'final', 'quiz', 'viva')),
  scheduled_at timestamptz not null,
  duration_minutes int not null check (duration_minutes between 5 and 600),
  room varchar(100),
  max_points numeric(6,2) not null check (max_points > 0),
  status varchar(20) not null default 'scheduled' check (status in ('scheduled', 'held', 'scores_published')),
  created_by uuid not null references public.users (id),
  created_at timestamptz not null default now()
);
create index exams_class_idx on public.exams (class_id, scheduled_at);

create table public.exam_scores (
  exam_id uuid not null references public.exams (id),
  student_id uuid not null references public.users (id),
  points numeric(6,2) not null check (points >= 0),
  remarks varchar(300),
  is_published boolean not null default false,
  primary key (exam_id, student_id)
);

-- ------------------------------------------------------------------ helpers (not callable by clients except where granted)
create function public.assignment_class_id(p_assignment uuid)
returns uuid
language sql stable security definer set search_path = ''
as $$ select a.class_id from public.assignments a where a.id = p_assignment; $$;

create function public.submission_class_id(p_submission uuid)
returns uuid
language sql stable security definer set search_path = ''
as $$
  select a.class_id from public.submissions s join public.assignments a on a.id = s.assignment_id where s.id = p_submission;
$$;

create function public.exam_class_id(p_exam uuid)
returns uuid
language sql stable security definer set search_path = ''
as $$ select e.class_id from public.exams e where e.id = p_exam; $$;

create function public.is_my_submission(p_submission uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$ select exists (select 1 from public.submissions s where s.id = p_submission and s.student_id = (select auth.uid())); $$;

revoke all on function public.assignment_class_id(uuid), public.submission_class_id(uuid),
  public.exam_class_id(uuid), public.is_my_submission(uuid) from public, anon;
grant execute on function public.assignment_class_id(uuid), public.submission_class_id(uuid),
  public.exam_class_id(uuid), public.is_my_submission(uuid) to authenticated;

-- ------------------------------------------------------------------ RLS
alter table public.assignments enable row level security;
alter table public.assignment_rubric_items enable row level security;
alter table public.submissions enable row level security;
alter table public.submission_files enable row level security;
alter table public.submission_history enable row level security;
alter table public.grades enable row level security;
alter table public.exams enable row level security;
alter table public.exam_scores enable row level security;

revoke all on public.assignments, public.assignment_rubric_items, public.submissions, public.submission_files,
  public.submission_history, public.grades, public.exams, public.exam_scores from anon, authenticated;
grant select on public.assignments, public.assignment_rubric_items, public.submissions, public.submission_files,
  public.submission_history, public.grades, public.exams, public.exam_scores to authenticated;

-- A member sees published assignments; the teacher or ta also sees drafts.
create policy assignments_select on public.assignments for select to authenticated
  using (deleted_at is null and (public.is_class_writer(class_id)
         or (status <> 'draft' and public.is_class_member(class_id))));
-- The rubric is as visible as its assignment (the subquery is itself filtered by the policy above).
create policy rubric_select on public.assignment_rubric_items for select to authenticated
  using (exists (select 1 from public.assignments a where a.id = assignment_id));
-- A student reads only their own submission; the teacher or ta reads the class's.
create policy submissions_select on public.submissions for select to authenticated
  using (student_id = (select auth.uid()) or public.is_class_writer(public.assignment_class_id(assignment_id)));
create policy submission_files_select on public.submission_files for select to authenticated
  using (public.is_my_submission(submission_id) or public.is_class_writer(public.submission_class_id(submission_id)));
create policy submission_history_select on public.submission_history for select to authenticated
  using (public.is_my_submission(submission_id) or public.is_class_writer(public.submission_class_id(submission_id)));
-- A grade is invisible to the student until it is published.
create policy grades_select on public.grades for select to authenticated
  using (public.is_class_writer(public.submission_class_id(submission_id))
         or (is_published and public.is_my_submission(submission_id)));
create policy exams_select on public.exams for select to authenticated
  using (public.is_class_member(class_id));
create policy exam_scores_select on public.exam_scores for select to authenticated
  using (public.is_class_writer(public.exam_class_id(exam_id))
         or (is_published and student_id = (select auth.uid())));

-- ------------------------------------------------------------------ submission files in the private bucket
-- Opened only when scanned clean, by the owner or the class's teacher/ta, and only by signed link.
create function public.submission_file_visible(p_key text)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.files f
    join public.submission_files sf on sf.file_id = f.id
    where f.bucket = 'class-files' and f.storage_key = p_key and f.scan_status = 'clean'
      and public.is_class_writer(public.submission_class_id(sf.submission_id)));
$$;
revoke all on function public.submission_file_visible(text) from public, anon;
grant execute on function public.submission_file_visible(text) to authenticated;

create policy submission_files_storage_select on storage.objects for select to authenticated
  using (bucket_id = 'class-files' and public.submission_file_visible(name));
