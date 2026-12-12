import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:bracu_platform/features/mentors/controllers/mentor_controllers.dart';
import 'package:bracu_platform/features/mentors/models/mentor_models.dart';
import 'package:bracu_platform/features/mentors/repositories/mentor_repository.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity_error.dart';
import 'package:bracu_platform/features/staff/repositories/staff_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_auth_repository.dart';
import '../../helpers/fake_mentor_repository.dart';
import '../../helpers/fake_staff_repository.dart';

(ProviderContainer, FakeMentorRepository) make() {
  final repo = FakeMentorRepository();
  final c = ProviderContainer(
    overrides: [mentorRepositoryProvider.overrideWithValue(repo)],
  );
  addTearDown(c.dispose);
  return (c, repo);
}

void main() {
  group('MentorsController.check', () {
    test('a goal needs 3 to 255 characters and no past date', () {
      final now = DateTime(2030, 1, 10, 15);
      expect(MentorsController.check('ab', null, now: now), [GoalIssue.text]);
      expect(MentorsController.check('abc', null, now: now), isEmpty);
      expect(MentorsController.check('a' * 256, null, now: now), [
        GoalIssue.text,
      ]);
      expect(MentorsController.check('abc', DateTime(2030, 1, 9), now: now), [
        GoalIssue.date,
      ]);
      expect(
        MentorsController.check('abc', DateTime(2030, 1, 10), now: now),
        isEmpty,
      );
    });
  });

  group('MentorsController', () {
    test('a student loads goals and suggestions for the first goal', () async {
      final (c, repo) = make();
      repo.goalList = const [Goal(id: 'g1', text: 'Backend developer')];
      repo.suggestionList = [fakeSuggestion('a1')];
      await c
          .read(mentorsControllerProvider.notifier)
          .load(asStudent: true, asMentor: false);
      final s = c.read(mentorsControllerProvider);
      expect(s.selectedGoalId, 'g1');
      expect(s.suggestions.single.mentorId, 'a1');
      expect(s.summary, isNull);
    });

    test('a mentor loads the summary and the requests sent to them', () async {
      final (c, repo) = make();
      repo.matchList = [fakeMatch('m1', myRole: 'mentor')];
      repo.summaryValue = const MentorSummary(
        mentoring: true,
        maxMentees: 2,
        accepted: 1,
      );
      await c
          .read(mentorsControllerProvider.notifier)
          .load(asStudent: false, asMentor: true);
      final s = c.read(mentorsControllerProvider);
      expect(s.received, hasLength(1));
      expect(s.summary!.spotsLeft, 1);
      expect(repo.calls.where((x) => x.startsWith('suggestions')), isEmpty);
    });

    test('a bad goal makes no call', () async {
      final (c, repo) = make();
      final n = c.read(mentorsControllerProvider.notifier);
      expect(await n.addGoal(GoalType.other, 'ab', null), isFalse);
      expect(c.read(mentorsControllerProvider).issues, [GoalIssue.text]);
      expect(repo.calls, isEmpty);
    });

    test('a saved goal is selected and its suggestions load', () async {
      final (c, repo) = make();
      repo.suggestionList = [fakeSuggestion('a1')];
      final n = c.read(mentorsControllerProvider.notifier);
      await n.load(asStudent: true, asMentor: false);
      expect(
        await n.addGoal(GoalType.softwareJob, 'Backend developer', null),
        isTrue,
      );
      final s = c.read(mentorsControllerProvider);
      expect(s.selectedGoalId, 'g1');
      expect(s.suggestions, hasLength(1));
    });

    test(
      'asking a mentor sends the selected goal and marks the card',
      () async {
        final (c, repo) = make();
        repo.goalList = const [Goal(id: 'g1', text: 'Backend developer')];
        repo.suggestionList = [fakeSuggestion('a1')];
        final n = c.read(mentorsControllerProvider.notifier);
        await n.load(asStudent: true, asMentor: false);
        expect(
          await n.ask(
            c.read(mentorsControllerProvider).suggestions.single,
            'Hi',
          ),
          isTrue,
        );
        expect(repo.calls, contains('request:a1:g1'));
        final s = c.read(mentorsControllerProvider);
        expect(s.suggestions.single.alreadyAsked, isTrue);
        expect(s.asked, hasLength(1));
      },
    );

    test('a refused request is kept as an error', () async {
      final (c, repo) = make();
      repo.goalList = const [Goal(id: 'g1', text: 'Backend developer')];
      repo.suggestionList = [fakeSuggestion('a1')];
      final n = c.read(mentorsControllerProvider.notifier);
      await n.load(asStudent: true, asMentor: false);
      repo.failNextWith = const LimitReached();
      expect(await n.ask(fakeSuggestion('a1'), ''), isFalse);
      expect(c.read(mentorsControllerProvider).error, isA<LimitReached>());
    });

    test('a mentor accepts and the list refreshes', () async {
      final (c, repo) = make();
      repo.matchList = [fakeMatch('m1', myRole: 'mentor')];
      final n = c.read(mentorsControllerProvider.notifier);
      await n.load(asStudent: false, asMentor: true);
      expect(
        await n.answer(
          c.read(mentorsControllerProvider).matches.single,
          accept: true,
        ),
        isTrue,
      );
      expect(repo.calls, contains('respond:m1:true'));
      expect(
        c.read(mentorsControllerProvider).matches.single.status,
        MatchStatus.accepted,
      );
    });

    test('a full mentor error is kept', () async {
      final (c, repo) = make();
      repo.matchList = [fakeMatch('m1', myRole: 'mentor')];
      final n = c.read(mentorsControllerProvider.notifier);
      await n.load(asStudent: false, asMentor: true);
      repo.failNextWith = const Invalid('mentor_full');
      expect(
        await n.answer(
          c.read(mentorsControllerProvider).matches.single,
          accept: true,
        ),
        isFalse,
      );
      expect(
        (c.read(mentorsControllerProvider).error as Invalid).reason,
        'mentor_full',
      );
    });

    test('withdrawing a request and ending an accepted one', () async {
      final (c, repo) = make();
      repo.matchList = [
        fakeMatch('m1'),
        fakeMatch('m2', status: MatchStatus.accepted),
      ];
      final n = c.read(mentorsControllerProvider.notifier);
      await n.load(asStudent: false, asMentor: false);
      for (final m in c.read(mentorsControllerProvider).matches) {
        expect(m.canCancel, isTrue);
        await n.cancel(m);
      }
      final done = c.read(mentorsControllerProvider).matches;
      expect(done.map((m) => m.status), [
        MatchStatus.cancelled,
        MatchStatus.ended,
      ]);
    });
  });

  group('MentorMatch rules', () {
    test('only the mentor answers a waiting request', () {
      expect(fakeMatch('a', myRole: 'mentor').canAnswer, isTrue);
      expect(fakeMatch('a').canAnswer, isFalse);
      expect(
        fakeMatch(
          'a',
          myRole: 'mentor',
          status: MatchStatus.accepted,
        ).canAnswer,
        isFalse,
      );
    });

    test(
      'a mentor cannot withdraw a waiting request, but can end an accepted one',
      () {
        expect(fakeMatch('a', myRole: 'mentor').canCancel, isFalse);
        expect(
          fakeMatch(
            'a',
            myRole: 'mentor',
            status: MatchStatus.accepted,
          ).canCancel,
          isTrue,
        );
      },
    );
  });

  group('screen', () {
    Future<FakeMentorRepository> open(
      WidgetTester t,
      FakeMentorRepository repo, {
      Set<String> roles = const {'student'},
    }) async {
      t.view.physicalSize = const Size(900, 3000);
      t.view.devicePixelRatio = 1.0;
      addTearDown(t.view.reset);
      await t.pumpWidget(
        ProviderScope(
          overrides: [
            authRepositoryProvider.overrideWithValue(
              FakeAuthRepository(
                user: const SessionUser(
                  id: 'u1',
                  email: 'a@g.bracu.ac.bd',
                  emailConfirmed: true,
                ),
              ),
            ),
            staffRepositoryProvider.overrideWithValue(
              FakeStaffRepository(roles: roles),
            ),
            mentorRepositoryProvider.overrideWithValue(repo),
          ],
          child: const App(),
        ),
      );
      await t.pumpAndSettle();
      GoRouter.of(t.element(find.byType(Scaffold).first)).go('/mentors');
      await t.pumpAndSettle();
      return repo;
    }

    testWidgets('a student without goals is asked to add one', (t) async {
      await open(t, FakeMentorRepository());
      expect(find.byKey(const Key('mnNoGoals')), findsOneWidget);
      expect(find.byKey(const Key('mnAddGoal')), findsOneWidget);
    });

    testWidgets('suggestions show the match, the reasons and an ask button', (
      t,
    ) async {
      final repo = FakeMentorRepository()
        ..goalList = const [Goal(id: 'g1', text: 'Backend developer')]
        ..suggestionList = [fakeSuggestion('a1')];
      await open(t, repo);
      expect(find.byKey(const Key('mnSuggestion-a1')), findsOneWidget);
      expect(find.text('80% match'), findsOneWidget);
      expect(find.text('Works on: backend'), findsOneWidget);
      await t.ensureVisible(find.byKey(const Key('mnAsk-a1')));
      await t.tap(find.byKey(const Key('mnAsk-a1')));
      await t.pumpAndSettle();
      await t.enterText(find.byKey(const Key('mnMessage')), 'Hello!');
      await t.tap(find.byKey(const Key('mnSend')));
      await t.pumpAndSettle();
      expect(repo.calls, contains('request:a1:g1'));
      expect(find.byKey(const Key('mnAsked-a1')), findsOneWidget);
    });

    testWidgets('the goal form shows an issue and makes no call', (t) async {
      final repo = FakeMentorRepository();
      await open(t, repo);
      await t.tap(find.byKey(const Key('mnAddGoal')));
      await t.pumpAndSettle();
      await t.enterText(find.byKey(const Key('mnGoalText')), 'ab');
      await t.tap(find.byKey(const Key('mnGoalSave')));
      await t.pumpAndSettle();
      expect(
        find.text('Describe your goal in 3 to 255 characters.'),
        findsWidgets,
      );
      expect(repo.calls, isEmpty);
    });

    testWidgets('a saved goal appears as a chip', (t) async {
      final repo = FakeMentorRepository();
      await open(t, repo);
      await t.tap(find.byKey(const Key('mnAddGoal')));
      await t.pumpAndSettle();
      await t.enterText(
        find.byKey(const Key('mnGoalText')),
        'Backend developer',
      );
      await t.tap(find.byKey(const Key('mnGoalSave')));
      await t.pumpAndSettle();
      expect(repo.calls, contains('addGoal:software_job'));
      expect(find.byKey(const Key('mnGoal-g1')), findsOneWidget);
    });

    testWidgets('a mentor sees spots and can accept a request', (t) async {
      final repo = FakeMentorRepository()
        ..matchList = [fakeMatch('m1', myRole: 'mentor')]
        ..summaryValue = const MentorSummary(
          mentoring: true,
          maxMentees: 3,
          accepted: 1,
        );
      await open(t, repo, roles: const {'alumni'});
      expect(find.text('1 of 3 mentee spots used'), findsOneWidget);
      await t.ensureVisible(find.byKey(const Key('mnAccept-m1')));
      await t.tap(find.byKey(const Key('mnAccept-m1')));
      await t.pumpAndSettle();
      expect(repo.calls, contains('respond:m1:true'));
      expect(find.byKey(const Key('mnAccept-m1')), findsNothing);
    });

    testWidgets('a mentor with mentoring off is pointed to settings', (
      t,
    ) async {
      final repo = FakeMentorRepository()..summaryValue = const MentorSummary();
      await open(t, repo, roles: const {'alumni'});
      expect(find.byKey(const Key('mnSettings')), findsOneWidget);
    });

    testWidgets('staff see that this is not for them', (t) async {
      await open(t, FakeMentorRepository(), roles: const {'ocsar_staff'});
      expect(find.byKey(const Key('mnNotForYou')), findsOneWidget);
    });
  });
}
