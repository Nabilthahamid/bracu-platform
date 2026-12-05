# Open Questions

For a lawyer or the university. Nothing here is a legal conclusion. Where the draft documents assume something, it is marked ASSUMPTION.

## Missing information (from us)
1. Who is the OCSAR contact (name and role)? The template field was left blank.
2. Where does the alumni list come from (OCSAR spreadsheet, another system)? What fields does it hold, and how current is it?

## For a lawyer
3. How does Bangladesh's Personal Data Protection Ordinance 2025 apply to this app, to the university as owner, and to a student team as builder? Who is the "controller" and who is the "processor"? To confirm with a lawyer.
4. Is consent the right basis for each purpose (ai_processing, admissions_sharing, profile_visibility, analytics)? Are four separate consents enough, or required in a particular form?
5. May OCSAR's alumni data be imported and used for this app, and on what basis? Do alumni need to be told or asked first?
6. Do any of our data items count as sensitive (admission proofs, CVs, ID-like documents)? What extra rules apply?
7. Are there rules for sending personal data to an AI provider located abroad?
8. May data be stored outside Bangladesh (Supabase Singapore)? Are there transfer conditions?
9. Who must own the accounts and the app-store listings (a person or the university) so the project survives the student team?
10. Are the retention periods in data-inventory.md (all ASSUMPTION) acceptable? Any legal minimum or maximum?
11. What is required if there is a data breach (who to notify, how fast)?
12. How should the notice and consents work for minors, if any users are under 18?

## For the university / OCSAR
13. What does OCSAR's own data or alumni-contact policy say? Is there one?
14. How should we treat people who graduated long ago and never agreed to be contacted? Do we contact them at all, or only those who sign up themselves?
15. Does the university need to approve the pilot (ethics or IT review) and the use of BRAC's name and logo?
16. Who handles a deletion or access request from a user, and in how many days?
17. After the pilot: who runs, funds and moderates the app?

18. Which email domains count as BRACU? The app currently accepts `@g.bracu.ac.bd` (students) and `@bracu.ac.bd` (staff): ASSUMPTION. How do alumni who no longer use a BRACU address sign up (claim link sent to the personal email in OCSAR's list)?
19. When a person asks us to delete their account, what exactly must be removed (auth login, profile, posts, files)? The app keeps a `users` row separate from the login, so deletion needs its own procedure.
