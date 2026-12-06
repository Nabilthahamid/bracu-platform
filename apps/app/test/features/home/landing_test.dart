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
    test('there are ten features and F1, F4 and F6 are live', () {
      expect(features, hasLength(10));
      expect(features.where((f) => f.live).map((f) => f.code), ['F1', 'F4', 'F6']);
      expect(features.map((f) => f.number), [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
    });

    test('everyone sees all ten; each role sees a subset', () {
      expect(featuresFor(Audience.all), hasLength(10));
      for (final a in [Audience.student, Audience.alumni, Audience.staff]) {
        final list = featuresFor(a);
        expect(list, isNotEmpty);
        expect(list.length, lessThan(10));
        expect(list.every((f) => f.audiences.contains(a)), isTrue);
      }
      expect(featuresFor(Audience.staff).map((f) => f.number), contains(10));
      expect(
        featuresFor(Audience.student).map((f) => f.number),
        isNot(contains(10)),
      );
    });
  });

  group('LandingController', () {
    ProviderContainer make() {
      final c = ProviderContainer();
      addTearDown(c.dispose);
      c.listen(landingControllerProvider, (_, _) {});
      return c;
    }

    test('starts on Everyone with nothing open', () {
      final s = make().read(landingControllerProvider);
      expect(s.audience, Audience.all);
      expect(s.openFeature, isNull);
    });

    test('a card opens, switches and closes', () {
      final c = make();
      final n = c.read(landingControllerProvider.notifier);
      n.toggleFeature(2);
      expect(c.read(landingControllerProvider).openFeature, 2);
      n.toggleFeature(3);
      expect(c.read(landingControllerProvider).openFeature, 3);
      n.toggleFeature(3);
      expect(c.read(landingControllerProvider).openFeature, isNull);
    });

    test('changing role closes a card that is no longer shown', () {
      final c = make();
      final n = c.read(landingControllerProvider.notifier);
      n.toggleFeature(2); // F2 is not for staff
      n.pickAudience(Audience.staff);
      expect(c.read(landingControllerProvider).openFeature, isNull);
      n.toggleFeature(10);
      n.pickAudience(Audience.all);
      expect(c.read(landingControllerProvider).openFeature, 10); // still shown
    });
  });

  group('landing page', () {
    testWidgets('shows ten cards with the right status chips', (t) async {
      await openHome(t);
      for (var n = 1; n <= 10; n++) {
        expect(find.byKey(Key('feature-F$n')), findsOneWidget, reason: 'F$n');
      }
      expect(
        find.descendant(
          of: find.byKey(const Key('status-F1')),
          matching: find.text('Available now'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const Key('status-F2')),
          matching: find.text('Coming soon'),
        ),
        findsOneWidget,
      );
    });

    testWidgets(
      'tapping a card opens its description, tapping again closes it',
      (t) async {
        await openHome(t);
        expect(find.byKey(const Key('detail-F3')), findsNothing);
        await t.tap(find.byKey(const Key('feature-F3')));
        await t.pumpAndSettle();
        expect(find.byKey(const Key('detail-F3')), findsOneWidget);
        expect(find.textContaining('right alumni'), findsOneWidget);
        await t.tap(find.byKey(const Key('feature-F3')));
        await t.pumpAndSettle();
        expect(find.byKey(const Key('detail-F3')), findsNothing);
      },
    );

    testWidgets('picking Staff shows its description and only its cards', (
      t,
    ) async {
      await openHome(t);
      await t.tap(find.byKey(const Key('aud-staff')));
      await t.pumpAndSettle();
      expect(find.textContaining('Verify alumni'), findsOneWidget);
      expect(find.byKey(const Key('feature-F10')), findsOneWidget);
      expect(find.byKey(const Key('feature-F2')), findsNothing);

      await t.tap(find.byKey(const Key('aud-all')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('feature-F2')), findsOneWidget);
    });

    testWidgets('FAQ answers open on tap', (t) async {
      await openHome(t);
      expect(find.textContaining('There are no payments'), findsNothing);
      await t.tap(find.byKey(const Key('faq-2')));
      await t.pumpAndSettle();
      expect(find.textContaining('There are no payments'), findsOneWidget);
    });

    testWidgets('Create account opens the form in create mode', (t) async {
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

    testWidgets('Explore features scrolls without error', (t) async {
      await openHome(t);
      await t.tap(find.byKey(const Key('landingExplore')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('feature-F1')), findsOneWidget);
    });

    testWidgets('signed-in visitors see My account and no Create button', (
      t,
    ) async {
      await openHome(
        t,
        auth: FakeAuthRepository(
          user: const SessionUser(
            id: 'u1',
            email: 'a@g.bracu.ac.bd',
            emailConfirmed: true,
          ),
        ),
      );
      expect(find.text('My account'), findsWidgets);
      expect(find.byKey(const Key('landingCreate')), findsNothing);
    });

    testWidgets('a phone-width screen shows one column without overflow', (
      t,
    ) async {
      await openHome(t, width: 360);
      expect(t.takeException(), isNull);
      expect(find.byKey(const Key('feature-F1')), findsOneWidget);
    });

    testWidgets('the footer and trust note are there', (t) async {
      await openHome(t);
      expect(find.byKey(const Key('landingFooter')), findsOneWidget);
      expect(find.text('Your data, your choice'), findsOneWidget);
    });
  });
}
