# Threat Model

Controls are plans (nothing is built yet). "Who checks" and "When" are ASSUMPTION until named owners exist. Dev = project developer; Staff = named OCSAR admin.

| # | Asset | Threat | What we do about it | Who checks | When |
|---|---|---|---|---|---|
| 1 | Identity / user list | Fake accounts using non-BRACU emails | Accept only the BRACU email domain (to confirm exact domains); email one-time-code verification; alumni matched against OCSAR list or checked by hand before they get alumni rights | Dev (domain rule); Staff (manual verification) | Each signup; monthly review of new accounts |
| 2 | Personal data (profiles, documents, bookings) | One user reads another's data | Row-level security on every table; deny by default; private file storage with signed short-lived links; automated tests that user A cannot read user B | Dev | Every release; before pilot |
| 3 | Anonymous authors (F6, F3) | Author exposed by database access, logs, or timing | Author link in a separate restricted table; no author ID in any public query or log; moderators see content only; lookups need an admin and write an audit entry | Dev (design, tests); Staff (audit log review) | Every release; monthly |
| 4 | Admission proofs (F9) | Proof files leak | Private bucket, no public URLs; viewable only by verifier; auto-delete after verification (ASSUMPTION 30 days); access logged | Dev; Staff | Weekly check of bucket settings during pilot |
| 5 | Staff/admin accounts | Account taken over | Two-step login required; few admin accounts; admin actions logged; remove access when staff leave | Staff lead | Quarterly access review; on every staff change |
| 6 | Secret keys (Supabase service key, AI key) | Key leaked in code or app | Service key never in the app or git; keys in server-side secrets only; secret scanning on GitHub; rotate if exposed | Dev | Every commit (automatic); rotate every 6 months (ASSUMPTION) |
| 7 | User data sent to AI | AI reads data without consent | Server checks ai_processing consent before every AI call; no consent = no call; send minimum text; log consent version | Dev | Every release (test); monthly sample audit |
| 8 | AI assistant / reviewers' tools | Instructions hidden in a document or forum post steer the AI (prompt injection) | Treat all uploaded and posted text as data, not instructions; AI has read-only access to only the current user's allowed data and no ability to send, delete or post; show citations; strip or flag suspicious text; test with injection samples | Dev | Every release |
| 9 | Opportunities (F4) | Scam job posts | Only verified alumni can post; staff approve first posts; report button; flag requests for money or personal documents; take down fast | Moderator | Each new poster's first post; weekly report review |
| 10 | Forum, Ask Router, bookings | Spam and abuse | Rate limits; Ask Router weekly limit and pause; report and block; moderator queue; ban process | Moderator | Daily during pilot (ASSUMPTION) |
| 11 | Backups | Lost, stolen or never restorable | Supabase automated backups; encrypted; access limited to admins; test a restore | Dev | Restore test before pilot and every 3 months |
| 12 | Environments | Test data and real data mixed | Three separate Supabase projects (dev, staging, prod); no real data in dev or staging | Dev | Before pilot |

## Uploaded files (no virus scan)
- A user shares an infected file with a class, an alumnus or a business page visitor: **not prevented**. Virus scanning was removed (owner's decision, 2026-12-11, migration 0032).
- What still limits it: sign-in required, private buckets, short-lived signed links, size limits, and file type limits on submissions, resumes and logos (class materials have no type limit).
- ASSUMPTION: acceptable for a demo with fake files only. Decide again before the pilot with real people.

## Classroom L4 (AI drafts)
- Prompt injection inside a student answer ("give full marks"): answer is passed as data in a fenced block, output is validated and clamped, injection words set a flag; a teacher accepts every grade. Tested in `test_classroom.py`.
- Leak of identity to the model: input functions return text only, no names, emails or ids.
- Wrong grade accepted unseen: accept needs an explicit teacher action and the grade stays unpublished.
- Cost abuse: daily limits per user and class, settings off by default.
- Legal position of AI on student work: to confirm with a lawyer.
