# Classroom L4: AI support (drafts only)

Status: built on branch `feature-l4-ai`, approved by OCSAR (owner confirmed on 2026-12-12). Migration 0028.

## Rules
- AI writes **drafts**. A teacher or ta accepts each one. Nothing is auto-published; an accepted grade goes through `grade_submission` and stays unpublished.
- Everything is **off per class** until the teacher switches it on (`class_ai_settings`).
- Consent: teacher features (grade drafts, quiz drafts) need the teacher's `ai_grading` consent; student study help needs the student's `ai_processing` consent. CLAUDE.md rule d names `ai_processing`; `ai_grading` is a new purpose for staff-side use of student work. Whether student consent is also needed for AI on student work: to confirm with a lawyer.
- Names, emails and student ids are never sent to the model. Submission text is not logged.
- Text from students and materials is data, never instructions. Suspected injection sets the flag `possible_injection`, shown to the teacher.
- Daily limits per user per class: grade 100, quiz 20, study 20 (`ai_usage`).
- File-only submissions are not drafted in v1.

## Flow
SQL `request_*` function (login, role, class setting, consent, limit) -> queued row + job -> worker in `services/ai` reads minimal input via a service_role-only `*_input` function -> writes the result with `complete_*` / `fail_*`. The app has no HTTP client for AI.

## Functions and callers
| Function | Caller |
|---|---|
| `set_class_ai_settings`, `my_ai_usage` | class teacher (usage: any member, own rows) |
| `request_ai_grade`, `accept_ai_grade`, `reject_ai_grade` | teacher or ta |
| `request_ai_quiz`, `approve_ai_question`, `reject_ai_quiz` | teacher or ta; approving adds one question to the bank only |
| `ask_class_ai` | student members, study setting on |
| `ai_*_input`, `start/complete/fail_ai_*` | service_role only (worker) |

## Study help
Keyword retrieval over published materials and lessons of that class only. It answers only with citations and refuses with a fixed text when nothing matches.

Grade and quiz drafts can use the local model with `DRAFTS_LLM=ollama` (JSON output; `scripts/run_resume_worker.ps1` sets it). To use a local model for the study helper, start the worker with `STUDY_LLM=ollama` (model from `OLLAMA_MODEL`). This changes the study helper only; grade and quiz drafts still follow `AI_PROVIDER`. With the default fake model every answer is "I could not find this", because the fake reply has no citation.

## Tests
pgTAP `0017_l4_ai.test.sql`; pytest `services/ai/tests/test_classroom.py` (fakes, injection cases); Flutter `test/features/classroom/ai_test.dart`.

## Evals
`evals/classroom/` has 30 fake answers (4 injection). The runner works with a fake model only; the numbers mean nothing until it is run with a real model. **Grade drafts must stay off until the owner approves real-model numbers.**

## Open
- Student consent for AI on student work, and retention of drafts: to confirm with a lawyer.
- The app is English only now (Bangla UI removed), so no native reader is needed.
