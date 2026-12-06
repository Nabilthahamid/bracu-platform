import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:bracu_platform/features/meetings/controllers/meeting_controllers.dart';
import 'package:bracu_platform/features/meetings/models/meeting_models.dart';
import 'package:bracu_platform/features/meetings/repositories/meetings_repository.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity_error.dart';
import 'package:bracu_platform/features/staff/repositories/staff_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_auth_repository.dart';
import '../../helpers/fake_meetings_repository.dart';
import '../../helpers/fake_staff_repository.dart';

(ProviderContainer, FakeMeetingsRepository) make() {
  final repo = FakeMeetingsRepository();
  final c = ProviderContainer(
    overrides: [meetingsRepositoryProvider.overrideWithValue(repo)],
  );
  addTearDown(c.dispose);
  return (c, repo);
}

TimeOffer soon([int days = 2]) =>
    TimeOffer(startsAt: DateTime.now().add(Duration(days: days)));

void main() {
  group('timeLooksValid', () {
    final now = DateTime(2030, 1, 1, 12);
    test('15 minutes to 60 days, 15 to 120 minutes long', () {
      TimeOffer at(Duration d, {int len = 30}) =>
          TimeOffer(startsAt: now.add(d), durationMin: len);
      expect(timeLooksValid(at(const Duration(minutes: 14)), now), isFalse);
      expect(timeLooksValid(at(const Duration(minutes: 15)), now), isTrue);
      expect(timeLooksValid(at(const Duration(days: 60)), now), isTrue);
      expect(timeLooksValid(at(const Duration(days: 61)), now), isFalse);
      expect(
        timeLooksValid(at(const Duration(days: 1), len: 10), now),
        isFalse,
      );
      expect(
        timeLooksValid(at(const Duration(days: 1), len: 121), now),
        isFalse,
      );
    });
  });

  group('MeetingListController', () {
    test('accept schedules and refreshes', () async {
      final (c, repo) = make();
      final m = fakeMeeting('m1', offers: [fakeOffer('o1')]);
      repo.items = [m];
      final n = c.read(meetingListControllerProvider.notifier);
      await n.load();
      expect(await n.accept(m, 'o1'), isTrue);
      expect(repo.calls, contains('accept:o1'));
      expect(
        c.read(meetingListControllerProvider).items.single.status,
        MeetingStatus.scheduled,
      );
    });

    test('a refused move is kept as an error', () async {
      final (c, repo) = make();
      final m = fakeMeeting('m1', offers: [fakeOffer('o1')]);
      repo.items = [m];
      final n = c.read(meetingListControllerProvider.notifier);
      await n.load();
      repo.failNextWith = const Invalid('overlap');
      expect(await n.accept(m, 'o1'), isFalse);
      expect(
        (c.read(meetingListControllerProvider).error as Invalid).reason,
        'overlap',
      );
    });

    test('a counter-offer in the past makes no call', () async {
      final (c, repo) = make();
      final m = fakeMeeting('m1');
      repo.items = [m];
      final n = c.read(meetingListControllerProvider.notifier);
      await n.load();
      expect(await n.propose(m, soon(-1)), isFalse);
      expect(repo.calls.where((x) => x.startsWith('propose')), isEmpty);
      expect(await n.propose(m, soon()), isTrue);
      expect(repo.calls, contains('propose:m1'));
    });

    test('decline refreshes the list', () async {
      final (c, repo) = make();
      final m = fakeMeeting('m1', myRole: 'alumni');
      repo.items = [m];
      final n = c.read(meetingListControllerProvider.notifier);
      await n.load();
      await n.decline(m);
      expect(
        c.read(meetingListControllerProvider).items.single.status,
        MeetingStatus.declined,
      );
    });
  });

  group('MeetingRequestController', () {
    test('one candidate is preselected', () async {
      final (c, _) = make();
      await c.read(meetingRequestControllerProvider.notifier).load();
      expect(c.read(meetingRequestControllerProvider).draft.alumniId, 'a1');
    });

    test('a short topic and a past time are refused, no call', () async {
      final (c, repo) = make();
      final n = c.read(meetingRequestControllerProvider.notifier);
      await n.load();
      n.edit((d) => d.copyWith(topic: 'hi'));
      n.addTime(soon(-1));
      expect(await n.submit(), isFalse);
      expect(
        c.read(meetingRequestControllerProvider).issues,
        containsAll([MeetingIssue.topic, MeetingIssue.time]),
      );
      expect(repo.calls, isEmpty);
    });

    test('at most 3 times', () async {
      final (c, _) = make();
      final n = c.read(meetingRequestControllerProvider.notifier);
      for (var i = 1; i <= 4; i++) {
        n.addTime(soon(i));
      }
      expect(
        c.read(meetingRequestControllerProvider).draft.times,
        hasLength(3),
      );
      expect(c.read(meetingRequestControllerProvider).issues, [
        MeetingIssue.tooManyTimes,
      ]);
    });

    test('a good request is sent', () async {
      final (c, repo) = make();
      final n = c.read(meetingRequestControllerProvider.notifier);
      await n.load();
      n.edit((d) => d.copyWith(topic: 'Backend career advice'));
      n.addTime(soon());
      expect(await n.submit(), isTrue);
      expect(repo.calls, ['request:a1']);
      expect(repo.lastDraft!.times, hasLength(1));
      expect(c.read(meetingRequestControllerProvider).submitted, isTrue);
    });
  });

  group('screens', () {
    Future<FakeMeetingsRepository> open(
      WidgetTester t,
      String go,
      FakeMeetingsRepository repo,
    ) async {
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
              FakeStaffRepository(roles: const {'student'}),
            ),
            meetingsRepositoryProvider.overrideWithValue(repo),
          ],
          child: const App(),
        ),
      );
      await t.pumpAndSettle();
      GoRouter.of(t.element(find.byType(Scaffold).first)).go(go);
      await t.pumpAndSettle();
      return repo;
    }

    testWidgets('the list shows an offer and accepting schedules it', (
      t,
    ) async {
      final repo = FakeMeetingsRepository()
        ..items = [
          fakeMeeting('m1', offers: [fakeOffer('o1')]),
        ];
      await open(t, '/meetings', repo);
      expect(find.byKey(const Key('meeting-m1')), findsOneWidget);
      await t.ensureVisible(find.byKey(const Key('mtAccept-o1')));
      await t.tap(find.byKey(const Key('mtAccept-o1')));
      await t.pumpAndSettle();
      expect(repo.calls, contains('accept:o1'));
    });

    testWidgets('an empty list says so', (t) async {
      await open(t, '/meetings', FakeMeetingsRepository());
      expect(find.byKey(const Key('mtEmpty')), findsOneWidget);
      expect(find.byKey(const Key('mtReminderNote')), findsOneWidget);
    });

    testWidgets('search narrows the alumni list and a tap selects one', (
      t,
    ) async {
      final repo = FakeMeetingsRepository()
        ..candidateList = const [
          MeetingCandidate(userId: 'a1', fullName: 'Fake Alumna One'),
          MeetingCandidate(
            userId: 'a2',
            fullName: 'Fake Alumnus Two',
            headline: 'Data engineer',
          ),
        ];
      await open(t, '/meetings/new', repo);
      expect(find.byKey(const Key('mtPick-a1')), findsOneWidget);
      expect(find.byKey(const Key('mtPick-a2')), findsOneWidget);
      await t.enterText(find.byKey(const Key('mtSearch')), 'data');
      await t.pumpAndSettle();
      expect(find.byKey(const Key('mtPick-a1')), findsNothing);
      await t.tap(find.byKey(const Key('mtPick-a2')));
      await t.pumpAndSettle();
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
      await t.enterText(find.byKey(const Key('mtSearch')), 'zzz');
      await t.pumpAndSettle();
      expect(find.byKey(const Key('mtNoMatch')), findsOneWidget);
    });

    testWidgets('the form shows issues and makes no call', (t) async {
      final repo = FakeMeetingsRepository();
      await open(t, '/meetings/new', repo);
      await t.ensureVisible(find.byKey(const Key('mtSubmit')));
      await t.tap(find.byKey(const Key('mtSubmit')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('mtIssue-topic')), findsOneWidget);
      expect(repo.calls, isEmpty);
    });
  });
}
