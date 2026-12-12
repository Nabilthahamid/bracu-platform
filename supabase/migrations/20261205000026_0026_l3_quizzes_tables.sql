-- 0026 (L3 Classroom): modules, lessons, progress, question bank, quizzes, attempts, answers. RLS in this file.
-- Clients read only; every write is a SECURITY DEFINER function (0027).
-- Planned, not yet approved by OCSAR (to confirm with OCSAR). Quiz answers and scores are student
-- education records (to confirm with a lawyer).
--
-- The question bank (`quiz_questions`) holds the correct answers. Only a teacher or ta of the class can
-- read it. A student gets question text from `attempt_questions()`, which never returns the answer.
-- Points columns on `quiz_attempts` are not granted to clients; scores come only from functions.

create table public.lesson_modules (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id),
  title varchar(200) not null,
  sort_order smallint not null default 0,
  created_at timestamptz not null default now(),
  deleted_at timestamptz
);
create index lesson_modules_class_idx on public.lesson_modules (class_id, sort_order);

create table public.lessons (
  id uuid primary key default gen_random_uuid(),
  module_id uuid not null references public.lesson_modules (id),
  class_id uuid not null references public.classes (id),
  title varchar(200) not null,
  kind varchar(5) not null check (kind in ('text', 'link')),
  body varchar(20000),
  url varchar(500) check (url is null or url ~ '^https://'),
  is_published boolean not null default false,
  sort_order smallint not null default 0,
  created_at timestamptz not null default now(),
  deleted_at timestamptz,
  check ((kind = 'text' and body is not null) or (kind = 'link' and url is not null))
);
create index lessons_module_idx on public.lessons (module_id, sort_order);

create table public.lesson_progress (
  lesson_id uuid not null references public.lessons (id),
  student_id uuid not null references public.users (id),
  done_at timestamptz not null default now(),
  primary key (lesson_id, student_id)
);

create table public.quiz_questions (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id),
  author_id uuid not null references public.users (id),
  kind varchar(10) not null check (kind in ('mcq', 'true_false', 'short')),
  prompt varchar(2000) not null,
  options jsonb,
  correct varchar(2000),
  explanation varchar(1000),
  created_at timestamptz not null default now(),
  deleted_at timestamptz,
  -- mcq: 2 to 6 options and correct is the index; true_false: correct is true/false; short: graded by hand
  check (kind <> 'mcq' or (jsonb_typeof(options) = 'array' and jsonb_array_length(options) between 2 and 6 and correct ~ '^[0-5]$')),
  check (kind <> 'true_false' or correct in ('true', 'false'))
);
create index quiz_questions_class_idx on public.quiz_questions (class_id, created_at desc);

create table public.quizzes (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id),
  title varchar(200) not null,
  instructions varchar(3000) not null default '',
  duration_minutes int not null check (duration_minutes between 1 and 300),
  opens_at timestamptz not null,
  closes_at timestamptz not null check (closes_at > opens_at),
  max_attempts smallint not null default 1 check (max_attempts between 1 and 5),
  show_answers boolean not null default false,
  status varchar(10) not null default 'draft' check (status in ('draft', 'published', 'closed')),
  created_by uuid not null references public.users (id),
  created_at timestamptz not null default now(),
  deleted_at timestamptz
);
create index quizzes_class_idx on public.quizzes (class_id, opens_at);

create table public.quiz_items (
  quiz_id uuid not null references public.quizzes (id),
  question_id uuid not null references public.quiz_questions (id),
  points numeric(6,2) not null check (points > 0),
  sort_order smallint not null default 0,
  primary key (quiz_id, question_id)
);

create table public.quiz_attempts (
  id uuid primary key default gen_random_uuid(),
  quiz_id uuid not null references public.quizzes (id),
  student_id uuid not null references public.users (id),
  attempt_no smallint not null,
  started_at timestamptz not null default now(),
  due_at timestamptz not null,
  submitted_at timestamptz,
  status varchar(12) not null default 'in_progress' check (status in ('in_progress', 'submitted', 'graded')),
  auto_points numeric(6,2),
  manual_points numeric(6,2),
  is_published boolean not null default false,
  unique (quiz_id, student_id, attempt_no)
);
create index quiz_attempts_student_idx on public.quiz_attempts (student_id);

create table public.quiz_answers (
  attempt_id uuid not null references public.quiz_attempts (id),
  question_id uuid not null references public.quiz_questions (id),
  answer varchar(4000),
  points numeric(6,2),
  feedback varchar(1000),
  saved_at timestamptz not null default now(),
  primary key (attempt_id, question_id)
);

-- ------------------------------------------------------------------ helpers
create function public.quiz_class_id(p_quiz uuid)
returns uuid
language sql stable security definer set search_path = ''
as $$ select q.class_id from public.quizzes q where q.id = p_quiz; $$;

create function public.attempt_class_id(p_attempt uuid)
returns uuid
language sql stable security definer set search_path = ''
as $$ select q.class_id from public.quiz_attempts t join public.quizzes q on q.id = t.quiz_id where t.id = p_attempt; $$;

revoke all on function public.quiz_class_id(uuid), public.attempt_class_id(uuid) from public, anon;
grant execute on function public.quiz_class_id(uuid), public.attempt_class_id(uuid) to authenticated;

-- ------------------------------------------------------------------ RLS
alter table public.lesson_modules enable row level security;
alter table public.lessons enable row level security;
alter table public.lesson_progress enable row level security;
alter table public.quiz_questions enable row level security;
alter table public.quizzes enable row level security;
alter table public.quiz_items enable row level security;
alter table public.quiz_attempts enable row level security;
alter table public.quiz_answers enable row level security;

revoke all on public.lesson_modules, public.lessons, public.lesson_progress, public.quiz_questions, public.quizzes,
  public.quiz_items, public.quiz_attempts, public.quiz_answers from anon, authenticated;
grant select on public.lesson_modules, public.lessons, public.lesson_progress, public.quiz_questions, public.quizzes,
  public.quiz_items, public.quiz_answers to authenticated;
-- no points columns for clients
grant select (id, quiz_id, student_id, attempt_no, started_at, due_at, submitted_at, status, is_published)
  on public.quiz_attempts to authenticated;

create policy modules_select on public.lesson_modules for select to authenticated
  using (deleted_at is null and public.is_class_member(class_id));
create policy lessons_select on public.lessons for select to authenticated
  using (deleted_at is null and (public.is_class_writer(class_id) or (is_published and public.is_class_member(class_id))));
create policy lesson_progress_select on public.lesson_progress for select to authenticated
  using (student_id = (select auth.uid())
         or public.is_class_writer((select l.class_id from public.lessons l where l.id = lesson_id)));

-- the bank (with correct answers): teacher and ta only
create policy questions_select on public.quiz_questions for select to authenticated
  using (deleted_at is null and public.is_class_writer(class_id));
create policy quizzes_select on public.quizzes for select to authenticated
  using (deleted_at is null and (public.is_class_writer(class_id) or (status <> 'draft' and public.is_class_member(class_id))));
-- a student must not learn which questions have which points before starting; items are for writers
create policy quiz_items_select on public.quiz_items for select to authenticated
  using (public.is_class_writer(public.quiz_class_id(quiz_id)));
create policy attempts_select on public.quiz_attempts for select to authenticated
  using (student_id = (select auth.uid()) or public.is_class_writer(public.quiz_class_id(quiz_id)));
-- answers: writers only. A student reads their own through review_attempt().
create policy answers_select on public.quiz_answers for select to authenticated
  using (public.is_class_writer(public.attempt_class_id(attempt_id)));
