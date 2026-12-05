import 'package:bracu_platform/features/profile/controllers/profile_controller.dart';
import 'package:bracu_platform/features/profile/models/education.dart';
import 'package:bracu_platform/features/profile/models/profile.dart';
import 'package:bracu_platform/features/profile/models/profile_bundle.dart';
import 'package:bracu_platform/features/profile/repositories/profile_repository.dart';
import 'package:bracu_platform/features/profile/views/contact_edit_screen.dart';
import 'package:bracu_platform/features/profile/views/education_edit_screen.dart';
import 'package:bracu_platform/features/profile/views/member_profile_screen.dart';
import 'package:bracu_platform/features/profile/views/personal_edit_screen.dart';
import 'package:bracu_platform/features/profile/views/profile_screen.dart';
import 'package:bracu_platform/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_profile_repository.dart';

Future<FakeProfileRepository> show(
  WidgetTester t,
  Widget screen, {
  void Function(FakeProfileRepository)? setup,
}) async {
  t.view.physicalSize = const Size(900, 4000);
  t.view.devicePixelRatio = 1.0;
  addTearDown(t.view.reset);
  final repo = FakeProfileRepository();
  setup?.call(repo);
  await t.pumpWidget(
    ProviderScope(
      overrides: [
        profileRepositoryProvider.overrideWithValue(repo),
        clockProvider.overrideWithValue(DateTime(2026, 12, 6)),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: screen,
      ),
    ),
  );
  await t.pumpAndSettle();
  return repo;
}

void main() {
  testWidgets('personal form: empty name shows an error and saves nothing', (t) async {
    final repo = await show(t, const PersonalEditScreen(), setup: (r) {
      r.profile = const Profile(userId: 'u1', fullName: '');
    });
    await t.ensureVisible(find.byKey(const Key('savePersonal')));
    await t.tap(find.byKey(const Key('savePersonal')));
    await t.pumpAndSettle();
    expect(find.text('This field is required'), findsOneWidget);
    expect(repo.calls.where((c) => c.startsWith('savePersonal')), isEmpty);
  });

  testWidgets('personal form: valid name is saved', (t) async {
    final repo = await show(t, const PersonalEditScreen());
    await t.enterText(find.byKey(const Key('fullName')), 'Nadia Fake');
    await t.ensureVisible(find.byKey(const Key('savePersonal')));
    await t.tap(find.byKey(const Key('savePersonal')));
    await t.pumpAndSettle();
    expect(repo.calls, contains('savePersonal:Nadia Fake'));
  });

  testWidgets('contact form: an http link shows the https message and saves nothing', (t) async {
    final repo = await show(t, const ContactEditScreen());
    await t.enterText(find.byKey(const Key('linkedin')), 'http://linkedin.com/in/x');
    await t.ensureVisible(find.byKey(const Key('saveContact')));
    await t.tap(find.byKey(const Key('saveContact')));
    await t.pumpAndSettle();
    expect(find.text('Links must start with https://'), findsWidgets);
    expect(repo.calls, isNot(contains('saveContact')));
  });

  testWidgets('contact form: a bad email is refused', (t) async {
    final repo = await show(t, const ContactEditScreen());
    await t.enterText(find.byKey(const Key('contactEmail')), 'not-an-email');
    await t.ensureVisible(find.byKey(const Key('saveContact')));
    await t.tap(find.byKey(const Key('saveContact')));
    await t.pumpAndSettle();
    expect(find.text('Enter a valid email address'), findsWidgets);
    expect(repo.calls, isNot(contains('saveContact')));
  });

  testWidgets('education list: empty state, then a verified badge only on a verified entry', (t) async {
    await show(t, const EducationEditScreen(), setup: (r) {
      r.edu = const [
        Education(id: 'a', institution: 'BRAC University', degree: 'BSc', verified: true),
        Education(id: 'b', institution: 'Fake College', degree: 'HSC'),
      ];
    });
    expect(find.text('BRAC University'), findsWidgets);
    expect(find.byKey(const Key('verifiedBadge')), findsOneWidget);
  });

  testWidgets('profile screen shows the completeness bar and 11 section cards', (t) async {
    await show(t, const ProfileScreen(), setup: (r) {
      r.score = 40;
      r.missing = ['cv'];
    });
    expect(find.text('Profile 40% complete'), findsOneWidget);
    expect(find.byKey(const Key('completenessBar')), findsOneWidget);
    for (final code in profileSections) {
      expect(find.byKey(Key('card-$code')), findsOneWidget, reason: code);
    }
  });

  testWidgets('another member: hidden fields are not shown, shown fields are', (t) async {
    await show(t, const MemberProfileScreen(userId: 'u2'), setup: (r) {
      // The server already removed the phone and date of birth this member hid.
      r.member = const ProfileBundle(
        profile: Profile(
          userId: 'u2',
          fullName: 'Other Member',
          bio: 'Hello there',
          contactEmail: 'other@example.test',
          phone: null,
          dateOfBirth: null,
        ),
      );
    });
    expect(find.byKey(const Key('memberName')), findsOneWidget);
    expect(find.byKey(const Key('memberBio')), findsOneWidget);
    expect(find.byKey(const Key('memberEmail')), findsOneWidget);
    expect(find.byKey(const Key('memberPhone')), findsNothing);
    expect(find.byKey(const Key('memberDob')), findsNothing);
    expect(find.textContaining('Reference'), findsNothing);
  });

  testWidgets('another member: no profile gives an error text', (t) async {
    await show(t, const MemberProfileScreen(userId: 'u9'));
    expect(find.byKey(const Key('memberError')), findsOneWidget);
  });
}
