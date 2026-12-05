# BRACU Platform: Flutter app (`apps/app`)

The mobile and web client for students, alumni and OCSAR staff. It talks to **Supabase** (login, data, files) and, later, to the **AI service** in `services/ai`. Project-wide rules are in `../../CLAUDE.md`; the phase plan is in `../../docs/build-plan.md`.

## What works today (phase P1)
- Signed-out home screen with an English / Bangla language switch.
- Create account (BRACU email only), confirm by email, sign in, sign out.
- Protected `/account` page; signed-out visitors are sent to `/sign-in`.
- Login session kept in secure storage (Keychain / Keystore; on web the browser's storage).
- No other feature screens yet (mentoring, forum, etc. come in P2 to P8).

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

- **Use `--web-port=8080`.** After someone clicks the email confirmation link, Supabase sends the browser to `http://127.0.0.1:8080` (`site_url` in `supabase/config.jsonc`).
- The app **refuses to start** if `SUPABASE_URL` or `SUPABASE_PUBLISHABLE_KEY` is missing, malformed, or looks like a secret key (`sb_secret_...`). Use the **publishable** key only; never the `service_role` or secret key.
- Confirmation emails arrive in the local inbox at http://127.0.0.1:54324 (Mailpit).
- Fake seed users (already confirmed): `student.one@example.test`, `alumna.one@example.test`, `staff.one@example.test`, password `dev-only-password`.

### Sign-up rules
- Email must end in `@g.bracu.ac.bd` or `@bracu.ac.bd` (ASSUMPTION, to confirm with OCSAR).
- Password: at least 10 characters with an upper-case letter, a lower-case letter and a digit.
- The app checks these first for friendly messages; the **database enforces them again**, so the app cannot be bypassed.

## Folder layout
```
lib/
  main.dart                  start-up: read config, init Supabase, run the app
  app.dart                   MaterialApp.router, theme, locale, localisation
  core/                      code shared by all features
    config/app_config.dart       reads and validates --dart-define values
    locale/locale_controller.dart  current language (en | bn)
    router/app_router.dart       routes and the login redirect
    supabase/                    client provider, secure session storage
    theme/app_theme.dart
    widgets/language_switch.dart
  features/
    home/views/                  signed-out / signed-in landing screen
    auth/
      views/                     sign_in_view, account_view, auth_messages
      controllers/               auth_controller, auth_validators
      models/                    SessionUser, AuthState, AuthFailure (freezed)
      repositories/              auth_repository (the only Supabase Auth caller)
  l10n/                      app_en.arb, app_bn.arb (+ generated localisation code)
test/                        mirrors lib/; helpers/ holds fakes
```
Each future feature gets its own folder with `views/`, `controllers/`, `models/`, `repositories/`.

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
6. In the database, a trigger creates the `users` row (status `pending`); confirming the email makes it `active` and records a verification.

## Languages
- English and Bangla: `lib/l10n/app_en.arb` and `app_bn.arb`. Add every new string to **both**.
- After editing an `.arb` file run `flutter gen-l10n`.
- The Bangla text is a draft and **needs review by a native speaker**.

## Generated code
`freezed` writes `*.freezed.dart` files, and they are committed. After changing a `@freezed` class run:
```
dart run build_runner build --delete-conflicting-outputs
```

## Tests and checks
```
flutter analyze
flutter test                      # 52 tests
bash ../../scripts/check_layers.sh
```
- Controller tests use `test/helpers/fake_auth_repository.dart`, so no network is needed.
- Widget tests run the whole app with a fake repository and a fake login.
- Add a test with every change; do not skip a failing test.

## Build
```
flutter build web --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_PUBLISHABLE_KEY=...
```
Android and iOS builds are not set up yet (no SDK or Mac on the dev machine). Apple Developer and Google Play accounts are listed in `../../docs/accounts-checklist.md`.

## Troubleshooting
| Problem | Cause and fix |
|---|---|
| App shows a `ConfigError` at start-up | Pass both `--dart-define` values (see above). |
| Confirmation link opens another site or "can't connect" | The app must run on port 8080: add `--web-port=8080`. |
| No email in Mailpit | Sign-up was refused (non-BRACU address or weak password), or the app is not running. |
| "Email or password is wrong" for a new account | Confirm the email first (click the link in Mailpit). |
| Text shows "ConfigError: A secret key was given" | You passed a `sb_secret_...` key. Use the publishable key. |
| `AppLocalizations` not found | Run `flutter gen-l10n`. |
