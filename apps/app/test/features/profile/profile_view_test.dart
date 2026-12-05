import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:bracu_platform/features/profile/repositories/profile_repository.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_auth_repository.dart';
import '../../helpers/fake_profile_repository.dart';

Future<FakeProfileRepository> openProfile(
  WidgetTester t, {
  bool signedIn = true,
}) async {
  // A tall screen so the lazy ListView builds every section.
  t.view.physicalSize = const Size(900, 4000);
  t.view.devicePixelRatio = 1.0;
  addTearDown(t.view.reset);
  final repo = FakeProfileRepository();
  final auth = FakeAuthRepository(
    user: signedIn
        ? const SessionUser(
            id: 'u1',
            email: 'a@g.bracu.ac.bd',
            emailConfirmed: true,
          )
        : null,
  );
  await t.pumpWidget(
    ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(auth),
        profileRepositoryProvider.overrideWithValue(repo),
      ],
      child: const App(),
    ),
  );
  await t.pumpAndSettle();
  return repo;
}

Future<void> goToProfile(WidgetTester t) async {
  await t.tap(find.byKey(const Key('homeAuthButton')));
  await t.pumpAndSettle();
  await t.tap(find.byKey(const Key('hubProfile')));
  await t.pumpAndSettle();
}

void main() {
  testWidgets(
    'hub opens the profile and a saved headline reaches the repository',
    (t) async {
      final repo = await openProfile(t);
      await goToProfile(t);
      await t.enterText(
        find.byKey(const Key('headlineField')),
        'Fake engineer',
      );
      await t.ensureVisible(find.byKey(const Key('saveProfileButton')));
      await t.tap(find.byKey(const Key('saveProfileButton')));
      await t.pumpAndSettle();
      expect(repo.lastSaved?.headline, 'Fake engineer');
      expect(find.byKey(const Key('profileSaved')), findsOneWidget);
    },
  );

  testWidgets('a bad link shows a translated error and saves nothing', (
    t,
  ) async {
    final repo = await openProfile(t);
    await goToProfile(t);
    await t.enterText(
      find.byKey(const Key('linkedinField')),
      'http://not-secure.example',
    );
    await t.ensureVisible(find.byKey(const Key('saveProfileButton')));
    await t.tap(find.byKey(const Key('saveProfileButton')));
    await t.pumpAndSettle();
    expect(find.text('Links must start with https://'), findsOneWidget);
    expect(repo.calls, isEmpty);
  });

  testWidgets('adding education through the dialog', (t) async {
    final repo = await openProfile(t);
    await goToProfile(t);
    await t.ensureVisible(find.byKey(const Key('addEducation')));
    await t.tap(find.byKey(const Key('addEducation')));
    await t.pumpAndSettle();
    await t.enterText(
      find.byKey(const Key('eduInstitution')),
      'Fake University',
    );
    await t.tap(find.byKey(const Key('eduSave')));
    await t.pumpAndSettle();
    expect(repo.calls, contains('addEducation:Fake University'));
    expect(find.text('Fake University'), findsOneWidget);
  });

  testWidgets('adding a skill from the catalogue', (t) async {
    final repo = await openProfile(t);
    await goToProfile(t);
    await t.ensureVisible(find.byKey(const Key('skillPicker')));
    await t.tap(find.byKey(const Key('skillPicker')));
    await t.pumpAndSettle();
    await t.tap(find.text('Python').last);
    await t.pumpAndSettle();
    await t.tap(find.byKey(const Key('addSkillButton')));
    await t.pumpAndSettle();
    expect(repo.calls, contains('addSkill:s1:3'));
  });

  testWidgets('the profile page needs a login', (t) async {
    await openProfile(t, signedIn: false);
    expect(find.byKey(const Key('headlineField')), findsNothing);
  });
}
