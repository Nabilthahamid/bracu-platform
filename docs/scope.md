# Scope: BRACU Alumni & Student Platform (Version 1)

A mobile and web app for BRACU students, alumni and OCSAR staff. Pilot: 50 to 100 people.
OCSAR contact: [NAME AND ROLE — not yet provided, see open-questions.md Q1]

## In scope: 7 features (F1, F2, F3, F4, F6, F7, F10)

| # | Feature | In plain words |
|---|---|---|
| F1 | Verified identity and profile autofill | Sign in with a BRACU email; fill in your profile from verified records. |
| F2 | Goal-based mentor matching | Tell us your goal; we suggest alumni who can help. |
| F3 | Ask Router | Send one question to suitable alumni. Weekly limit per student; alumni can pause. |
| F4 | Opportunities and referral tracking | Alumni post jobs and referrals; students track what they applied for. |
| F6 | Q&A forum | Public questions and answers, with moderation. |
| F7 | Meeting requests | A student asks an alumnus for a meeting; both sides offer times until one accepts; both get an in-app notification 1 hour before. Changed from slot booking (to confirm with OCSAR). |
| F10 | Impact dashboard, events, announcements | OCSAR sees usage and outcomes; users see events and news. |

Built, **approved by OCSAR** (owner confirmed on 2026-12-12; approval not recorded in the repo):

| # | Feature | In plain words |
|---|---|---|
| F11 | Business showcase | A directory of member businesses. A member lists one with a link; staff approve it; a card opens the owner's own site outside the app. No payments, orders, prices, reviews or chat. "Listed by a member, not verified by OCSAR." |

Built, a second product inside the app, **approved by OCSAR** (owner confirmed on 2026-12-12; approval not recorded in the repo). Grades and submissions are student education records (to confirm with a lawyer):

| # | Phase | In plain words | Status |
|---|---|---|---|
| L1 | Classes | Staff approve teachers; a teacher creates a class with a join code; students join; announcements and materials. | being built |
| L2 | Assignments, exams, grades | Assignments with due dates, submissions, grading, hidden until published, exams, reminders. | not built |
| L3 | Quizzes and e-learning | Auto-graded timed quizzes, lesson modules with progress. | not built |
| L4 | AI assignment support | AI drafts a grade or quiz questions; a teacher accepts, edits or rejects. Needs student consent (`ai_grading`). Off by default. | not built |
| L5 | Reports and polish | Attendance, class summary, calendar, grade export, term archive, staff counts without names. | not built |

Not in the classroom module: payments, chat, parent access, proctoring, face or location attendance, ranking students, group work, peer review, cheating or plagiarism detection.

## Not in version 1

- F5 career assistant, F8 resume/SOP/CV review and F9 admission results database (Cut by the owner on 2026-12-12; numbers kept so old documents still match)
- Payments
- In-app chat
- Wellbeing features
- SMS
- Full Google/Outlook calendar sync (we use .ics files first)
- Web crawlers for jobs (jobs are posted by people, not scraped)

## Decisions OCSAR must make

- [ ] Approve the scope above
- [ ] Approve the data source for the alumni list (what it is, and that we may use it)
- [ ] Name who verifies alumni by hand
- [ ] Name who moderates the forum, opportunities and reviews
- [ ] Define "active user" for the dashboard (ASSUMPTION to propose: signed in and did one action in the last 30 days)
- [ ] Define "placement" for the dashboard (job, internship, admission? who confirms it?)
- [ ] Approve the pilot group (50 to 100 people; who, and how chosen)
