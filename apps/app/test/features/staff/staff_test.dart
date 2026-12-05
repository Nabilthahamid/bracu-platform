import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/core/errors.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:bracu_platform/features/staff/controllers/staff_controller.dart';
import 'package:bracu_platform/features/staff/models/staff_models.dart';
import 'package:bracu_platform/features/staff/repositories/staff_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_auth_repository.dart';
import '../../helpers/fake_staff_repository.dart';

ProviderContainer container(FakeStaffRepository repo) {
  final c = ProviderContainer(
    overrides: [staffRepositoryProvider.overrideWithValue(repo)],
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
  group('hasStaffRole', () {
    test('staff and admin count, others do not', () {
      expect(hasStaffRole({'ocsar_staff'}), isTrue);
      expect(hasStaffRole({'admin'}), isTrue);
      expect(hasStaffRole({'student', 'alumni'}), isFalse);
      expect(hasStaffRole({}), isFalse);
    });
  });

  group('PendingVerification.fromRow', () {
    test('reads the joined person', () {
      final p = PendingVerification.fromRow({
        'id': 'v1',
        'method': 'manual_review',
        'note': 'n',
        'created_at': '2026-12-05T10:00:00Z',
        'users': {'full_name': 'Fake Name', 'email': 'f@example.test'},
      });
      expect(p.personName, 'Fake Name');
      expect(p.personEmail, 'f@example.test');
      expect(p.createdAt, isNotNull);
    });

    test('a missing person is fine', () {
      final p = PendingVerification.fromRow({'id': 'v', 'method': 'm'});
      expect(p.personName, isNull);
    });
  });

  group('StaffController', () {
    test('load lists the pending people', () async {
      final repo = FakeStaffRepository(pending: fakePending());
      final c = container(repo);
      await c.read(staffControllerProvider.notifier).load();
      expect(c.read(staffControllerProvider).pending, hasLength(2));
    });

    test('load failure is reported', () async {
      final repo = FakeStaffRepository()..failNextWith = DataFailure.network;
      final c = container(repo);
      await c.read(staffControllerProvider.notifier).load();
      expect(c.read(staffControllerProvider).failure, DataFailure.network);
    });

    test(
      'approve sends the decision and the person leaves the queue',
      () async {
        final repo = FakeStaffRepository(pending: fakePending());
        final c = container(repo);
        final n = c.read(staffControllerProvider.notifier);
        await n.load();
        await n.review('v1', approve: true, note: 'looks right');
        final s = c.read(staffControllerProvider);
        expect(repo.calls, ['review:v1:true:looks right']);
        expect(s.pending.map((e) => e.id), ['v2']);
        expect(s.reviewed, isTrue);
      },
    );

    test('reject works the same way', () async {
      final repo = FakeStaffRepository(pending: fakePending());
      final c = container(repo);
      final n = c.read(staffControllerProvider.notifier);
      await n.load();
      await n.review('v2', approve: false);
      expect(repo.calls, ['review:v2:false:']);
    });

    test('a refused decision shows the failure and keeps the person', () async {
      final repo = FakeStaffRepository(pending: fakePending());
      final c = container(repo);
      final n = c.read(staffControllerProvider.notifier);
      await n.load();
      repo.failNextWith = DataFailure.permissionDenied;
      await n.review('v1', approve: true);
      final s = c.read(staffControllerProvider);
      expect(s.failure, DataFailure.permissionDenied);
      expect(s.reviewed, isFalse);
      expect(s.pending, hasLength(2));
    });
  });

  group('staff pages', () {
    Future<FakeStaffRepository> open(
      WidgetTester t, {
      required Set<String> roles,
    }) async {
      t.view.physicalSize = const Size(900, 3000);
      t.view.devicePixelRatio = 1.0;
      addTearDown(t.view.reset);
      final repo = FakeStaffRepository(roles: roles, pending: fakePending());
      await t.pumpWidget(
        ProviderScope(
          overrides: [
            authRepositoryProvider.overrideWithValue(
              FakeAuthRepository(
                user: const SessionUser(
                  id: 'u1',
                  email: 's@bracu.ac.bd',
                  emailConfirmed: true,
                ),
              ),
            ),
            staffRepositoryProvider.overrideWithValue(repo),
          ],
          child: const App(),
        ),
      );
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('homeAuthButton')));
      await t.pumpAndSettle();
      return repo;
    }

    testWidgets('a student does not see the staff tile', (t) async {
      await open(t, roles: {'student'});
      expect(find.byKey(const Key('hubProfile')), findsOneWidget);
      expect(find.byKey(const Key('hubStaffQueue')), findsNothing);
    });

    testWidgets('staff see the tile, the queue, and can approve', (t) async {
      final repo = await open(t, roles: {'ocsar_staff'});
      await t.tap(find.byKey(const Key('hubStaffQueue')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('pending-v1')), findsOneWidget);
      expect(find.text('Fake Person One'), findsOneWidget);

      await t.enterText(find.byKey(const Key('note-v1')), 'checked by hand');
      await t.tap(find.byKey(const Key('approve-v1')));
      await t.pumpAndSettle();
      expect(repo.calls, ['review:v1:true:checked by hand']);
      expect(find.byKey(const Key('pending-v1')), findsNothing);
      expect(find.byKey(const Key('reviewDone')), findsOneWidget);
    });

    testWidgets('reject removes the person too', (t) async {
      final repo = await open(t, roles: {'admin'});
      await t.tap(find.byKey(const Key('hubStaffQueue')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('reject-v2')));
      await t.pumpAndSettle();
      expect(repo.calls, ['review:v2:false:']);
      expect(find.byKey(const Key('pending-v2')), findsNothing);
    });

    testWidgets('an empty queue says nothing is waiting', (t) async {
      final repo = await open(t, roles: {'ocsar_staff'});
      repo.pending = [];
      await t.tap(find.byKey(const Key('hubStaffQueue')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('queueEmpty')), findsOneWidget);
    });

    testWidgets('a student who types the address sees "staff only"', (t) async {
      await open(t, roles: {'student'});
      // The tile is hidden, so go to the page directly through the router.
      final ctx = t.element(find.byKey(const Key('hubProfile')));
      GoRouter.of(ctx).go('/staff/verifications');
      await t.pumpAndSettle();
      expect(find.byKey(const Key('staffOnly')), findsOneWidget);
      expect(find.byKey(const Key('pending-v1')), findsNothing);
    });
  });
}
