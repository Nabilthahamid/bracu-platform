# Feature 2: Privacy and consents + data requests

Route `/privacy` (login required). Opened from the tile `hubPrivacy` on the account hub.

## What the person can do
- Switch four consents on or off, each separate: `ai_processing`, `admissions_sharing`, `profile_visibility`, `analytics`. All start off.
- Send a data-rights request: copy of my data, correct, delete, or withdraw consent. See the status of past requests.

## How the parts connect
```
PrivacyView  ->  PrivacyController  ->  SupabasePrivacyRepository  ->  tables consents, data_subject_requests
(switches, form)  (optimistic update,     (the only Supabase caller)     (RLS: own rows only)
                   rollback, trimming)
```

## Files
| Layer | File | Job |
|---|---|---|
| Model | `features/privacy/models/privacy_models.dart` | `ConsentPurpose`, `RequestKind` (with DB strings), `DataRequest`, `PrivacyState`, `policyVersion = 'draft-0'` (ASSUMPTION until OCSAR and a lawyer approve the notice). |
| Model | `features/privacy/repositories/privacy_repository.dart` | `latestConsents` (newest answer per purpose), `setConsent` (inserts a new row, never edits: an append-only ledger), `myRequests`, `createRequest`. |
| Controller | `features/privacy/controllers/privacy_controller.dart` | `load`, `setConsent` (shows the change at once, rolls back if refused), `sendRequest` (trims the detail, empty becomes null). |
| View | `features/privacy/views/privacy_view.dart` | Four switches, request form, request history. |
| Shared | `core/errors.dart`, `core/widgets/failure_text.dart` | Error mapping and translated error text. |
| Wiring | `core/router/app_router.dart`, `features/auth/views/account_view.dart` | `/privacy` route (protected) and the hub tile. |
| Strings | `l10n/app_en.arb`, `app_bn.arb` | English and Bangla text. |
| Tests | `test/features/privacy/privacy_test.dart`, `test/helpers/fake_privacy_repository.dart` | 7 controller tests, 2 screen tests. |

## Why it matters for the rest of the app
The AI service checks the `ai_processing` consent before any AI call (safety rule d). The resume autofill will use this switch.

## Where the rules live
Reading and writing only your own consent and request rows is enforced by Row Level Security in the database. Staff handle requests through the SQL function `handle_data_request` (Feature 4 area), never by editing rows.
