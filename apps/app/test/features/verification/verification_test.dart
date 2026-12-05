import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/core/errors.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:bracu_platform/features/verification/controllers/verification_controller.dart';
import 'package:bracu_platform/features/verification/models/verification_models.dart';
import 'package:bracu_platform/features/verification/repositories/verification_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../helpers/fake_auth_repository.dart';
import '../../helpers/fake_verification_repository.dart';

ProviderContainer container(FakeVerificationRepository repo) {
  final c = ProviderContainer(
    overrides: [verificationRepositoryProvider.overrideWithValue(repo)],
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
  group('mapClaimError', () {
    test('maps the database messages', () {
      expect(
        mapClaimError(
          const PostgrestException(
            message: 'invalid or expired claim token',
            code: 'P0002',
          ),
        ),
        ClaimFailure.invalidToken,
      );
      expect(
        mapClaimError(
          const PostgrestException(
            message: 'claim belongs to a different email',
          ),
        ),
        ClaimFailure.differentEmail,
      );
      expect(
        mapClaimError(
          const PostgrestException(message: 'confirm your email first'),
        ),
        ClaimFailure.notActive,
      );
      expect(
        mapClaimError(const PostgrestException(message: 'boom')),
        ClaimFailure.unknown,
      );
    });
  });

  group('VerificationController', () {
    test('load lists the records', () async {
      final repo = FakeVerificationRepository()
        ..records = [
          const VerificationRecord(
            id: 'v1',
            method: 'bracu_email',
            status: 'approved',
          ),
        ];
      final c = container(repo);
      await c.read(verificationControllerProvider.notifier).load();
      expect(c.read(verificationControllerProvider).records, hasLength(1));
    });

    test('load failure is reported', () async {
      final repo = FakeVerificationRepository()
        ..failNextWith = DataFailure.network;
      final c = container(repo);
      await c.read(verificationControllerProvider.notifier).load();
      expect(
        c.read(verificationControllerProvider).failure,
        DataFailure.network,
      );
    });

    test('an empty code is refused without calling the server', () async {
      final repo = FakeVerificationRepository();
      final c = container(repo);
      await c.read(verificationControllerProvider.notifier).claim('   ');
      expect(repo.calls, isEmpty);
      expect(
        c.read(verificationControllerProvider).claimFailure,
        ClaimFailure.empty,
      );
    });

    test('a good code is trimmed, claimed, and the list refreshes', () async {
      final repo = FakeVerificationRepository();
      final c = container(repo);
      await c.read(verificationControllerProvider.notifier).claim(' abc ');
      final s = c.read(verificationControllerProvider);
      expect(repo.calls, ['claim:abc']);
      expect(s.claimed, isTrue);
      expect(s.records.single.method, 'alumni_record');
    });

    test('a refused code shows the reason and is not claimed', () async {
      final repo = FakeVerificationRepository()
        ..claimFailNextWith = ClaimFailure.differentEmail;
      final c = container(repo);
      await c.read(verificationControllerProvider.notifier).claim('abc');
      final s = c.read(verificationControllerProvider);
      expect(s.claimed, isFalse);
      expect(s.claimFailure, ClaimFailure.differentEmail);
    });
  });

  group('VerifyView', () {
    Future<FakeVerificationRepository> open(WidgetTester t) async {
      t.view.physicalSize = const Size(900, 3000);
      t.view.devicePixelRatio = 1.0;
      addTearDown(t.view.reset);
      final repo = FakeVerificationRepository();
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
            verificationRepositoryProvider.overrideWithValue(repo),
          ],
          child: const App(),
        ),
      );
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('homeAuthButton')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('hubVerify')));
      await t.pumpAndSettle();
      return repo;
    }

    testWidgets('shows "none yet" and claims a record', (t) async {
      final repo = await open(t);
      expect(find.byKey(const Key('verifyNone')), findsOneWidget);
      await t.enterText(find.byKey(const Key('claimTokenField')), 'code-1');
      await t.tap(find.byKey(const Key('claimButton')));
      await t.pumpAndSettle();
      expect(repo.calls, ['claim:code-1']);
      expect(find.byKey(const Key('claimDone')), findsOneWidget);
      expect(find.byKey(const Key('verification-v-claim')), findsOneWidget);
      expect(find.byKey(const Key('verifyNone')), findsNothing);
    });

    testWidgets('a wrong code shows a translated error', (t) async {
      final repo = await open(t);
      repo.claimFailNextWith = ClaimFailure.invalidToken;
      await t.enterText(find.byKey(const Key('claimTokenField')), 'bad');
      await t.tap(find.byKey(const Key('claimButton')));
      await t.pumpAndSettle();
      expect(
        find.text(
          'That code is wrong or has expired. Ask OCSAR for a new one.',
        ),
        findsOneWidget,
      );
      expect(find.byKey(const Key('claimDone')), findsNothing);
    });

    testWidgets('an empty code asks for the code', (t) async {
      final repo = await open(t);
      await t.tap(find.byKey(const Key('claimButton')));
      await t.pumpAndSettle();
      expect(find.text('Paste your claim code.'), findsOneWidget);
      expect(repo.calls, isEmpty);
    });
  });
}
