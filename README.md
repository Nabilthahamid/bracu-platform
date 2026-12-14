# BRACU Alumni & Student Platform

A mobile and web app for BRAC University students, alumni and OCSAR staff. Flutter app, Supabase (Postgres, Auth, Storage) and a FastAPI service for the AI parts. Course project for CSE 489. Pilot size: 50 to 100 people.

**Status (2026-12-14): finished and submitted.** Everything listed below is built and tested locally. Nothing has been used by real people yet, and the app has not been through an outside security or legal review.

## What it does

The app has 9 main features. Together they hold 59 inner features, listed below. One document per feature is in [docs/features/](docs/features/); the same list is in [docs/features/00-feature-list.md](docs/features/00-feature-list.md).

### 1. Verified identity and profile autofill

- Sign up with a BRACU email (no email confirmation step), sign in, sign out, password reset
- Claim an alumni record and get verified (`/verify`)
- Staff verification queue: approve or reject claims
- Profile builder with 11 sections (personal, contact, objective, education, employment, skills, languages, projects, training, references, CV upload)
- Resume import with autofill: upload a PDF or DOCX, a local model reads it, the person reviews and accepts each field
- Public member profile page, shown according to the person's visibility choice
- Privacy centre: consents (AI processing, profile visibility, analytics) and data-rights requests (copy, correct, delete, withdraw)
- Notification bell and notification preferences (in-app)

### 2. Goal-based mentor matching (plain SQL scoring, no AI)

- Set up to 3 goals (topic words, department, batch)
- Scored mentor suggestions with a plain-language reason for each
- Request a mentor, accept, decline, cancel, end a mentoring link
- Alumni choose to offer mentoring: topics and maximum mentees
- Limits enforced in SQL (3 goals, 3 mentors per student, mentor capacity)

### 3. Ask Router

- Send one question to suitable alumni, matched by a local model
- Weekly limit per student
- Alumni pause switch
- Alumni inbox: one-tap accept, anonymous asker (the alumnus never sees who asked)

### 4. Opportunities and referral tracking

- Post an opportunity (job, internship and more) with automatic scam checks
- Staff moderation queue for opportunities, plus scam keyword list and posting settings
- Search and filter opportunities with a fit score; share link
- My posts: edit and manage
- Request a referral from an alumnus with a resume attached
- Referral inbox for alumni and a status timeline for both sides
- Placement review: staff verify outcomes that OCSAR counts

### 5. Q&A forum

- Ask a question, optionally anonymous (author hidden by design)
- Answer, comment, vote and accept an answer
- Report content and staff moderation
- Search and tags

### 6. Meeting requests with time offers

- Student requests a meeting with up to 3 times that suit them
- Both sides offer times; accept, decline or withdraw; overlap blocked
- Reminder one hour before, in-app

### 7. Impact dashboard, events and announcements

- Events with registration and capacity
- Announcements
- Impact dashboard for staff (aggregates only)

### 8. Business showcase

- Directory by category
- List up to 3 businesses, edit and hide them
- Staff approval queue and category admin
- Report a listing; leave-the-app notice and honest click counts

### 9. Classroom and e-learning (a second product inside the app)

**L1 classes**

- Teacher request and staff approval
- Create a class with a join code; students join
- Class announcements
- Class materials

**L2 assignments, exams, grades**

- Assignments with due dates, rubric and late rules
- Student submissions (text or files)
- Grading, published only when the teacher chooses
- Exams with hand-entered scores
- Gradebook and CSV export
- Upcoming deadlines and reminders

**L3 quizzes and lessons**

- Lesson modules with progress
- Question bank (multiple choice, true/false, short answer)
- Timed quizzes, auto-marked, with review

**L4 AI assistance (drafts only, a teacher accepts each)**

- Per-class AI settings, off by default
- Study helper for students, answers only from the class materials, with citations
- AI quiz question drafts
- AI grade drafts (stays off until the owner approves real-model numbers)

**L5 reports**

- Attendance with a short-lived code
- Progress report for students, teachers and a class summary
- Staff counts with no names (small numbers hidden)
- End of term archive

Not in this version: payments, in-app chat, SMS, full calendar sync, job crawlers.

## How it fits together
```
Flutter app (apps/app):  View -> Controller (Riverpod) -> Repository
Repository -> Supabase:  Auth, Postgres with Row Level Security, Storage
Repository -> services/ai (FastAPI):  login check, consent check, model
```
Rules that must not be bypassed are in SQL functions and Row Level Security. Slow AI jobs (resume reading, classroom drafts, Ask Router matching) are queued in the database and picked up by a worker.

## Where to read more
`CLAUDE.md` rules and architecture · `docs/scope.md` scope · `docs/features/` one document per feature · `docs/data-inventory.md`, `docs/threat-model.md`, `docs/privacy-notice-en.md` · `docs/open-questions.md` decisions OCSAR still has to make · `bracu_platform_v2.dbml` the schema.

## Known limits
- Privacy notices, retention periods and anything legal are drafts: **to confirm with a lawyer**.
- The Bangla text is a draft; the app is English only.
- Classroom grades, submissions and attendance are student education records (to confirm with a lawyer). AI grade drafts stay off until the owner approves real-model results.
- OCSAR's approval of F2, F3, F11 and the classroom is the owner's word; it is not recorded in the repo.
- Demo accounts use a shared dev password. Never use them for real people.

## What you need
| Tool | Version | Check |
|---|---|---|
| Git | any recent | `git --version` |
| Flutter | stable (3.50 used) | `flutter --version` |
| Python 3.12 + `uv` | 3.12 | `uv --version` |
| Docker Desktop (running) | any recent | `docker info` |
| Supabase CLI | 3.x | `supabase --version` |
| gitleaks (optional locally) | any | `gitleaks version` |

## 1. AI service (works without AWS)
```bash
cd services/ai
uv sync --python 3.12
uv run pytest          # unit tests, fakes only, no network
uv run ruff check .
uv run uvicorn app.main:create_app --factory --reload   # http://127.0.0.1:8000/health
```
By default `AI_PROVIDER=fake`. To use real Bedrock (your own AWS account, model access enabled), set in your shell, never in git:
`AI_PROVIDER=bedrock`, `AWS_REGION`, `BEDROCK_MODEL_ID`, and your usual AWS credentials/profile.
Set `SUPABASE_JWKS_URL` (local: `http://127.0.0.1:54321/auth/v1/.well-known/jwks.json`) so real Supabase logins (ES256) can be verified; `SUPABASE_JWT_SECRET` is only for older HS256 projects. Set `DATABASE_URL` (local: `postgresql://postgres:postgres@127.0.0.1:54322/postgres`) to read consent and staff roles from Postgres and to use pgvector; without it the service fails closed (nobody has consent).

Integration tests against local Supabase (needs `supabase start`): `RUN_INTEGRATION=1 SUPABASE_PUBLISHABLE_KEY=<key> uv run pytest -m integration --no-cov`.
The daily AI limit is counted in memory per process.
The resume and classroom AI jobs are picked up by a worker: `python -m app.workers.run` (set `OLLAMA_MODEL`, for example `qwen2.5:7b`, to use a local model). Without the worker running, a resume import waits and then times out. `scripts/run_resume_worker.ps1` starts the worker with the local Qwen model for everything: `RESUME_LLM`, `STUDY_LLM`, `DRAFTS_LLM` (grade and quiz drafts) and `ASK_EMBEDDINGS` (Ask Router, with `mxbai-embed-large`), all set to `ollama`. Without those settings every AI feature uses a fake model that returns placeholder text.

## 2. Flutter app
```bash
cd apps/app
flutter pub get
flutter gen-l10n
flutter analyze && flutter test
flutter run -d chrome --web-port=8080 \
  --dart-define=SUPABASE_URL=http://127.0.0.1:54321 \
  --dart-define=SUPABASE_PUBLISHABLE_KEY=<publishable key from `supabase status`>
```
Sign-up needs a BRACU address (`@g.bracu.ac.bd` or `@bracu.ac.bd`; ASSUMPTION, to confirm with OCSAR) and a password of 10+ characters with upper-case, lower-case and a digit. There is no email confirmation step: the account is created and signed in at once (migration 0014; `enable_confirmations` is false in `supabase/config.jsonc`, so restart with `supabase stop && supabase start` after pulling this). Because nobody proves they own the address, sign-up no longer writes an approved verification; an alumnus becomes verified by claiming a record. Use `--web-port=8080` (the `site_url`). Password-reset emails still land in the local inbox at http://127.0.0.1:54324 (Mailpit). Fake seed users (password `dev-only-password`): `student.one@example.test`, `student.two@example.test`, `alumna.one@example.test`, `staff.one@example.test`, plus `teacher.demo@example.test` from the demo script.

Without both `--dart-define` values the app stops at start-up with a clear error. Use the publishable key only, never the `service_role`/secret key. Android: add `-d <emulator>`. iOS needs a Mac.

To try a release web build without the browser keeping an old one in its cache:
```bash
flutter build web --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_PUBLISHABLE_KEY=...
python ../../scripts/serve_web.py      # http://127.0.0.1:8080
```

## 3. Supabase (local only)
```bash
supabase start       # needs Docker running
supabase db reset
supabase test db
supabase db lint
docker exec -i supabase_db_bracu-platform psql -U postgres -d postgres < scripts/check_rls.sql   # must print 0 rows
```
Every database change is a migration file (33 so far). One hosted demo project is allowed by the owner's decision (fake data only; the owner runs `supabase link` and `supabase db push` themselves; see `CLAUDE.md`). Any other hosted project is forbidden.

Demo data (local, fake): `supabase db reset` loads the seed users. The extra scripts are run like the RLS check above, with `docker exec -i ... psql`, in this order:

| Script | Adds |
|---|---|
| `scripts/demo_teacher.sql` | a demo teacher and a mentoring alumna |
| `scripts/demo_students.sql` | 8 fake students, joined to the classes that exist |
| `scripts/demo_submissions.sql` | 3 assignments per class with fake submissions to grade |
| `scripts/demo_attendance.sql` | 5 past attendance sessions per class |

`supabase test db` expects a freshly reset database. With demo data loaded, some tests fail; run `supabase db reset` first (this deletes your local data).

### Hosted demo (optional, owner only, fake data only)
1. `supabase link`, then `supabase db push`.
2. Open `scripts/hosted_demo_accounts.sql` in the Supabase SQL editor, replace `CHANGE-ME` with your own password, and run it. Do not commit the password.
3. Run or build the app with the hosted project's URL and publishable key in the two `--dart-define` values.

## 4. Check results (2026-12-14, database checks on a fresh local database)
| Check | Result |
|---|---|
| `flutter analyze` | no issues |
| `flutter test` | 530 passed |
| `supabase test db` (pgTAP) | 1110 tests pass, 20 files |
| `check_rls.sql` | 0 rows |
| `supabase db lint` | warnings only (unused or shadowed variables) |
| AI service `pytest` | 156 passed, 8 integration tests not run |
| AI service `ruff check` | clean |
| `check_layers.sh` | layers ok |

## 5. Layout checks (optional)
```bash
cd apps/app
PHONE_WIDTH=1 flutter test    # every widget test on a 360 x 740 phone screen; an overflow fails the test
TEST_SIZE=1000x480 flutter test # a wide but short window; an overflow or an unreachable button shows up as a failure
LAYOUT_CHECK=1 flutter test   # prints a line when two fields or buttons are stacked with less than 6 px between them
```
Both are off by default, so a plain `flutter test` is unchanged. The setup is in `apps/app/test/flutter_test_config.dart`.

## 6. Other checks
```bash
bash scripts/check_layers.sh     # Views must not import repositories or supabase_flutter
gitleaks detect                  # secret scan
```
CI (`.github/workflows`) runs the Flutter, AI, Supabase and gitleaks checks on every pull request.

## Layout
`apps/app` Flutter · `services/ai` FastAPI · `supabase/migrations` + `supabase/tests` · `evals` · `docs` · `scripts` · `.github/workflows`
