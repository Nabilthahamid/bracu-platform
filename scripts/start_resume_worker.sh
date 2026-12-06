#!/usr/bin/env bash
# Starts the resume-reading worker against the LOCAL Supabase. Uploaded resumes wait in a queue
# until this is running. Needs `supabase start` and Ollama with qwen2.5:7b. Secrets come from
# `supabase status` at run time; nothing is written to disk or git.
set -euo pipefail
eval "$(supabase status -o env | sed 's/^/export L_/')"
export DATABASE_URL="$L_DB_URL" SUPABASE_URL="$L_API_URL" \
  SUPABASE_SERVICE_ROLE_KEY="$L_SERVICE_ROLE_KEY" RESUME_LLM="${RESUME_LLM:-ollama}"
cd services/ai
exec uv run python -m app.workers.run
