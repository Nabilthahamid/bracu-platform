import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:bracu_platform/features/home/controllers/landing_controller.dart';
import 'package:bracu_platform/features/home/models/landing_models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_auth_repository.dart';

Future<void> openHome(
  WidgetTester t, {
  double width = 1000,
  FakeAuthRepository? auth,
}) async {
  t.view.physicalSize = Size(width, 6000);
  t.view.devicePixelRatio = 1.0;
  addTearDown(t.view.reset);
  await t.pumpWidget(
    ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(auth ?? FakeAuthRepository()),
      ],
      child: const App(),
    ),
  );
  await t.pumpAndSettle();
}

void main() {
  group('landing model', () {
    test('the picnic day count goes down to zero and then disappears', () {
      expect(daysToPicnic(DateTime(2027, 1, 1)), 7);
      expect(daysToPicnic(DateTime(2027, 1, 8, 23)), 0);
      expect(daysToPicnic(DateTime(2027, 1, 9)), isNull);
    });
  });

  group('LandingController', () {
    ProviderContainer make() {
      final c = ProviderContainer();
      addTearDown(c.dispose);
      c.listen(landingControllerProvider, (_, _) {});
      return c;
    }

    test('starts on alumni, first step, event closed', () {
      final s = make().read(landingControllerProvider);
      expect(s.audience, Audience.alumni);
      expect(s.openStep, 0);
      expect(s.eventOpen, false);
    });

    test('steps outside the list are ignored', () {
      final c = make();
      final n = c.read(landingControllerProvider.notifier);
      n.openStep(2);
      n.openStep(9);
      n.openStep(-1);
      expect(c.read(landingControllerProvider).openStep, 2);
    });
  });

  group('landing page', () {
    testWidgets('shows the headline, notices and news', (t) async {
      await openHome(t);
      expect(find.textContaining('connection', findRichText: true), findsWidgets);
      for (var i = 0; i < notices.length; i++) {
        expect(find.byKey(Key('notice-$i')), findsOneWidget);
      }
      for (var i = 0; i < news.length; i++) {
        expect(find.byKey(Key('news-$i')), findsOneWidget);
      }
      expect(find.byKey(const Key('landingFooter')), findsOneWidget);
    });

    testWidgets('shows no feature list, sample preview or testimonials', (t) async {
      await openHome(t);
      expect(find.byKey(const Key('feature-F1')), findsNothing);
      expect(find.byKey(const Key('appShowcase')), findsNothing);
      expect(find.text('Fake Student'), findsNothing);
      expect(find.textContaining('Testimonial'), findsNothing);
    });

    testWidgets('the student switch changes the words and the button', (t) async {
      await openHome(t);
      expect(find.text('Complete your alumni profile'), findsOneWidget);
      await t.tap(find.byKey(const Key('aud-student')));
      await t.pumpAndSettle();
      expect(find.text('Create your student account'), findsOneWidget);
      expect(find.text('Complete your alumni profile'), findsNothing);
    });

    testWidgets('event details open and close', (t) async {
      await openHome(t);
      expect(find.byKey(const Key('eventBody')), findsNothing);
      await t.tap(find.byKey(const Key('eventToggle')));
      await t.pumpAndSettle();
      expect(find.textContaining('Savar'), findsOneWidget);
      await t.tap(find.byKey(const Key('eventToggle')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('eventBody')), findsNothing);
    });

    testWidgets('tapping a journey step shows its text', (t) async {
      await openHome(t);
      await t.tap(find.byKey(const Key('step-3')));
      await t.pumpAndSettle();
      expect(find.textContaining('students coming after you'), findsOneWidget);
    });

    testWidgets('FAQ answers open on tap', (t) async {
      await openHome(t);
      expect(find.textContaining('There are no payments'), findsNothing);
      await t.tap(find.byKey(const Key('faq-2')));
      await t.pumpAndSettle();
      expect(find.textContaining('There are no payments'), findsOneWidget);
    });

    testWidgets('the menu links scroll without error', (t) async {
      await openHome(t);
      await t.tap(find.byKey(const Key('navNews')));
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
    });

    testWidgets('the main button opens the form in create mode', (t) async {
      await openHome(t);
      await t.tap(find.byKey(const Key('landingCreate')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('nameField')), findsOneWidget);
    });

    testWidgets('Sign in opens the plain sign-in form', (t) async {
      await openHome(t);
      await t.tap(find.byKey(const Key('homeAuthButton')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('emailField')), findsOneWidget);
      expect(find.byKey(const Key('nameField')), findsNothing);
    });

    testWidgets('signed-in visitors see My account and no Create button', (t) async {
      await openHome(
        t,
        auth: FakeAuthRepository(
          user: const SessionUser(id: 'u1', email: 'a@g.bracu.ac.bd', emailConfirmed: true),
        ),
      );
      expect(find.text('My account'), findsWidgets);
      expect(find.byKey(const Key('landingCreate')), findsNothing);
    });

    testWidgets('a phone-width screen shows one column without overflow', (t) async {
      await openHome(t, width: 360);
      expect(t.takeException(), isNull);
      expect(find.byKey(const Key('landingHero')), findsOneWidget);
    });
  });
}
