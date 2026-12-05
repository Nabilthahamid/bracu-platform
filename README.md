# BRACU Alumni & Student Platform

Flutter app + Supabase (Postgres, Auth, Storage) + FastAPI AI service (AWS Bedrock, LangChain, LangGraph, RAG on pgvector). Read `CLAUDE.md` for the rules and `docs/` for the OCSAR documents.

**Status:** app shell and AI service are built and tested. The Supabase schema (migration 0001, RLS policies, pgTAP tests) is **not built yet**: it needs `bracu_platform_v2.dbml` in the repo root.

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
Set `SUPABASE_JWT_SECRET` (from `supabase status`) so logins can be verified, and `DATABASE_URL` to use pgvector instead of the in-memory store.
Note: until the `consents` table exists, nobody has `ai_processing` consent, so `/v1/assistant/ask` returns 403 (fails closed).

## 2. Flutter app
```bash
cd apps/app
flutter pub get
flutter gen-l10n
flutter analyze && flutter test
flutter run -d chrome \
  --dart-define=SUPABASE_URL=http://127.0.0.1:54321 \
  --dart-define=SUPABASE_PUBLISHABLE_KEY=<publishable key from `supabase status`>
```
Without both `--dart-define` values the app stops at start-up with a clear error. Use the publishable key only, never the `service_role`/secret key. Android: add `-d <emulator>`. iOS needs a Mac.

## 3. Supabase (local only, after the DBML is added)
```bash
supabase start       # needs Docker running
supabase db reset
supabase test db
supabase db lint
psql "postgresql://postgres:postgres@127.0.0.1:54322/postgres" -f scripts/check_rls.sql   # must print 0 rows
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
