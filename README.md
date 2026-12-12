# BRACU Alumni & Student Platform

A mobile and web app for BRAC University students, alumni and OCSAR staff. Flutter app, Supabase (Postgres, Auth, Storage) and a FastAPI service for the AI parts. Course project for CSE 489. Pilot size: 50 to 100 people.

**Status (2026-12-12): finished and submitted.** Everything listed below is built and tested locally. Nothing has been used by real people yet, and the app has not been through an outside security or legal review.

## What it does
7 core features, plus a business directory and a classroom module. The full list of 59 inner features is in [docs/features/00-feature-list.md](docs/features/00-feature-list.md).

| | Feature |
|---|---|
| F1 | Verified identity and profile autofill (BRACU sign-up, alumni record claim, 11-section profile, resume import) |
| F2 | Goal-based mentor matching (a plain SQL score, no AI) |
| F3 | Ask Router: send one question to suitable alumni, weekly limit, alumni can pause |
| F4 | Opportunities and referral tracking, with scam checks and verified placements |
| F6 | Q&A forum with anonymous posts and moderation |
| F7 | Meeting requests with time offers and reminders |
| F10 | Events, announcements and an impact dashboard for staff |
| F11 | Business showcase (member-listed directory) |
| L1 to L5 | Classroom and e-learning: classes, assignments, grades, quizzes, lessons, attendance, AI drafts (off by default) |

Features that were planned and then cut by the owner (career assistant, document review, admission results) are not part of the project. Not in this version: payments, in-app chat, SMS, full calendar sync, job crawlers.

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
The resume and classroom AI jobs are picked up by a worker: `python -m app.workers.run` (set `OLLAMA_MODEL`, for example `qwen2.5:7b`, to use a local model). Without the worker running, a resume import waits and then times out.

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

## 3. Supabase (local only)
```bash
supabase start       # needs Docker running
supabase db reset
supabase test db
supabase db lint
docker exec -i supabase_db_bracu-platform psql -U postgres -d postgres < scripts/check_rls.sql   # must print 0 rows
```
Every database change is a migration file (33 so far). One hosted demo project is allowed by the owner's decision (fake data only; the owner runs `supabase link` and `supabase db push` themselves; see `CLAUDE.md`). Any other hosted project is forbidden.

Demo data: `supabase db reset` loads the seed users. Run `scripts/demo_teacher.sql` after a reset to add a demo teacher and a mentoring alumna (local, fake data).

## 4. Check results (2026-12-12)
| Check | Result |
|---|---|
| `flutter analyze` | no issues |
| `flutter test` | all pass |
| `supabase test db` (pgTAP) | 1110 tests pass, 20 files |
| `check_rls.sql` | 0 rows |
| AI service `pytest` | 154 passed |
| AI service `ruff check` | clean |
| `check_layers.sh` | layers ok |

## 5. Other checks
```bash
bash scripts/check_layers.sh     # Views must not import repositories or supabase_flutter
gitleaks detect                  # secret scan
```
CI (`.github/workflows`) runs the Flutter, AI, Supabase and gitleaks checks on every pull request.

## Layout
`apps/app` Flutter · `services/ai` FastAPI · `supabase/migrations` + `supabase/tests` · `evals` · `docs` · `scripts` · `.github/workflows`
