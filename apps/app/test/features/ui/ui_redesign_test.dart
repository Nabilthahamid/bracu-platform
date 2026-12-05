import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/core/router/app_shell.dart';
import 'package:bracu_platform/core/widgets/brand_widgets.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_auth_repository.dart';

Future<void> open(
  WidgetTester t, {
  double width = 1000,
  bool signedIn = false,
}) async {
  t.view.physicalSize = Size(width, 2600);
  t.view.devicePixelRatio = 1.0;
  addTearDown(t.view.reset);
  final repo = FakeAuthRepository(
    user: signedIn
        ? const SessionUser(
            id: 'u1',
            email: 'fake.student@g.bracu.ac.bd',
            emailConfirmed: true,
          )
        : null,
  );
  await t.pumpWidget(
    ProviderScope(
      overrides: [authRepositoryProvider.overrideWithValue(repo)],
      child: const App(),
    ),
  );
  await t.pumpAndSettle();
  if (signedIn) {
    await t.tap(find.byKey(const Key('homeAuthButton')));
    await t.pumpAndSettle();
  }
}

void main() {
  group('landing page', () {
    testWidgets('the app preview switches when a tab is tapped', (t) async {
      await open(t);
      expect(find.byKey(const Key('appShowcase')), findsOneWidget);
      expect(find.text('Junior backend developer'), findsOneWidget);
      await t.tap(find.byKey(const Key('showTab-1')));
      await t.pumpAndSettle(const Duration(seconds: 1));
      expect(find.text('Your referral request'), findsOneWidget);
      await t.tap(find.byKey(const Key('showTab-2')));
      await t.pumpAndSettle(const Duration(seconds: 1));
      expect(
        find.text('How do I prepare for a software internship interview?'),
        findsOneWidget,
      );
      expect(find.text('Sample data, not real people'), findsOneWidget);
    });

    testWidgets('the dark mode button switches the theme and back', (t) async {
      await open(t);
      Brightness now() =>
          Theme.of(t.element(find.byType(Scaffold).first)).brightness;
      expect(now(), Brightness.light);
      await t.tap(find.byKey(const Key('themeToggle')));
      await t.pumpAndSettle();
      expect(now(), Brightness.dark);
      await t.tap(find.byKey(const Key('themeToggle')));
      await t.pumpAndSettle();
      expect(now(), Brightness.light);
    });

    testWidgets('a phone width shows no overflow', (t) async {
      await open(t, width: 360);
      expect(t.takeException(), isNull);
    });
  });

  group('sign-in form', () {
    testWidgets('the eye button shows and hides the password', (t) async {
      await open(t);
      await t.tap(find.byKey(const Key('homeAuthButton')));
      await t.pumpAndSettle();
      bool hidden() => t
          .widget<TextField>(find.byKey(const Key('passwordField')))
          .obscureText;
      expect(hidden(), isTrue);
      await t.tap(find.byKey(const Key('togglePassword')));
      await t.pump();
      expect(hidden(), isFalse);
    });
  });

  group('signed-in frame and dashboard', () {
    testWidgets('a wide screen has the side rail', (t) async {
      await open(t, signedIn: true);
      expect(find.byKey(const Key('sideRail')), findsOneWidget);
      expect(find.byKey(const Key('bottomNav')), findsNothing);
    });

    testWidgets('a phone has the bottom bar and no overflow', (t) async {
      await open(t, width: 400, signedIn: true);
      expect(find.byKey(const Key('bottomNav')), findsOneWidget);
      expect(find.byKey(const Key('sideRail')), findsNothing);
      expect(t.takeException(), isNull);
    });

    testWidgets(
      'the dashboard greets the person and has a tile for every feature',
      (t) async {
        await open(t, signedIn: true);
        expect(find.byKey(const Key('dashGreeting')), findsOneWidget);
        expect(find.text('Welcome back, fake.student'), findsOneWidget);
        for (final k in [
          'hubProfile',
          'hubOpportunities',
          'hubForum',
          'hubMyReferrals',
          'hubReferralInbox',
          'hubVerify',
          'hubPrivacy',
        ]) {
          expect(find.byKey(Key(k)), findsOneWidget, reason: k);
        }
        expect(find.byType(ScoreRing), findsOneWidget);
      },
    );

    test('each page lights the right destination', () {
      expect(AppShell.indexFor('/account'), 0);
      expect(AppShell.indexFor('/privacy'), 0);
      expect(AppShell.indexFor('/opportunities/abc'), 1);
      expect(AppShell.indexFor('/forum/ask'), 2);
      expect(AppShell.indexFor('/referrals/inbox'), 3);
      expect(AppShell.indexFor('/profile/edit/skills'), 4);
      expect(AppShell.indexFor('/members/u1'), 4);
    });
  });
}
