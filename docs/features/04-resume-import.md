# Feature 4: Resume upload with autofill (profile autofill, the second half of F1)

Route `/profile/resume`, opened from the "Import from resume" button at the top of `/profile`.

## What the person sees
1. Press **Choose a file** (PDF, Word `.docx`, PNG or JPG, up to 10 MB).
2. "Reading your resume…" (usually under a minute).
3. A review list: headline, links, education, work, skills. Everything is ticked, each item shows the resume line it came from ("Found: …"). Untick what is wrong.
4. **Apply selected** saves only the ticked items. Nothing is saved before this button.
5. Skills that are not in the platform's skill list are shown as a note and are **not** added.

Needs the `ai_processing` consent (Privacy page). Without it the person gets a message and a link to the privacy page.

## The pipeline, step by step
```
App                       Database                      AI service (worker)
 |  upload file to          |                              |
 |  user-files/<uid>/...    |                              |
 |  rpc request_resume_parse|                              |
 |------------------------->| checks login, consent, folder,
 |                          | file type, 5-per-day limit.   |
 |                          | creates suggestion + job      |
 |  poll profile_suggestions|                              |
 |                          |<-------- claim job ----------|
 |                          |                              | 1 download (service key, server only)
 |                          |                              | 2 text: PDF/Word direct, OCR for scans
 |                          |                              | 3 split by headings
 |                          |                              | 4 local model fills fields (JSON)
 |                          |                              | 5 validate against the text + skill list
 |                          |<-- complete_resume_parse ----|
 |  review, tick, apply     |                              |
 |  existing profile saves  |  (normal RLS rules)          |
 |  rpc decide_profile_suggestion (accepted / rejected)    |
```

## Files

### Database (`supabase/`)
| File | Job |
|---|---|
| `migrations/..._0006_resume_parse.sql` | Adds `parse_status` and `error_code` to `profile_suggestions`. Functions: `request_resume_parse` (client; checks login, consent, own folder, file type, daily limit, then queues the job), `start/complete/fail_resume_parse` (service role only). Clients can only read suggestions; write privileges are revoked. |
| `tests/0006_resume_parse.test.sql` | 17 tests: no consent, wrong folder, bad type, queued job, clients cannot write results, result cannot be replaced, other users see nothing, withdrawn consent, daily limit. |

### AI service (`services/ai/app/`)
| File | Job |
|---|---|
| `services/resume/extract.py` | Step 1. PDF text layer (pdfplumber), Word (python-docx), images and scanned pages through OCR. Size and page limits. |
| `services/resume/ocr.py` | OCR provider interface; `RapidOcrProvider` (local, optional `uv sync --extra ocr`); `NoOcr` fallback; reading-order grouping. |
| `services/resume/sections.py` | Step 2. Splits text under Education / Experience / Skills headings. |
| `services/resume/fields.py` | Step 3. Regex for LinkedIn and GitHub links (always `https://`); prompt per section; resume text goes in `<resume>` tags as data; injection-looking lines are removed first; one retry on bad JSON. |
| `services/resume/validate.py` | Step 4. Drops anything the text does not support (made-up school, degree, company), checks years, matches skills to the catalogue only, keeps the source line as evidence. |
| `services/resume/pipeline.py` | Runs steps 1 to 4. Returns suggestions only; the raw text is not kept. |
| `services/resume/errors.py` | `ResumeError(code)`. Codes never contain resume text. |
| `workers/resume_job.py` | Job handler: re-checks consent, downloads, runs the pipeline, stores the result or an error code. Never leaves a suggestion stuck. |
| `workers/run.py` | Worker process: `python -m uv run python -m app.workers.run`. |
| `workers/jobs.py` | Added `download_object` to the server-side storage client. |
| `providers/factory.py`, `config.py` | `RESUME_LLM=ollama` selects the local model (`OLLAMA_MODEL`, `OLLAMA_BASE_URL`). Default is a fake. |
| `tests/test_resume.py`, `test_resume_worker.py`, `resume_helpers.py` | 44 tests with fakes: no network, no model. |
| `tests/test_resume_live.py` | Optional live checks (`RUN_INTEGRATION=1`) against local Supabase and local Ollama. |

### Flutter app (`apps/app/lib/`)
| Layer | File | Job |
|---|---|---|
| Model | `features/resume/models/resume_models.dart` | `ResumeSuggestion` (parsed from the row), `ParseStatus`, `ResumeFailure`, `ResumePhase`, `ResumeState`. |
| Model | `features/resume/repositories/resume_repository.dart` | Uploads to the private bucket, calls `request_resume_parse`, reads the suggestion, calls `decide_profile_suggestion`. Maps database errors. |
| Controller | `features/resume/controllers/resume_controller.dart` | Picks the file, checks type and size, waits (polling), keeps the ticks, applies ticked items through the **existing profile repository**, records the decision. |
| View | `features/resume/views/resume_view.dart` | Start, progress, review list, done and error screens. |
| Shared | `core/files/file_picker_service.dart` | File dialog behind an interface, so tests need no dialog. |
| Wiring | `core/router/app_router.dart`, `features/profile/views/profile_view.dart` | Route `/profile/resume` (login required) and the button. |
| Tests | `test/features/resume/resume_test.dart`, `test/helpers/fake_resume_repository.dart`, `fake_file_picker.dart` | Models, 15 controller tests, 3 screen tests. |

## Safety rules it follows
- (a, c) RLS on; clients never write status or results, only SQL functions do.
- (d) Login and consent are checked in the database function and again in the worker.
- (e) Resume text is data: delimited, injection lines removed, output must be valid and supported by the text.
- (g) The file stays in a private bucket; the server reads it with the service key, which never reaches the app.
- Privacy: the model runs on your own machine (Ollama), logs hold codes only, never resume text. How long to keep the uploaded file is an open question for OCSAR (see `open-questions.md`, number 10).

## Run it locally
```
supabase start
ollama pull qwen2.5:7b            # one time, about 4.7 GB, free
cd services/ai
$env:RESUME_LLM="ollama"; $env:DATABASE_URL=...; $env:SUPABASE_URL=...; $env:SUPABASE_SERVICE_ROLE_KEY=...
python -m uv run python -m app.workers.run
```
Then run the app, sign in, turn on "AI processing" in Privacy, and use "Import from resume".

## Known limits
- Scans and photos need the optional OCR package (`uv sync --extra ocr`); without it they fail with a clear message.
- English resumes only for now. Quality on messy or heavily designed layouts is lower; the review step exists for that reason.
