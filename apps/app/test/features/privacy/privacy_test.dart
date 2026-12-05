import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/core/errors.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:bracu_platform/features/privacy/controllers/privacy_controller.dart';
import 'package:bracu_platform/features/privacy/models/privacy_models.dart';
import 'package:bracu_platform/features/privacy/repositories/privacy_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_auth_repository.dart';
import '../../helpers/fake_privacy_repository.dart';

ProviderContainer container(FakePrivacyRepository repo) {
  final c = ProviderContainer(
    overrides: [privacyRepositoryProvider.overrideWithValue(repo)],
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
  group('PrivacyController', () {
    test('load reads consents and requests', () async {
      final repo = FakePrivacyRepository()
        ..consents = {ConsentPurpose.analytics: true};
      final c = container(repo);
      await c.read(privacyControllerProvider.notifier).load();
      final s = c.read(privacyControllerProvider);
      expect(s.loading, isFalse);
      expect(s.consents[ConsentPurpose.analytics], isTrue);
    });

    test('load failure is reported', () async {
      final repo = FakePrivacyRepository()..failNextWith = DataFailure.network;
      final c = container(repo);
      await c.read(privacyControllerProvider.notifier).load();
      expect(c.read(privacyControllerProvider).failure, DataFailure.network);
    });

    test('setConsent saves the answer', () async {
      final repo = FakePrivacyRepository();
      final c = container(repo);
      await c
          .read(privacyControllerProvider.notifier)
          .setConsent(ConsentPurpose.aiProcessing, true);
      expect(repo.calls, ['consent:ai_processing:true']);
      expect(
        c.read(privacyControllerProvider).consents[ConsentPurpose.aiProcessing],
        isTrue,
      );
    });

    test('setConsent rolls back when the server refuses', () async {
      final repo = FakePrivacyRepository()
        ..failNextWith = DataFailure.permissionDenied;
      final c = container(repo);
      await c
          .read(privacyControllerProvider.notifier)
          .setConsent(ConsentPurpose.analytics, true);
      final s = c.read(privacyControllerProvider);
      expect(s.consents[ConsentPurpose.analytics] ?? false, isFalse);
      expect(s.failure, DataFailure.permissionDenied);
    });

    test('sendRequest trims the detail and lists the new request', () async {
      final repo = FakePrivacyRepository();
      final c = container(repo);
      await c
          .read(privacyControllerProvider.notifier)
          .sendRequest(RequestKind.erase, '  please  ');
      final s = c.read(privacyControllerProvider);
      expect(repo.calls, ['request:erase:please']);
      expect(s.requestSent, isTrue);
      expect(s.requests.single.kind, RequestKind.erase);
    });

    test('an empty detail is sent as nothing', () async {
      final repo = FakePrivacyRepository();
      final c = container(repo);
      await c
          .read(privacyControllerProvider.notifier)
          .sendRequest(RequestKind.access, '   ');
      expect(repo.calls, ['request:access:']);
    });

    test('a refused request does not show as sent', () async {
      final repo = FakePrivacyRepository()
        ..failNextWith = DataFailure.permissionDenied;
      final c = container(repo);
      await c
          .read(privacyControllerProvider.notifier)
          .sendRequest(RequestKind.access, null);
      final s = c.read(privacyControllerProvider);
      expect(s.requestSent, isFalse);
      expect(s.failure, DataFailure.permissionDenied);
    });
  });

  group('PrivacyView', () {
    Future<FakePrivacyRepository> open(WidgetTester t) async {
      t.view.physicalSize = const Size(900, 4000);
      t.view.devicePixelRatio = 1.0;
      addTearDown(t.view.reset);
      final repo = FakePrivacyRepository();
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
            privacyRepositoryProvider.overrideWithValue(repo),
          ],
          child: const App(),
        ),
      );
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('homeAuthButton')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('hubPrivacy')));
      await t.pumpAndSettle();
      return repo;
    }

    testWidgets('all four consents start off and a switch saves', (t) async {
      final repo = await open(t);
      for (final p in ConsentPurpose.values) {
        final tile = t.widget<SwitchListTile>(
          find.byKey(Key('consent-${p.db}')),
        );
        expect(tile.value, isFalse);
      }
      await t.tap(find.byKey(const Key('consent-analytics')));
      await t.pumpAndSettle();
      expect(repo.calls, ['consent:analytics:true']);
      expect(
        t
            .widget<SwitchListTile>(find.byKey(const Key('consent-analytics')))
            .value,
        isTrue,
      );
    });

    testWidgets('sending a request shows the message and the history', (
      t,
    ) async {
      final repo = await open(t);
      await t.enterText(find.byKey(const Key('requestDetail')), 'Fake note');
      await t.tap(find.byKey(const Key('requestSendButton')));
      await t.pumpAndSettle();
      expect(repo.calls, ['request:access:Fake note']);
      expect(find.byKey(const Key('requestSentMessage')), findsOneWidget);
      expect(find.byKey(const Key('request-r1')), findsOneWidget);
    });
  });
}
