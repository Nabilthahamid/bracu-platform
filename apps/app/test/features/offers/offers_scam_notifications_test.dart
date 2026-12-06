import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:bracu_platform/features/notifications/controllers/notification_controller.dart';
import 'package:bracu_platform/features/notifications/models/app_notification.dart';
import 'package:bracu_platform/features/notifications/repositories/notification_repository.dart';
import 'package:bracu_platform/features/offers/controllers/offers_controller.dart';
import 'package:bracu_platform/features/offers/models/offer_settings.dart';
import 'package:bracu_platform/features/offers/repositories/offers_repository.dart';
import 'package:bracu_platform/features/opportunities/controllers/scam_keyword_controller.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity_error.dart';
import 'package:bracu_platform/features/opportunities/models/scam_pattern.dart';
import 'package:bracu_platform/features/opportunities/repositories/scam_keyword_repository.dart';
import 'package:bracu_platform/features/staff/repositories/staff_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_auth_repository.dart';
import '../../helpers/fake_staff_repository.dart';

class FakeOffers implements OffersRepository {
  OfferSettings stored = const OfferSettings();
  OpportunityError? failWith;
  int saves = 0;
  @override
  Future<OfferSettings> load() async => stored;
  @override
  Future<void> save(OfferSettings s) async {
    if (failWith != null) throw failWith!;
    saves++;
    stored = s;
  }
}

class FakeScam implements ScamKeywordRepository {
  final rows = <ScamPattern>[
    const ScamPattern(id: 'p1', signal: 'pressure', pattern: 'act now'),
  ];
  OpportunityError? failWith;
  @override
  Future<List<ScamPattern>> list() async => List.of(rows);
  @override
  Future<void> add(String signal, String pattern) async {
    if (failWith != null) throw failWith!;
    rows.add(
      ScamPattern(id: 'p${rows.length + 1}', signal: signal, pattern: pattern),
    );
  }

  @override
  Future<void> setActive(String id, bool active) async {
    final i = rows.indexWhere((r) => r.id == id);
    rows[i] = rows[i].copyWith(isActive: active);
  }

  @override
  Future<void> remove(String id) async => rows.removeWhere((r) => r.id == id);
}

class FakeNotifs implements NotificationRepository {
  final rows = <AppNotification>[
    const AppNotification(
      id: 'n1',
      type: 'meeting_reminder',
      title: 'Meeting in 1 hour',
      deepLink: '/account',
    ),
    AppNotification(id: 'n2', type: 'x', title: 'Old', readAt: DateTime(2026)),
  ];
  final calls = <String>[];
  @override
  Future<List<AppNotification>> list({int limit = 50}) async => List.of(rows);
  @override
  Future<void> markRead(String id) async => calls.add('read:$id');
  @override
  Future<void> markAllRead() async => calls.add('readAll');
}

ProviderContainer box(List overrides) {
  final c = ProviderContainer(overrides: [...overrides]);
  addTearDown(c.dispose);
  return c;
}

void main() {
  group('OffersController', () {
    test('loads, changes a switch and saves', () async {
      final repo = FakeOffers();
      final c = box([offersRepositoryProvider.overrideWithValue(repo)]);
      final n = c.read(offersControllerProvider.notifier);
      await n.load();
      expect(c.read(offersControllerProvider).settings.officeHours, isFalse);
      n.change((s) => s.copyWith(officeHours: true, referrals: true));
      expect(await n.save(), isTrue);
      expect(repo.stored.officeHours, isTrue);
      expect(c.read(offersControllerProvider).saved, isTrue);
    });

    test('a non-alumnus is refused and the error is kept', () async {
      final repo = FakeOffers()..failWith = const NotAllowed();
      final c = box([offersRepositoryProvider.overrideWithValue(repo)]);
      final n = c.read(offersControllerProvider.notifier);
      await n.load();
      expect(await n.save(), isFalse);
      expect(c.read(offersControllerProvider).error, isA<NotAllowed>());
    });

    test('fromRow with no row means everything is off', () {
      expect(OfferSettings.fromRow(null), const OfferSettings());
      expect(
        OfferSettings.fromRow({'office_hours': true, 'max_mentees': 5})
            .maxMentees,
        5,
      );
    });
  });

  group('ScamKeywordController', () {
    test('add, switch off and delete', () async {
      final repo = FakeScam();
      final c = box([scamKeywordRepositoryProvider.overrideWithValue(repo)]);
      final n = c.read(scamKeywordControllerProvider.notifier);
      await n.load();
      expect(await n.add('upfront_fee', 'registration fee'), isTrue);
      expect(c.read(scamKeywordControllerProvider).items, hasLength(2));
      await n.setActive('p1', false);
      expect(
        c.read(scamKeywordControllerProvider).items.first.isActive,
        isFalse,
      );
      await n.remove('p1');
      expect(c.read(scamKeywordControllerProvider).items, hasLength(1));
    });

    test('a too-short pattern is refused without a call, and a server refusal is kept', () async {
      final repo = FakeScam();
      final c = box([scamKeywordRepositoryProvider.overrideWithValue(repo)]);
      final n = c.read(scamKeywordControllerProvider.notifier);
      await n.load();
      expect(await n.add('pressure', 'x'), isFalse);
      expect(
        (c.read(scamKeywordControllerProvider).error as Invalid).reason,
        'pattern',
      );
      repo.failWith = const Invalid('pattern');
      expect(await n.add('pressure', '(unclosed'), isFalse);
      expect(repo.rows, hasLength(1));
    });
  });

  group('NotificationController', () {
    test('counts unread, marks one and then all as read', () async {
      final repo = FakeNotifs();
      final c = box([notificationRepositoryProvider.overrideWithValue(repo)]);
      final n = c.read(notificationControllerProvider.notifier);
      await n.load();
      expect(c.read(notificationControllerProvider).unread, 1);
      await n.markRead('n1');
      expect(c.read(notificationControllerProvider).unread, 0);
      expect(repo.calls, ['read:n1']);
      await n.markAllRead();
      expect(repo.calls.last, 'readAll');
    });
  });

  group('screens', () {
    Future<void> open(
      WidgetTester t,
      String go, {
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
            offersRepositoryProvider.overrideWithValue(FakeOffers()),
            scamKeywordRepositoryProvider.overrideWithValue(FakeScam()),
            notificationRepositoryProvider.overrideWithValue(FakeNotifs()),
          ],
          child: const App(),
        ),
      );
      await t.pumpAndSettle();
      GoRouter.of(t.element(find.byType(Scaffold).first)).go(go);
      await t.pumpAndSettle();
    }

    testWidgets('What I offer: switch and save', (t) async {
      await open(t, '/profile/offers', roles: const {'alumni'});
      await t.tap(find.byKey(const Key('offerMeetings')));
      await t.pump();
      await t.tap(find.byKey(const Key('offersSave')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('offersSaved')), findsOneWidget);
    });

    testWidgets(
      'scam keywords: staff see the list and can add; a student sees staff only',
      (t) async {
        await open(t, '/staff/scam-keywords', roles: const {'ocsar_staff'});
        expect(find.text('act now'), findsOneWidget);
        await t.enterText(
          find.byKey(const Key('scamPattern')),
          'send money first',
        );
        await t.tap(find.byKey(const Key('scamAdd')));
        await t.pumpAndSettle();
        expect(find.text('send money first'), findsOneWidget);
      },
    );

    testWidgets('scam keywords: a student sees staff only', (t) async {
      await open(t, '/staff/scam-keywords');
      expect(find.byKey(const Key('staffOnly')), findsOneWidget);
    });

    testWidgets('notifications: list, bell count, tap opens the link', (
      t,
    ) async {
      await open(t, '/account');
      expect(find.byKey(const Key('notificationBell')), findsOneWidget);
      expect(find.text('1'), findsWidgets);
      await t.tap(find.byKey(const Key('notificationBell')));
      await t.pumpAndSettle();
      expect(find.text('Meeting in 1 hour'), findsOneWidget);
      await t.tap(find.byKey(const Key('notif-n1')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('dashBanner')), findsOneWidget);
    });
  });
}
