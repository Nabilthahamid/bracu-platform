# Build Plan: BRACU Alumni & Student Platform (8 phases)

Use this file to see **where the project is** and **what comes next**. Tick the boxes as work finishes. Sizes (S/M/L) are an ASSUMPTION, not a promise.

Legend: `[x]` done and checked · `[~]` partly done · `[ ]` not started · **BLOCKED** needs a decision or an outside party.

---

## 1. Current state (as of 2026-12-05)

| Phase | Name | Status |
|---|---|---|
| P0 | Preparation (documents, accounts, approvals) | `[~]` documents done; approvals and accounts pending |
| **P1** | **Foundation and sign-in** | **`[x]` mostly done** (see open items) |
| P2 | Identity and profiles (rest of F1) | `[ ]` |
| P3 | Mentoring, booking, business showcase (F2 basic, F7, F11) | `[ ]` |
| P4 | Community and opportunities (F6, F4, alumni search, events) | `[ ]` |
| — | **PILOT GATE: decide what people really use** | `[ ]` |
| P5 | AI plumbing and career assistant (F5) | CUT 2026-12-12 (AI core stays in `services/ai`, unused) |
| P6 | AI matching and routing (F2 smart, F3) | `[ ]` |
| P7 | Document review and admissions (F8, F9) | CUT 2026-12-12 |
| P8 | Impact dashboard, hardening, release (F10, launch) | `[ ]` |

**Numbers today:** 16 of 60 database tables built (the DBML has 60; the brief said 58). pgTAP 53 passing · AI service 55 unit + 5 integration tests · Flutter 52 tests. 11 git commits, pushed to https://github.com/Nabilthahamid/bracu-platform (private).

**What works now:** run the app, create an account with a BRACU email, confirm by email, sign in and out (English only; the Bangla UI was removed). The AI service answers questions from approved sources with citations, after a login check and a consent check (tested with a fake model; real Bedrock never called).

**Open items from P1:** GitHub workflows have not run yet; password reset not built; Android and iOS not tried (no Android SDK; iOS needs a Mac); gitleaks not run; Bangla text needs a native speaker; CI for the Supabase job untested on GitHub.

**Biggest blockers (need OCSAR or a lawyer):** see `docs/open-questions.md` (19 questions). Most important: how the Personal Data Protection Ordinance 2025 applies, where the alumni list comes from, whether data may go to a foreign AI provider.

---

## 2. Rules for every phase (from `CLAUDE.md`)

- Plan first, wait for approval, small commits (one per step).
- Every new table: RLS on in the **same** migration, a policy, and a pgTAP test. `scripts/check_rls.sql` must return 0 rows.
- Status changes only through `SECURITY DEFINER` SQL functions with a fixed `search_path`.
- AI calls only through `services/ai`, after login + consent (`ai_processing`) check. Retrieved text is data, not instructions.
- Anonymous content only through views/functions that drop the author id. Private files only through short-lived signed links.
- Layers in the app: View → Controller → Repository → Supabase. `scripts/check_layers.sh` enforces it.
- Fake data only. Never commit a secret. Run the checks and report real output before saying "done".

**Standard checks (run at the end of every phase):**
```
supabase db reset && supabase test db && supabase db lint
docker exec -i supabase_db_bracu-platform psql -U postgres -d postgres < scripts/check_rls.sql   # 0 rows
cd services/ai && uv run pytest && uv run ruff check .
cd apps/app && flutter analyze && flutter test && cd ../.. && bash scripts/check_layers.sh
```

---

## P0: Preparation (mostly not code)

**Goal:** OCSAR agrees to the scope, the data and the pilot, and the accounts exist.

- [x] Six documents written: `scope.md`, `data-inventory.md`, `privacy-notice-en.md`, `privacy-notice-bn.md`, `threat-model.md`, `accounts-checklist.md`, `open-questions.md`.
- [ ] OCSAR contact named. Alumni list source named (open questions 1, 2).
- [ ] OCSAR answers the decisions checklist in `scope.md` (scope, data source, who verifies alumni, who moderates, "active user", "placement", pilot group).
- [ ] Lawyer reviews `open-questions.md` (questions 3 to 12). **BLOCKED** until a lawyer is found.
- [ ] Native Bangla speaker reviews `privacy-notice-bn.md` and the app's Bangla text.
- [ ] Interview about 10 students and 10 alumni (does a directory alone get used?). Keep notes without real names in the repo.
- [ ] Accounts with two-step login: GitHub (done), Supabase dev/staging/prod (Singapore), Firebase (push only), Sentry, language-model provider (AWS Bedrock), Apple Developer, Google Play.
- [ ] OCSAR's **written** approval before any real alumni data is imported.

**Done when:** a signed (or emailed) approval from OCSAR exists and the accounts checklist is ticked.

---

## P1: Foundation and sign-in  (DONE, open items above)

**Goal:** a safe skeleton that later phases build on.

- [x] `CLAUDE.md`, repo layout, `.gitignore`, `.env.example`, license placeholder.
- [x] Flutter app: Riverpod, go_router, supabase_flutter, freezed, secure session storage, English only (Bangla UI removed), fails loudly without `--dart-define` values.
- [x] Migration 0001: users, roles, user_roles, verifications, alumni_import_batches, alumni_records, schools, departments, devices, consents, data_subject_requests, profiles, files, audit_logs, with RLS, policies, helper functions, append-only audit log.
- [x] Migration 0002: knowledge_sources, knowledge_chunks (pgvector, 1024 dims), staff-only approval function, `match_chunks()`.
- [x] Migration 0003: only BRACU emails can sign up, `users` row created, email confirmation activates the account and records a verification.
- [x] AI service: FastAPI, Bedrock + LangChain, LangGraph assistant flow, RAG ingest/retrieve, injection screen, login check (ES256), consent check, daily limit, Postgres stores. Unit and integration tests.
- [x] Flutter sign-in, sign-up, account page, route guard, sign out.
- [x] Four GitHub workflows written (Flutter, AI, Supabase, gitleaks).
- [~] **Still to do:** see the open items in section 1. Do these at the start of P2.

**Done when:** all standard checks pass **and** the four GitHub workflows are green on a pull request.

---

## P2: Identity and profiles (finish F1)  — size L

**Goal:** a real person can prove who they are and fill in their profile.

**Tables (10):** profile_suggestions, skills, user_skills, companies, education_entries, work_entries, notifications, notification_preferences, outbound_messages, jobs.

**Server rules**
- [ ] Alumni import function (staff only) writes `alumni_import_batches` and `alumni_records` with a hashed, expiring claim token.
- [ ] `claim_alumni_record(token)` function: links the record to the user, sets `is_alumni`, adds the `alumni` role, writes an audit log row. Alumni with a personal email use this instead of the BRACU-email path.
- [ ] Manual verification queue: staff approve/reject through a function (audit-logged).
- [ ] Role grants only through an admin function (audit-logged).
- [ ] Storage buckets are private; upload registers a `files` row; files served only by signed links; allowed types pdf/docx/png/jpg and a size limit.
- [ ] Data-subject requests (access, correct, erase, withdraw consent) and the account-deletion procedure (open question 19).
- [ ] Postgres job queue (`jobs`, `FOR UPDATE SKIP LOCKED`) and a worker in `services/ai/app/workers`.
- [ ] Notifications and Firebase push registration (`devices`).

**App screens:** profile view/edit, skills, education and work entries, avatar upload, verification status, claim-your-record, consent settings (4 purposes: ai_processing, admissions_sharing, profile_visibility, analytics), privacy settings and "ask for my data / delete", password reset, staff verification queue.

**Tests:** pgTAP for every new table and function (A cannot read B; staff-only; status only via functions); widget and controller tests for each screen.

**Status (2026-12-05):** database and server rules are done and tested (127 pgTAP tests). App screens built: profile, skills/education/work, consent settings, data requests, verification status and claim-your-record, and resume import with autofill (`docs/features/`). Not built: staff verification queue screen (dropped by the user for now; the SQL function exists), password reset screens, avatar upload, Firebase push, interactive landing page.

**Done when:** a fake alumnus can claim a record, a fake student can be verified by hand, profiles obey the visibility setting, and the standard checks pass.

---

## P3: Mentoring, booking, business showcase  — size L

**Goal:** a student can find a mentor and book a slot. Matching here is simple filtering, not AI.

**Tables (8):** user_goals, alumni_open_to, mentor_matches, availability_slots, bookings, calendar_connections, business_categories, business_listings.

**Server rules**
- [ ] `book_slot(slot_id)` function: one transaction, no double booking, time-zone safe (store UTC). Status changes (confirmed, completed, cancelled, no_show) only through functions.
- [ ] Mentor mentee cap and pause switch enforced in SQL.
- [ ] `.ics` file for calendar (no Google/Outlook sync in v1).
- [ ] Business listings: member submits, staff approve; each card says "listed by a member, not verified by OCSAR"; outside links show a "you are leaving the app" notice. No payments, no ordering, no chat.
- [ ] One-tap accept/decline for alumni from an email or push notification.

**App screens:** goals, mentor list with filters (department, batch, company, city, skill), mentor profile, availability editor, booking and "my bookings", business showcase and listing form, staff approval queue.

**Done when:** two fake users can complete a booking from request to completed, with RLS tests proving nobody else can see or change it.

---

## P4: Community and opportunities  — size L

**Goal:** the app has things to read and do every week. Ends with the **pilot**.

**Tables (13):** tags, questions, question_tags, answers, votes, comments, opportunities, referral_requests, referral_status_history, content_reports, events, event_registrations, announcements.

**Server rules**
- [ ] Forum: public/private questions; accepted answer via function; **anonymous posts expose no author id** (view/function), with admin lookup logged.
- [ ] Moderation: report button, moderator queue, status via functions, ban process.
- [ ] Rate limits against spam; weekly limit on questions.
- [ ] Opportunities: only verified alumni post, staff approve first posts, rule-based scam flags (asks for money, personal documents), take-down.
- [ ] Referral tracking: status changes only through a function that writes `referral_status_history`.
- [ ] **Alumni search:** by name, batch, department, company, city, skill; only people whose visibility allows it; login required; rate-limited; no export.
- [ ] Events (registration, `.ics`) and announcements filtered by batch, department, city.

**App screens:** forum list/detail/ask/answer, report, opportunities list/detail/post, referral tracker, alumni search, events, announcements, moderator screens.

### PILOT GATE (after P4)
- [ ] OCSAR written approval, privacy notices finalised, lawyer answers received.
- [ ] Staging project live; alumni list imported only to staging/production with approval.
- [ ] 50 to 100 people invited; seed the forum with real pilot questions.
- [ ] Agree what success means with OCSAR (for example requests answered, sessions completed).
- [ ] Review after a set period. **Build P5 to P8 only for what people actually use.** F5 (career assistant) is cuttable.

---

## P5: AI plumbing and career assistant (F5)  — size M

**Goal:** turn the existing AI core into a real, safe feature on approved sources.

**Tables (5):** assistant_conversations, assistant_messages, message_citations, message_feedback, ai_usage_logs.

- [ ] Choose model and region (AWS Bedrock, model access enabled). **Costs money**: set a monthly budget alert first.
- [ ] Daily limit stored in `ai_usage_logs` (replaces the in-memory limiter).
- [ ] Admin screen: add knowledge sources, approve/retire (uses `set_knowledge_source_approval`), re-index.
- [ ] Assistant chat screen with citations and a thumbs up/down. Show "answers come only from approved OCSAR sources".
- [ ] Evals in `evals/`: question set, retrieval hit-rate, injection-resistance, refusal when no source.
- [ ] Bangla questions: test retrieval quality; choose embeddings/model accordingly.
- [ ] Retention for conversations (ASSUMPTION 90 days) and a delete job.

**Done when:** evals meet the targets you set, injection tests pass, and a user without `ai_processing` consent gets no AI call (test proves the model is never invoked).

---

## P6: AI matching and routing (F2 smart, F3)  — size L

**Tables (3):** question_routes, opportunity_matches, scam_checks.

- [ ] Profile embeddings (only with `ai_processing` consent; `profiles.embedding`), skill extraction, mentor ranking.
- [ ] **Ask Router (F3):** question → suitable alumni, weekly limit per student, pause for alumni, one-tap accept, expiry. Route status via functions.
- [ ] Opportunity ranking and AI scam check on posts (a flag helps a moderator; it never auto-publishes).
- [ ] Duplicate-question detection.
- [ ] Every AI step logged in `ai_usage_logs`; every AI call checks consent.

**Done when:** matching beats the simple filter on your evals, and no AI path works without consent.

---

## P7: Document review and admissions (F8, F9)  — size M

**Tables (3):** document_reviews, admission_results, admission_proofs.

- [ ] F8: upload resume/CV/SOP (private file), human reviewer assigned, feedback returned. AI pre-check optional and consent-gated. Review status via functions.
- [ ] F9: student submits result + proof; staff verify; proof deleted after verification (ASSUMPTION 30 days); results shown only if `admissions_sharing` consent is on.
- [ ] Proofs in a private bucket, signed links only, every staff view logged.
- Removed: virus scanning of uploads (owner's decision, 2026-12-11).

**Done when:** pgTAP proves proofs and documents are readable only by the owner and the assigned person.

---

## P8: Impact dashboard, hardening, release (F10, launch)  — size L

**Tables (2):** metrics_snapshots, placements.

- [ ] Dashboard with OCSAR's written definitions of "active user" and "placement"; aggregates only; per-person events only with `analytics` consent.
- [ ] Security review (`/security-review`), threat-model walk-through, restore test of backups, key rotation, access review.
- [ ] Load and abuse tests; Sentry; no personal content in logs.
- [ ] Staging then production: apply migrations to staging first, test, then production. Nobody edits tables in the dashboard.
- [ ] App store release (Apple, Google Play); store listing under the right owner (open question 9).
- [ ] Handover: who runs, funds and moderates the app after the pilot (open question 17); runbook; final privacy notices.

**Done when:** OCSAR signs off, the lawyer's points are resolved, and production backups restore successfully.

---

## 3. Table map (60 tables)

| Built (16) | P2 (10) | P3 (8) | P4 (13) | P5 (5) | P6 (3) | P7 (3) | P8 (2) |
|---|---|---|---|---|---|---|---|
| users, roles, user_roles, verifications, alumni_import_batches, alumni_records, schools, departments, devices, consents, data_subject_requests, profiles, files, audit_logs, knowledge_sources, knowledge_chunks | profile_suggestions, skills, user_skills, companies, education_entries, work_entries, notifications, notification_preferences, outbound_messages, jobs | user_goals, alumni_open_to, mentor_matches, availability_slots, bookings, calendar_connections, business_categories, business_listings | tags, questions, question_tags, answers, votes, comments, opportunities, referral_requests, referral_status_history, content_reports, events, event_registrations, announcements | assistant_conversations, assistant_messages, message_citations, message_feedback, ai_usage_logs | question_routes, opportunity_matches, scam_checks | document_reviews, admission_results, admission_proofs | metrics_snapshots, placements |

## 4. Feature map

| Feature | Built in |
|---|---|
| F1 Verified identity and profiles | P1 (sign-in) + P2 |
| F2 Mentor matching | P3 (filters) + P6 (smart) |
| F3 Ask Router | P6 |
| F4 Opportunities and referrals | P4 (+ ranking in P6) |
| F5 Career assistant | P5 |
| F6 Q&A forum | P4 |
| F7 Office hours and mock interviews | P3 |
| F8 Resume, SOP, CV review | P7 |
| F9 Admission results | P7 |
| F10 Dashboard, events, announcements | P4 (events, announcements) + P8 (dashboard) |
| F11 Business showcase (needs OCSAR approval) | P3 |
| Alumni search | P4 |

## 5. How to trace progress

- Tick boxes in this file when a step is finished and its checks pass.
- `git log --oneline` shows each step (one commit per step).
- Run the standard checks (section 2) any time; the numbers should only go up.
- Unanswered questions: `docs/open-questions.md`. Run instructions: `README.md`. Rules for Claude sessions: `CLAUDE.md`.
- Start every new session by telling Claude: "Read CLAUDE.md and docs/build-plan.md, then continue with the next unchecked step of the current phase, and show a short plan first."


---

## Classroom & E-Learning module (L1 to L5), needs OCSAR approval (to confirm with OCSAR)

A second product inside the app. Migrations start at 0022. Code in `apps/app/lib/features/classroom/`. One branch per phase; each phase ends with the standard checks and a report.

| Phase | Goal | Status |
|---|---|---|
| L1 | Classes, join code, announcements, materials, teacher approval | `[x]` built, awaiting OCSAR approval |
| L2 | Assignments, exams, grades, reminders, gradebook | `[x]` built, awaiting OCSAR approval |
| L3 | Quizzes and lessons | `[x]` built, awaiting OCSAR approval |
| L4 | AI drafts for grading and quiz questions (teacher accepts) | `[x]` built, awaiting OCSAR approval |
| L5 | Reports, attendance, calendar, export, archive | `[x]` built, awaiting OCSAR approval |

Name note: F10 already owns `public.announcements`; the class table is `class_announcements`.
