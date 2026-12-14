# BRACU Platform: Flutter app (`apps/app`)

The mobile and web client for students, alumni and OCSAR staff. It talks to **Supabase** (login, data, files) and, through it and the worker in `services/ai`, to the AI features. Setup of the whole project, the feature list and check results are in the [root README](../../README.md). Project-wide rules are in `../../CLAUDE.md`.

## Requirements
- Flutter stable (3.50 used; Dart 3.14). Check with `flutter --version`.
- A running local Supabase (`supabase start` from the repo root, Docker Desktop on).
- Android needs the Android SDK; iOS needs a Mac with Xcode. Chrome works on any machine.

## Run it
From the repo root, start the backend once: `supabase start` and `supabase db reset`. Then:

```powershell
cd apps\app
flutter pub get
flutter gen-l10n
flutter run -d chrome --web-port=8080 `
  --dart-define=SUPABASE_URL=http://127.0.0.1:54321 `
  --dart-define=SUPABASE_PUBLISHABLE_KEY=<publishable key from `supabase status`>
```

- **Use `--web-port=8080`.** It is the `site_url` in `supabase/config.jsonc`, so password-reset links come back to it.
- The app **refuses to start** if `SUPABASE_URL` or `SUPABASE_PUBLISHABLE_KEY` is missing, malformed, or looks like a secret key (`sb_secret_...`). Use the **publishable** key only; never the `service_role` or secret key.
- There is no email confirmation: a new account is signed in at once. Password-reset emails arrive in the local inbox at http://127.0.0.1:54324 (Mailpit).
- Fake seed users: `student.one@example.test`, `student.two@example.test`, `alumna.one@example.test`, `staff.one@example.test`, password `dev-only-password`.

### Sign-up rules
- Email must end in `@g.bracu.ac.bd` or `@bracu.ac.bd` (ASSUMPTION, to confirm with OCSAR).
- Password: at least 10 characters with an upper-case letter, a lower-case letter and a digit.
- The app checks these first for friendly messages; the **database enforces them again**, so the app cannot be bypassed.

## Folder layout
```
lib/
  main.dart        start-up: read config, init Supabase, run the app
  app.dart         MaterialApp.router, theme, localisation
  core/            shared code: config, router, supabase, theme, widgets, files, links, share, errors
  features/        one folder per feature, each with views/, controllers/, models/, repositories/
    auth, verification, privacy, profile, resume, staff
    mentors, ask_router, opportunities, referrals, offers
    forum, meetings, events, business, classroom, notifications, home
  l10n/            app_en.arb (+ generated localisation code)
test/              mirrors lib/; helpers/ holds fakes
```

## Architecture rules (checked by `scripts/check_layers.sh`)
Dependencies point one way: **View → Controller → Repository → Supabase / AI service**.

1. A **View** (widgets) imports its controller and shared widgets only. Never a repository, never `supabase_flutter`.
2. A **Controller** (a Riverpod `Notifier`) holds state, checks input and calls repositories. Never a widget or `BuildContext`.
3. Only a **Repository** calls Supabase or the AI service. It returns models or throws typed errors (`AuthFailureException`).
4. **Models** are immutable (`freezed`): data, parsing, simple getters.
5. Rules that must not be bypassed (who can read what, status changes) live in the **database** (RLS, SQL functions), not in the app. App checks only give friendlier messages.

## How sign-in works
1. `SignInView` calls `AuthController.signIn / signUp`.
2. The controller validates input (`auth_validators.dart`), then calls `AuthRepository`.
3. `SupabaseAuthRepository` calls Supabase Auth and turns any error into an `AuthFailure` (`mapAuthError`).
4. The controller puts the result in `AuthState` (`user`, `busy`, `failure`, `notice`). The view shows a translated message for each `AuthFailure`.
5. `app_router.dart` watches the signed-in user and redirects: `/account` needs a login; `/sign-in` skips ahead if you are already signed in.
6. In the database, a trigger creates the `users` row, active at once (no email confirmation).

## Languages
- English only: `lib/l10n/app_en.arb`. Bangla was removed from the app on request.
- After editing an `.arb` file run `flutter gen-l10n`.

## Generated code
`freezed` writes `*.freezed.dart` files, and they are committed. After changing a `@freezed` class run:
```
dart run build_runner build --delete-conflicting-outputs
```

## Tests and checks
```
flutter analyze
flutter test
bash ../../scripts/check_layers.sh
```
- Tests use fake repositories (`test/helpers/`), so no network is needed.
- Optional layout checks (`PHONE_WIDTH`, `TEST_SIZE`, `LAYOUT_CHECK`) are described in the [root README](../../README.md).
- Add a test with every change; do not skip a failing test.

## Build
```
flutter build web --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_PUBLISHABLE_KEY=...
flutter build apk --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_PUBLISHABLE_KEY=...
```
A release Android build needs an HTTPS Supabase URL, because plain http is not allowed. iOS needs a Mac.

## Troubleshooting
| Problem | Cause and fix |
|---|---|
| App shows a `ConfigError` at start-up | Pass both `--dart-define` values (see above). |
| Password-reset link "can't connect" | The app must run on port 8080: add `--web-port=8080`. |
| Sign-up is refused | The address is not a BRACU address, or the password is too weak. |
| Text shows "ConfigError: A secret key was given" | You passed a `sb_secret_...` key. Use the publishable key. |
| `AppLocalizations` not found | Run `flutter gen-l10n`. |
