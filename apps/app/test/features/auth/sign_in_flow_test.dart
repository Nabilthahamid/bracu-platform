import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_auth_repository.dart';

Future<FakeAuthRepository> pump(
  WidgetTester t, {
  FakeAuthRepository? repo,
}) async {
  final fake = repo ?? FakeAuthRepository();
  await t.pumpWidget(
    ProviderScope(
      overrides: [authRepositoryProvider.overrideWithValue(fake)],
      child: const App(),
    ),
  );
  await t.pumpAndSettle();
  return fake;
}

void main() {
  testWidgets('home -> sign in -> account -> sign out', (t) async {
    final repo = await pump(t);
    await t.tap(find.byKey(const Key('homeAuthButton')));
    await t.pumpAndSettle();

    await t.enterText(find.byKey(const Key('emailField')), 'a@g.bracu.ac.bd');
    await t.enterText(find.byKey(const Key('passwordField')), 'Abcdefgh12');
    await t.tap(find.byKey(const Key('submitButton')));
    await t.pumpAndSettle();

    expect(find.byKey(const Key('signedInAs')), findsOneWidget);
    expect(find.textContaining('a@g.bracu.ac.bd'), findsOneWidget);
    expect(repo.calls, ['signIn:a@g.bracu.ac.bd']);

    await t.scrollUntilVisible(find.byKey(const Key('signOutButton')), 300);
    await t.tap(find.byKey(const Key('signOutButton')));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('signedInAs')), findsNothing);
    // The account page is protected, so a signed-out person is sent to sign-in.
    expect(find.byKey(const Key('emailField')), findsOneWidget);
    expect(repo.calls.last, 'signOut');
  });

  testWidgets('wrong password shows a translated error and stays on the form', (
    t,
  ) async {
    final repo = FakeAuthRepository()
      ..failNextWith = AuthFailure.invalidCredentials;
    await pump(t, repo: repo);
    await t.tap(find.byKey(const Key('homeAuthButton')));
    await t.pumpAndSettle();
    await t.enterText(find.byKey(const Key('emailField')), 'a@g.bracu.ac.bd');
    await t.enterText(find.byKey(const Key('passwordField')), 'whatever');
    await t.tap(find.byKey(const Key('submitButton')));
    await t.pumpAndSettle();
    expect(find.text('Email or password is wrong.'), findsOneWidget);

    await t.ensureVisible(find.text('বাংলা'));
    await t.tap(find.text('বাংলা'));
    await t.pumpAndSettle();
    expect(find.text('ইমেইল বা পাসওয়ার্ড ভুল।'), findsOneWidget);
  });

  testWidgets('create account: non-BRACU email is refused on the form', (
    t,
  ) async {
    final repo = await pump(t);
    await t.tap(find.byKey(const Key('homeAuthButton')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const Key('toggleModeButton')));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('nameField')), findsOneWidget);

    await t.enterText(find.byKey(const Key('nameField')), 'Fake Name');
    await t.enterText(find.byKey(const Key('emailField')), 'a@gmail.com');
    await t.enterText(find.byKey(const Key('passwordField')), 'Abcdefgh12');
    await t.tap(find.byKey(const Key('submitButton')));
    await t.pumpAndSettle();
    expect(find.textContaining('@g.bracu.ac.bd'), findsWidgets);
    expect(repo.calls, isEmpty);
  });

  testWidgets('create account success shows the check-your-email notice', (
    t,
  ) async {
    final repo = await pump(t);
    await t.tap(find.byKey(const Key('homeAuthButton')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const Key('toggleModeButton')));
    await t.pumpAndSettle();
    await t.enterText(find.byKey(const Key('nameField')), 'Fake Name');
    await t.enterText(find.byKey(const Key('emailField')), 'a@g.bracu.ac.bd');
    await t.enterText(find.byKey(const Key('passwordField')), 'Abcdefgh12');
    await t.tap(find.byKey(const Key('submitButton')));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('authNotice')), findsOneWidget);
    expect(repo.calls, ['signUp:a@g.bracu.ac.bd:Fake Name']);
  });

  testWidgets('an existing session opens straight on the account page', (
    t,
  ) async {
    final repo = FakeAuthRepository(
      user: const SessionUser(
        id: 'u9',
        email: 'old@g.bracu.ac.bd',
        emailConfirmed: true,
      ),
    );
    await pump(t, repo: repo);
    expect(find.byKey(const Key('homeAuthButton')), findsOneWidget);
    await t.tap(find.byKey(const Key('homeAuthButton')));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('signedInAs')), findsOneWidget);
  });

  testWidgets(
    'forgot password sends a reset link and shows the neutral notice',
    (t) async {
      final repo = await pump(t);
      await t.tap(find.byKey(const Key('homeAuthButton')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('forgotButton')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('passwordField')), findsNothing);
      await t.enterText(find.byKey(const Key('emailField')), 'a@g.bracu.ac.bd');
      await t.tap(find.byKey(const Key('submitButton')));
      await t.pumpAndSettle();
      expect(repo.calls, contains('reset:a@g.bracu.ac.bd'));
      expect(find.byKey(const Key('authNotice')), findsOneWidget);
      await t.tap(find.byKey(const Key('backToSignIn')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('passwordField')), findsOneWidget);
    },
  );

  testWidgets('a reset link opens the new-password screen', (t) async {
    final repo = await pump(
      t,
      repo: FakeAuthRepository(
        user: const SessionUser(
          id: 'u1',
          email: 'a@g.bracu.ac.bd',
          emailConfirmed: true,
        ),
      ),
    );
    repo.triggerRecovery();
    await t.pumpAndSettle();
    expect(find.byKey(const Key('newPasswordField')), findsOneWidget);
    await t.enterText(find.byKey(const Key('newPasswordField')), 'short');
    await t.tap(find.byKey(const Key('updatePasswordButton')));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('authError')), findsOneWidget);
    expect(repo.calls, isNot(contains('updatePassword')));
    await t.enterText(find.byKey(const Key('newPasswordField')), 'Abcdefgh12');
    await t.tap(find.byKey(const Key('updatePasswordButton')));
    await t.pumpAndSettle();
    expect(repo.calls, contains('updatePassword'));
    expect(find.byKey(const Key('resetDone')), findsOneWidget);
  });
}
