# BRACU Alumni & Student Platform

Flutter app + Supabase (Postgres, Auth, Storage) + FastAPI AI service (AWS Bedrock, LangChain, LangGraph, RAG on pgvector). Read `CLAUDE.md` for the rules, `docs/build-plan.md` for the 8-phase plan and current progress, and `docs/` for the OCSAR documents.

**Status:** app shell, AI service and Supabase migration 0001 (14 tables, RLS, pgTAP tests) are built and tested. Later phases add the other tables from `bracu_platform_v2.dbml`.

## What you need
| Tool | Version | Check |
|---|---|---|
| Git | any recent | `git --version` |
| Flutter | stable (3.50 used) | `flutter --version` |
| Python 3.12 + `uv` | 3.12 | `uv --version` |
| Docker Desktop (running) | any recent | `docker info` |
| Supabase CLI | 3.x | `supabase --version` |
| gitleaks (optional locally) | any | `gitleaks version` |

## 1. AI service (works now, no AWS needed)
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
The daily AI limit is still counted in memory per process; a database-backed limit needs `ai_usage_logs` (a later phase).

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
Sign-up needs a BRACU address (`@g.bracu.ac.bd` or `@bracu.ac.bd`; ASSUMPTION, to confirm with OCSAR) and a password of 10+ characters with upper-case, lower-case and a digit. There is no email confirmation step: the account is created and signed in at once (migration 0014; `enable_confirmations` is false in `supabase/config.jsonc`, so restart with `supabase stop && supabase start` after pulling this). Because nobody proves they own the address, sign-up no longer writes an approved verification; an alumnus becomes verified by claiming a record. Use `--web-port=8080` (the `site_url`). Password-reset emails still land in the local inbox at http://127.0.0.1:54324 (Mailpit). Fake seed users (password `dev-only-password`): `student.one@example.test`, `alumna.one@example.test`, `staff.one@example.test`.

Without both `--dart-define` values the app stops at start-up with a clear error. Use the publishable key only, never the `service_role`/secret key. Android: add `-d <emulator>`. iOS needs a Mac.

## 3. Supabase (local only)
```bash
supabase start       # needs Docker running
supabase db reset
supabase test db
supabase db lint
docker exec -i supabase_db_bracu-platform psql -U postgres -d postgres < scripts/check_rls.sql   # must print 0 rows
```
Never connect to a hosted project from this repo. Every database change is a migration file.

## 4. Other checks
```bash
bash scripts/check_layers.sh     # Views must not import repositories or supabase_flutter
gitleaks detect                  # secret scan
```
CI (`.github/workflows`) runs the Flutter, AI, Supabase and gitleaks checks on every pull request.

## Layout
`apps/app` Flutter · `services/ai` FastAPI · `supabase/migrations` + `supabase/tests` · `evals` · `docs` · `scripts` · `.github/workflows`
