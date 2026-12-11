# Data Inventory

All retention periods below are **ASSUMPTION** and must be confirmed (see open-questions.md).
"Storage" = Supabase (Singapore region) unless noted. Region itself is an ASSUMPTION pending open question Q8.

Roles: **Owner** = the person the data is about. **Staff** = OCSAR staff. **Mod** = moderators. **Mentor** = the alumnus involved.

| Data item | Why we need it | Feature | Who can see it | Retention (ASSUMPTION) | Stored where |
|---|---|---|---|---|---|
| Name | Identify people | F1–F10 | Owner; others per profile_visibility consent; Staff | Life of account + 12 months | Supabase database |
| BRACU email | Verify identity, sign-in | F1 | Owner; Staff. Not shown to other users | Life of account + 12 months | Supabase auth + database |
| Batch, department | Matching, verification | F1, F2, F10 | Owner; others per profile_visibility; Staff | Life of account + 12 months | Supabase database |
| Work history | Mentor matching, profile | F1, F2, F4 | Owner; others per profile_visibility | Life of account + 12 months | Supabase database |
| Education history | Mentor matching, profile | F1, F2 | Owner; others per profile_visibility | Life of account + 12 months | Supabase database |
| Goals / interests | Mentor matching | F2, F3 | Owner; matching logic; matched mentor | Life of account + 12 months | Supabase database |
| CVs, resumes, SOPs (files) | Review feedback | F8 | Owner; assigned reviewer only. AI only with ai_processing consent | 90 days after review closes | Supabase private storage |
| Review feedback | Return advice | F8 | Owner; the reviewer | 12 months | Supabase database |
| Admission results | Help future applicants | F9 | Verified users, if admissions_sharing consent given; Staff | 3 years | Supabase database |
| Admission proofs (images/PDF) | Check results are real | F9 | Staff/verifier only. Never public | Delete 30 days after verification | Supabase private storage |
| Questions and answers | Forum, Ask Router | F3, F6 | Forum: logged-in users. Ask Router: chosen alumni. Anonymous author hidden from users and mods; see threat-model | 3 years | Supabase database |
| Anonymous-author link | Allow abuse handling | F6 | Named admin only, with logged reason | Same as the post | Supabase database (restricted table) |
| Ask Router: which question was sent to which alumni, their reply, a fit score and reason | Send a question to people who can answer it | F3 | The asker sees counts; an alumnus sees offers made to them, never who asked | Not decided (to confirm with a lawyer) | Supabase database; matching runs on a local model |
| Business listing (name, category, short description, details, link, city, optional logo) | Show a member's business in the directory | F11 | Active members, after staff approve. The owner and staff see pending and rejected ones. The owner's display name and role (student or alumnus) are shown; email and student id are not | While the listing exists (the owner can hide or delete it; deleted rows are kept 12 months, ASSUMPTION) | Supabase database; logo in a private bucket |
| Business contact email and phone (optional) | Let visitors reach the owner, only if the owner switches "show contact" on | F11 | Active members, only when show_contact is true. Staff | Same as the listing | Supabase database |
| Business reports and click counts | Handle abuse; honest visit numbers | F11 | Staff (reports). The owner sees only a count. Who clicked is not shown to anyone | 12 months | Supabase database |
| Class membership (class, person, role teacher/ta/student, joined, removed) | Decide who may see a class | Classroom L1 (planned, needs OCSAR approval) | Members of that class see names and roles of active members; no email, no student id. Staff see class rows, not content | While the class exists; kept read-only after archive; retention after archive to confirm with OCSAR and a lawyer | Supabase database |
| Class announcements and materials (text, https links, files) | Teaching | Classroom L1 | Active members (materials only once published); the teacher and ta see drafts | Same as the class | Supabase database; files in a private bucket, opened only with 1-minute signed links, only when the scan says clean |
| Join code, wrong-code tries | Let students join; stop guessing | Classroom L1 | The class teacher sees the code. Tries: no client, system only | Code: while the class exists. Tries: ASSUMPTION 30 days | Supabase database |
| Teacher request (department, note, decision) | Staff approve each teacher | Classroom L1 | The person; Staff | 12 months after the decision (ASSUMPTION) | Supabase database |
| Assignment submissions, grades, exam scores | Run a class (L2, not built). Education records, to confirm with a lawyer | Classroom L2 | The student sees their own; the class teacher sees the class; staff see counts and the grade audit trail, not submissions | To confirm with OCSAR and a lawyer | Supabase database |
| Bookings, ratings | Run office hours | F7 | The two parties; Staff (counts only) | 12 months | Supabase database |
| Referral and application status | Track opportunities | F4 | Owner; the referrer | 12 months after the posting closes | Supabase database |
| AI conversations and sources | Career assistant | F5 | Owner. Needs ai_processing consent | 90 days | Supabase database |
| Consent records (4 purposes, timestamp, version) | Prove consent; honour withdrawal | All | Owner; Staff (audit) | Life of account + 3 years | Supabase database |
| Usage and impact counts | Dashboard | F10 | Staff (aggregates only). Needs analytics consent for per-person events | Aggregates: 3 years. Per-person events: 12 months | Supabase database |
| Push tokens | Notifications | F10 | System only | Until sign-out or 90 days unused | Firebase (push only) |
| Error logs | Fix bugs | All | Developers | 30 days. No personal content logged | Sentry |
| Audit log (staff actions) | Detect misuse | All | Named admin | 12 months | Supabase database |
| Backups | Recovery | All | Admin only, encrypted | 30 days rolling | Supabase backups |
| Classroom L2: assignments, submissions, submission files, grades, exam scores | Student education records: answers, files, points, teacher feedback | Class members only; a student sees only their own, and a grade only after it is published | Retention not decided (to confirm with a lawyer) |
| Classroom L3: lesson progress, quiz attempts and answers, quiz scores | Student education records: answers, points, teacher feedback, start and submit times | Class members only; a student sees only their own, and a score only after it is published; correct answers only to the teacher | Retention not decided (to confirm with a lawyer) |
| Classroom L4: AI settings, grade drafts, quiz drafts, study questions and answers, daily usage counts | Help teachers and students; drafts only | Teacher or ta (drafts of their class); a student sees only their own study asks; no client reads usage | Retention not decided (to confirm with a lawyer). Text sent to the model has no names, emails or ids |
| Classroom L5: attendance sessions and marks (present, late, excused, absent, who set it) | Class attendance. Student education record, to confirm with a lawyer | A student sees their own marks; the class teacher and ta see the class; staff see counts only (numbers under 5 hidden). The session code is never readable by clients | Retention not decided (to confirm with a lawyer). End of term archives, deletes nothing |

Notes:
- Data sent to the language-model provider (F5, F8 AI help) leaves our database. ASSUMPTION: only with ai_processing consent, and only the minimum text needed. Provider retention terms to confirm.
- Alumni records imported from OCSAR's list: source still unknown (Q2).
