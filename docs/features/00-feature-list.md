# Final feature list (as of 2026-12-12)

The project has **7 core features** (F1, F2, F3, F4, F6, F7, F10), **F11** and the **Classroom & E-Learning module** (L1 to L5). That is 9 headline features. Each one holds several inner features, listed below. Everything here is built in the repo. Features the owner cut on 2026-12-12 are not part of the project and are not listed.

Checks run at the last full run: `flutter analyze` clean, `flutter test` 529 passed, `check_layers.sh` ok. Nothing is clicked through on a real phone by an independent tester yet. Grades, submissions and attendance are student education records (to confirm with a lawyer).

## F1 Verified identity and profile autofill (8)

**Total: 59 inner features across 9 headline features** (counted as separate things a person can do; a screen with several fields is one).

1. Sign up with a BRACU email (no email confirmation step), sign in, sign out, password reset
2. Claim an alumni record and get verified (`/verify`)
3. Staff verification queue: approve or reject claims
4. Profile builder with 11 sections (personal, contact, objective, education, employment, skills, languages, projects, training, references, CV upload)
5. Resume import with autofill: upload a PDF or DOCX, a local model reads it, the person reviews and accepts each field
6. Public member profile page, shown according to the person's visibility choice
7. Privacy centre: consents (AI processing, profile visibility, analytics) and data-rights requests (copy, correct, delete, withdraw)
8. Notification bell and notification preferences (in-app)

## F2 Goal-based mentor matching (SQL, no AI) (5)

9. Set up to 3 goals (topic words, department, batch)
10. Scored mentor suggestions with a plain-language reason for each
11. Request a mentor, accept, decline, cancel, end a mentoring link
12. Alumni choose to offer mentoring: topics and maximum mentees
13. Limits enforced in SQL (3 goals, 3 mentors per student, mentor capacity)

## F3 Ask Router (4)

14. Send one question to suitable alumni, matched by a local model
15. Weekly limit per student
16. Alumni pause switch
17. Alumni inbox: one-tap accept, anonymous asker (the alumnus never sees who asked)

## F4 Opportunities and referral tracking (7)

18. Post an opportunity (job, internship and more) with automatic scam checks
19. Staff moderation queue for opportunities, plus scam keyword list and posting settings
20. Search and filter opportunities with a fit score; share link
21. My posts: edit and manage
22. Request a referral from an alumnus with a resume attached
23. Referral inbox for alumni and a status timeline for both sides
24. Placement review: staff verify outcomes that OCSAR counts

## F6 Q&A forum (4)

25. Ask a question, optionally anonymous (author hidden by design)
26. Answer, comment, vote and accept an answer
27. Report content and staff moderation
28. Search and tags

## F7 Meeting requests with time offers (3)

29. Student requests a meeting with up to 3 times that suit them
30. Both sides offer times; accept, decline or withdraw; overlap blocked
31. Reminder one hour before, in-app

## F10 Impact dashboard, events and announcements (3)

32. Events with registration and capacity
33. Announcements
34. Impact dashboard for staff (aggregates only)

## F11 Business showcase (approved) (4)

35. Directory by category
36. List up to 3 businesses, edit and hide them
37. Staff approval queue and category admin
38. Report a listing; leave-the-app notice and honest click counts

## Classroom L1: classes (4)

39. Teacher request and staff approval
40. Create a class with a join code; students join
41. Class announcements
42. Class materials

## Classroom L2: assignments, exams, grades (6)

43. Assignments with due dates, rubric and late rules
44. Student submissions (text or files)
45. Grading, published only when the teacher chooses
46. Exams with hand-entered scores
47. Gradebook and CSV export
48. Upcoming deadlines and reminders

## Classroom L3: quizzes and lessons (3)

49. Lesson modules with progress
50. Question bank (multiple choice, true/false, short answer)
51. Timed quizzes, auto-marked, with review

## Classroom L4: AI assistance (drafts only, a teacher accepts each) (4)

52. Per-class AI settings, off by default
53. Study helper for students, answers only from the class materials, with citations
54. AI quiz question drafts
55. AI grade drafts (stays off until the owner approves real-model numbers)

## Classroom L5: reports (4)

56. Attendance with a short-lived code
57. Progress report for students, teachers and a class summary
58. Staff counts with no names (small numbers hidden)
59. End of term archive

