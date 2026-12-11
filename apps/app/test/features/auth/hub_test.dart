import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/features/auth/controllers/hub_controller.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/models/hub_state.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_auth_repository.dart';

Future<void> openAccount(WidgetTester t, {double width = 1000}) async {
  t.view.physicalSize = Size(width, 5000);
  t.view.devicePixelRatio = 1.0;
  addTearDown(t.view.reset);
  await t.pumpWidget(
    ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(
            user: const SessionUser(id: 'u1', email: 'fake.student@g.bracu.ac.bd', emailConfirmed: true),
          ),
        ),
      ],
      child: const App(),
    ),
  );
  await t.pumpAndSettle();
  await t.tap(find.byKey(const Key('homeAuthButton')));
  await t.pumpAndSettle();
}

void main() {
  test('the greeting follows the time of day', () {
    expect(dayPartOf(8), DayPart.morning);
    expect(dayPartOf(14), DayPart.afternoon);
    expect(dayPartOf(21), DayPart.evening);
    expect(dayPartOf(2), DayPart.evening);
  });

  test('a search looks in every category; a tab filters', () {
    const s = HubState(category: HubCategory.career);
    expect(s.shows(tile: HubCategory.learning, title: 'My classes'), false);
    expect(s.copyWith(query: 'CLASS').shows(tile: HubCategory.learning, title: 'My classes'), true);
    expect(s.copyWith(query: 'zzz').shows(tile: HubCategory.career, title: 'Jobs'), false);
  });

  test('a star toggles on and off', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final ctl = c.read(hubControllerProvider.notifier);
    ctl.toggleFavourite('hubForum');
    expect(c.read(hubControllerProvider).favourites, {'hubForum'});
    ctl.toggleFavourite('hubForum');
    expect(c.read(hubControllerProvider).favourites, isEmpty);
  });

  testWidgets('a category tab shows only its tiles', (t) async {
    await openAccount(t);
    expect(find.byKey(const Key('hubForum')), findsOneWidget);
    await t.tap(find.byKey(const Key('hubTab-learning')));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('hubClasses')), findsOneWidget);
    expect(find.byKey(const Key('hubForum')), findsNothing);
  });

  testWidgets('searching filters, clearing brings everything back', (t) async {
    await openAccount(t);
    await t.enterText(find.byKey(const Key('hubSearch')), 'privacy');
    await t.pumpAndSettle();
    expect(find.byKey(const Key('hubPrivacy')), findsOneWidget);
    expect(find.byKey(const Key('hubForum')), findsNothing);
    await t.enterText(find.byKey(const Key('hubSearch')), 'qqqq');
    await t.pumpAndSettle();
    expect(find.byKey(const Key('hubNothing')), findsOneWidget);
    await t.tap(find.byKey(const Key('hubClear')));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('hubForum')), findsOneWidget);
  });

  testWidgets('a starred tile moves to the front', (t) async {
    await openAccount(t);
    final profile = t.getTopLeft(find.byKey(const Key('hubProfile')));
    await t.tap(find.byKey(const Key('star-hubPrivacy')));
    await t.pumpAndSettle();
    expect(t.getTopLeft(find.byKey(const Key('hubPrivacy'))), profile);
  });

  testWidgets('the next steps card is there and a phone width does not overflow', (t) async {
    await openAccount(t, width: 360);
    expect(find.byKey(const Key('nextSteps')), findsOneWidget);
    expect(t.takeException(), isNull);
  });
}
