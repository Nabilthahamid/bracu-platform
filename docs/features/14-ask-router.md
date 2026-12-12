# F3 Ask Router

Status: built and tested locally on branch `feature-f3-ask-router`. Approved by OCSAR (owner confirmed on 2026-12-12). Migration 0030.

## What it does
A student opens their own forum question and presses **Send to alumni**. The AI ranks suitable alumni; up to 3 are asked. Each accepts or declines. An accepted alumnus answers in the forum.

## How the AI is used
Embeddings only: the question and each candidate's headline, skills, job titles and topics are turned into numbers and compared; a skill named in the question adds a little. No chat model, so text in a question cannot give instructions. No names, emails or ids are sent to the model. Default for real use is a local model (`mxbai-embed-large` in Ollama), so no text leaves the machine. Nothing is stored: profiles are compared fresh each time (fine for a pilot of 50 to 100 people).

## Rules (all in SQL)
- Candidate: active alumni, "send me student questions" on, `ai_processing` consent, not paused, under their weekly limit. The asker also needs the consent.
- ASSUMPTION limits: 3 asks per student per 7 days; 3 offers per alumnus per 7 days (they can set 1 to 10); 48 hours to reply; at most 3 rounds.
- If everyone declines or lets it expire, the next people are asked. If nobody is left, the asker is told and the question stays in the forum.
- An alumnus never sees who asked (anonymous questions stay anonymous).

## Functions
| Function | Caller |
|---|---|
| `ask_alumni`, `ask_status` | the question's author |
| `my_ask_inbox`, `respond_ask` | the offered person |
| `my_ask_settings`, `set_ask_settings` | alumni |
| `ask_route_input`, `complete_ask_route`, `fail_ask_route` | service_role (AI worker) |
| `expire_ask_routes` | pg_cron, every 5 minutes |

## Run it locally
1. `ollama pull mxbai-embed-large` (once).
2. In `services/ai`, set `DATABASE_URL`, `SUPABASE_URL`, `SUPABASE_SERVICE_ROLE_KEY` (local values from `supabase status`) and `ASK_EMBEDDINGS=ollama`, then `uv run python -m app.workers.run`.

Without `ASK_EMBEDDINGS=ollama` the worker uses fake embeddings and the matching is random.

## Tests
pgTAP `0019_f3_ask_router.test.sql`; pytest `services/ai/tests/test_ask_router.py`; Flutter `test/features/ask_router_test.dart`.

Quality check (`evals/ask_router/`, made-up data, 8 alumni, 12 questions) with `mxbai-embed-large`: right person ranked first 11 of 12, in the top 3 12 of 12. This is a small, easy set; check again with real pilot questions.

## Open
- Retention of routing records: to confirm with a lawyer.
- No notification-preference screen for the new notification types.
