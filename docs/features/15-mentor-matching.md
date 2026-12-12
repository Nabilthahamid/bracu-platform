# F2: Goal-based mentor matching (SQL version)

Built and approved by OCSAR (owner confirmed on 2026-12-12). Migration 0033, code in `apps/app/lib/features/mentors/`.
No AI: the ranking is a plain score computed in SQL, and every reason is shown to both sides. A later AI step
could re-rank the same candidates, as F3 does (not built; needs consent, eval numbers and OCSAR approval).

## What a person can do
- **Student:** save up to 3 active goals (type + a sentence + optional date). Pick a goal and see up to 20 alumni
  ranked for it, each with a match percentage and reasons ("Works on: backend", "Same department as you").
  Ask one alumnus with an optional message. At most 3 open or accepted mentors at a time. Withdraw a waiting
  request, or end an accepted mentoring.
- **Alumnus:** see how many mentee spots are used (`alumni_open_to.max_mentees`), see requests, accept or decline.
  A full mentor cannot accept more and is no longer suggested. Either side can end an accepted mentoring.
- **Staff:** nothing here (the page says it is for students and alumni).

## Who is suggested
Active alumni with mentoring switched on (Offers screen), profile not `private`, and below their mentee limit.

## Score (ASSUMPTION, to tune after the pilot)
`0.55 x topic words + 0.20 x same department + 0.10 x batch closeness + 0.15 x free spots`.
Topic words come from the goal sentence plus a few keywords for the goal type, matched as whole words against the
mentor's headline, topics, skills, job titles and study fields. Three matching words give the full topic score.

## Safety rules
- Both tables have RLS; clients can only read their own rows. All writes and status changes are
  `SECURITY DEFINER` functions with an empty `search_path` (`f2_*`).
- The mentor sees the student's name, goal text and message only after the student asks.
- Goals and requests are personal data (data inventory: "Goals / interests"). To confirm retention with OCSAR.
- Tests: `supabase/tests/0020_f2_mentor_matching.test.sql`, `apps/app/test/features/mentors/`.
