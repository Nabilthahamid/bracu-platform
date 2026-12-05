# Feature 7: Meeting requests with time offers

Status: built and tested locally (pgTAP, Flutter, mailer). Not clicked through in a browser. Bangla text is a draft.

## How it works
1. A student picks an alumnus who offers meetings (`alumni office_hours`) and sends a request: kind, topic, optional message, up to 3 times that suit them.
2. Either person can offer more times. The other accepts, declines or ignores an offer. The person who made an offer can withdraw it.
3. Accepting a time schedules the meeting (the SQL function refuses an overlap with another meeting of either person).
4. About 1 hour before, a once-a-minute job (`send_meeting_reminders`) sends an in-app notification to both people and queues an email for each, unless that person switched email reminders off.
5. `services/mailer` sends queued emails over SMTP (Mailpit locally, port 54325). A real SMTP provider is not chosen (ASSUMPTION).

## Rules
- Only students start requests (my default; to confirm with OCSAR). Both sides offer times.
- A time must be 15 minutes to 60 days ahead, 15 to 120 minutes long.
- Status changes only through SECURITY DEFINER functions. Clients write no meeting table directly.
- Reminder emails go to the account address. Consent wording for this is to confirm with a lawyer.

## Routes and files
`/meetings`, `/meetings/new`; `apps/app/lib/features/meetings/`; migrations 0017 and 0018; `supabase/tests/0012_f7_meetings.test.sql`; `services/mailer/`.

## Last check results
`flutter analyze` no issues; `flutter test` 319 passed; `check_layers.sh` layers ok; `supabase test db` 537 passed; `check_rls.sql` 0 rows.
