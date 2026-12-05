# Mailer

Sends the emails queued in `public.outbound_messages` (today: the meeting reminder, one hour before).

How it works: a scheduled database job (`pg_cron`, every minute) queues one in-app notification and one email per
person for each meeting that starts within the hour. This worker claims the queued emails
(`claim_outbound_emails`), sends them over SMTP and records the result (`mark_outbound`). A failed send goes back in
the queue and is tried up to 5 times.

Run locally (Supabase must be running; Mailpit catches the mail at http://127.0.0.1:54324):

    cd services/mailer
    DATABASE_URL=postgresql://postgres:postgres@127.0.0.1:54322/postgres python -m app

Settings are environment variables only (see `.env.example`). Tests use fakes, no network and no database:

    cd services/mailer && python -m pytest

ASSUMPTION: for real use an SMTP provider (for example Amazon SES) is still to be chosen. Sending reminder emails
to the account address may need a consent line in the privacy notice: to confirm with a lawyer.
