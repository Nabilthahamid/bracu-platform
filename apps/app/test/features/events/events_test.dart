import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:bracu_platform/features/events/controllers/events_controllers.dart';
import 'package:bracu_platform/features/events/models/event_models.dart';
import 'package:bracu_platform/features/events/repositories/events_repository.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity_error.dart';
import 'package:bracu_platform/features/staff/repositories/staff_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_auth_repository.dart';
import '../../helpers/fake_events_repository.dart';
import '../../helpers/fake_staff_repository.dart';

(ProviderContainer, FakeEventsRepository) make() {
  final repo = FakeEventsRepository(
    items: [
      fakeEvent('e1', capacity: 2),
      fakeEvent('e2', title: 'Workshop'),
    ],
  );
  final c = ProviderContainer(
    overrides: [eventsRepositoryProvider.overrideWithValue(repo)],
  );
  addTearDown(c.dispose);
  return (c, repo);
}

void main() {
  group('EventListController', () {
    test('loads upcoming, switches to past', () async {
      final (c, repo) = make();
      final n = c.read(eventListControllerProvider.notifier);
      await n.load();
      expect(c.read(eventListControllerProvider).items, hasLength(2));
      await n.showPast(true);
      expect(repo.calls, ['events:false', 'events:true']);
    });

    test('going and not going refresh the list', () async {
      final (c, repo) = make();
      final n = c.read(eventListControllerProvider.notifier);
      await n.load();
      expect(await n.setGoing('e1', true), isTrue);
      expect(c.read(eventListControllerProvider).items.first.amGoing, isTrue);
      expect(await n.setGoing('e1', false), isTrue);
      expect(c.read(eventListControllerProvider).items.first.amGoing, isFalse);
      expect(
        repo.calls.where(
          (x) => x.startsWith('rsvp') || x.startsWith('cancelRsvp'),
        ),
        ['rsvp:e1', 'cancelRsvp:e1'],
      );
    });

    test('a full event shows the limit error and keeps the list', () async {
      final (c, repo) = make();
      final n = c.read(eventListControllerProvider.notifier);
      await n.load();
      repo.failNextWith = const LimitReached();
      expect(await n.setGoing('e1', true), isFalse);
      expect(c.read(eventListControllerProvider).error, isA<LimitReached>());
      expect(c.read(eventListControllerProvider).items, hasLength(2));
    });
  });

  group('EventFormController', () {
    final start = DateTime.now().add(const Duration(days: 1));
    EventDraft good() => EventDraft(
      title: 'Career night',
      startsAt: start,
      endsAt: start.add(const Duration(hours: 2)),
    );

    test('check finds each mistake', () {
      expect(EventFormController.check(good()), isEmpty);
      expect(EventFormController.check(good().copyWith(title: 'abc')), [
        EventIssue.title,
      ]);
      expect(EventFormController.check(good().copyWith(endsAt: start)), [
        EventIssue.time,
      ]);
      expect(EventFormController.check(good().copyWith(startsAt: null)), [
        EventIssue.time,
      ]);
      expect(EventFormController.check(good().copyWith(capacity: 0)), [
        EventIssue.capacity,
      ]);
      expect(
        EventFormController.check(good().copyWith(url: 'javascript:alert(1)')),
        [EventIssue.link],
      );
    });

    test('a bad draft makes no call; a good one is created', () async {
      final (c, repo) = make();
      final n = c.read(eventFormControllerProvider.notifier);
      expect(await n.submit(const EventDraft(title: 'x')), isFalse);
      expect(repo.calls.where((x) => x.startsWith('create')), isEmpty);
      expect(await n.submit(good()), isTrue);
      expect(repo.calls, contains('create:Career night'));
      expect(c.read(eventFormControllerProvider).saved, isTrue);
    });

    test('a server refusal is kept', () async {
      final (c, repo) = make();
      repo.failNextWith = const NotAllowed();
      expect(
        await c.read(eventFormControllerProvider.notifier).submit(good()),
        isFalse,
      );
      expect(c.read(eventFormControllerProvider).error, isA<NotAllowed>());
    });
  });

  group('AnnouncementController and ImpactController', () {
    test('post, list and delete', () async {
      final (c, repo) = make();
      final n = c.read(announcementControllerProvider.notifier);
      expect(await n.post('Hi', 'x'), isFalse); // too short a title
      expect(await n.post('Orientation', 'Sunday at ten'), isTrue);
      expect(
        c.read(announcementControllerProvider).items.single.title,
        'Orientation',
      );
      await n.delete('a1');
      expect(c.read(announcementControllerProvider).items, isEmpty);
      expect(repo.calls, containsAll(['post:Orientation', 'deleteAnn:a1']));
    });

    test('impact loads for a number of days', () async {
      final (c, repo) = make();
      final n = c.read(impactControllerProvider.notifier);
      await n.load(days: 7);
      expect(c.read(impactControllerProvider).summary!.activeMembers, 12);
      expect(c.read(impactControllerProvider).days, 7);
      expect(repo.calls, ['impact:7']);
    });

    test('ImpactSummary.fromJson reads the server json', () {
      final s = ImpactSummary.fromJson({
        'active_members': 5,
        'verified_placements': 1,
        'referrals_by_status': {'requested': 2},
      });
      expect(s.activeMembers, 5);
      expect(s.referralsByStatus['requested'], 2);
    });
  });

  group('screens', () {
    Future<FakeEventsRepository> open(
      WidgetTester t,
      String go, {
      Set<String> roles = const {'student'},
      FakeEventsRepository? repo,
    }) async {
      t.view.physicalSize = const Size(900, 3000);
      t.view.devicePixelRatio = 1.0;
      addTearDown(t.view.reset);
      final r =
          repo ??
          FakeEventsRepository(
            items: [
              fakeEvent('e1', going: 1, capacity: 5),
              fakeEvent('e2', title: 'Workshop', cancelled: true),
            ],
          );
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
            eventsRepositoryProvider.overrideWithValue(r),
          ],
          child: const App(),
        ),
      );
      await t.pumpAndSettle();
      GoRouter.of(t.element(find.byType(Scaffold).first)).go(go);
      await t.pumpAndSettle();
      return r;
    }

    testWidgets(
      'a student sees events and can toggle going; no staff buttons',
      (t) async {
        final repo = await open(t, '/events');
        expect(find.text('Career night'), findsOneWidget);
        expect(find.byKey(const Key('evCancelled-e2')), findsOneWidget);
        expect(find.byKey(const Key('evNew')), findsNothing);
        expect(find.byKey(const Key('evCancel-e1')), findsNothing);
        await t.tap(find.byKey(const Key('evGo-e1')));
        await t.pumpAndSettle();
        expect(repo.calls, contains('rsvp:e1'));
        expect(find.byKey(const Key('evLeave-e1')), findsOneWidget);
        expect(find.byKey(const Key('evJoin-e1')), findsOneWidget);
      },
    );

    testWidgets('staff see New event and Cancel event', (t) async {
      final repo = await open(t, '/events', roles: const {'ocsar_staff'});
      expect(find.byKey(const Key('evNew')), findsOneWidget);
      await t.tap(find.byKey(const Key('evCancel-e1')));
      await t.pumpAndSettle();
      expect(repo.calls, contains('cancelEvent:e1'));
    });

    testWidgets('the form shows issues and makes no call', (t) async {
      final repo = await open(
        t,
        '/staff/events/new',
        roles: const {'ocsar_staff'},
      );
      await t.enterText(find.byKey(const Key('evFieldTitle')), 'x');
      await t.ensureVisible(find.byKey(const Key('evSubmit')));
      await t.tap(find.byKey(const Key('evSubmit')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('evIssue-title')), findsOneWidget);
      expect(find.byKey(const Key('evIssue-time')), findsOneWidget);
      expect(repo.calls.where((x) => x.startsWith('create')), isEmpty);
    });

    testWidgets('announcements: staff post and it appears', (t) async {
      await open(t, '/announcements', roles: const {'ocsar_staff'});
      await t.enterText(
        find.byKey(const Key('anFieldTitle')),
        'Orientation day',
      );
      await t.enterText(find.byKey(const Key('anFieldBody')), 'Sunday at ten');
      await t.tap(find.byKey(const Key('anPost')));
      await t.pumpAndSettle();
      expect(find.text('Orientation day'), findsOneWidget);
      expect(find.byKey(const Key('anPosted')), findsOneWidget);
    });

    testWidgets('announcements: a student has no form', (t) async {
      await open(t, '/announcements');
      expect(find.byKey(const Key('anPost')), findsNothing);
      expect(find.byKey(const Key('anEmpty')), findsOneWidget);
    });

    testWidgets('impact: staff see the totals, a student sees staff only', (
      t,
    ) async {
      await open(t, '/staff/impact', roles: const {'ocsar_staff'});
      expect(find.byKey(const Key('imMembers')), findsOneWidget);
      expect(find.text('12'), findsOneWidget);
      expect(find.text('requested: 3'), findsOneWidget);
    });

    testWidgets('impact: a student sees staff only', (t) async {
      final repo = await open(t, '/staff/impact');
      expect(find.byKey(const Key('staffOnly')), findsOneWidget);
      expect(repo.calls.where((x) => x.startsWith('impact')), isEmpty);
    });
  });
}
