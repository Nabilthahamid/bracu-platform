import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_auth_repository.dart';

Future<void> openHome(WidgetTester t, {double width = 1000}) async {
  t.view.physicalSize = Size(width, 2400);
  t.view.devicePixelRatio = 1.0;
  addTearDown(t.view.reset);
  await t.pumpWidget(
    ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
      ],
      child: const App(),
    ),
  );
  await t.pumpAndSettle();
}

void main() {
  testWidgets('signed-out landing page shows the hero in English', (t) async {
    await openHome(t);
    expect(
      find.text('Your BRAC University network, in one place'),
      findsOneWidget,
    );
    expect(find.byKey(const Key('landingCreate')), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });

  testWidgets('language switch changes the page to Bangla and back', (t) async {
    await openHome(t);
    await t.ensureVisible(find.text('বাংলা'));
    await t.tap(find.text('বাংলা'));
    await t.pumpAndSettle();
    expect(
      find.text('আপনার ব্র্যাক ইউনিভার্সিটির নেটওয়ার্ক, এক জায়গায়'),
      findsOneWidget,
    );
    expect(
      find.text('Your BRAC University network, in one place'),
      findsNothing,
    );

    await t.ensureVisible(find.text('English'));
    await t.tap(find.text('English'));
    await t.pumpAndSettle();
    expect(
      find.text('Your BRAC University network, in one place'),
      findsOneWidget,
    );
  });
}
