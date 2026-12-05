import 'package:bracu_platform/features/auth/controllers/auth_controller.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_auth_repository.dart';

ProviderContainer make(FakeAuthRepository repo) {
  final c = ProviderContainer(
    overrides: [authRepositoryProvider.overrideWithValue(repo)],
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
  test('starts signed out', () {
    expect(
      make(FakeAuthRepository()).read(authControllerProvider).user,
      isNull,
    );
  });

  test('starts signed in when a session already exists', () {
    final repo = FakeAuthRepository(
      user: const SessionUser(id: 'x', email: 'a@g.bracu.ac.bd'),
    );
    expect(make(repo).read(authControllerProvider).user?.id, 'x');
  });

  group('signIn', () {
    test('success stores the user', () async {
      final repo = FakeAuthRepository();
      final c = make(repo);
      await c
          .read(authControllerProvider.notifier)
          .signIn(' a@g.bracu.ac.bd ', 'pw');
      final s = c.read(authControllerProvider);
      expect(s.user?.email, 'a@g.bracu.ac.bd');
      expect(s.busy, isFalse);
      expect(s.failure, isNull);
    });

    test('bad email is rejected without calling the server', () async {
      final repo = FakeAuthRepository();
      final c = make(repo);
      await c.read(authControllerProvider.notifier).signIn('nope', 'pw');
      expect(c.read(authControllerProvider).failure, AuthFailure.emailInvalid);
      expect(repo.calls, isEmpty);
    });

    test('empty password is rejected without calling the server', () async {
      final repo = FakeAuthRepository();
      final c = make(repo);
      await c
          .read(authControllerProvider.notifier)
          .signIn('a@g.bracu.ac.bd', '');
      expect(
        c.read(authControllerProvider).failure,
        AuthFailure.invalidCredentials,
      );
      expect(repo.calls, isEmpty);
    });

    test('server failure becomes state, user stays signed out', () async {
      final repo = FakeAuthRepository()
        ..failNextWith = AuthFailure.emailNotConfirmed;
      final c = make(repo);
      await c
          .read(authControllerProvider.notifier)
          .signIn('a@g.bracu.ac.bd', 'pw');
      final s = c.read(authControllerProvider);
      expect(s.failure, AuthFailure.emailNotConfirmed);
      expect(s.user, isNull);
      expect(s.busy, isFalse);
    });
  });

  group('signUp', () {
    Future<AuthState> run(
      FakeAuthRepository repo,
      String name,
      String email,
      String pw,
    ) async {
      final c = make(repo);
      await c.read(authControllerProvider.notifier).signUp(name, email, pw);
      return c.read(authControllerProvider);
    }

    test('success asks the person to check their email', () async {
      final repo = FakeAuthRepository();
      final s = await run(repo, ' Fake Name ', 'a@g.bracu.ac.bd', 'Abcdefgh12');
      expect(s.notice, AuthNotice.checkEmail);
      expect(repo.calls.single, 'signUp:a@g.bracu.ac.bd:Fake Name');
    });

    test('no notice when the server needs no confirmation', () async {
      final repo = FakeAuthRepository()..signUpNeedsConfirmation = false;
      expect(
        (await run(repo, 'N', 'a@g.bracu.ac.bd', 'Abcdefgh12')).notice,
        isNull,
      );
    });

    test(
      'empty name, non-BRACU email and weak password never reach the server',
      () async {
        final repo = FakeAuthRepository();
        expect(
          (await run(repo, '  ', 'a@g.bracu.ac.bd', 'Abcdefgh12')).failure,
          AuthFailure.nameRequired,
        );
        expect(
          (await run(repo, 'N', 'a@gmail.com', 'Abcdefgh12')).failure,
          AuthFailure.notBracuEmail,
        );
        expect(
          (await run(repo, 'N', 'a@g.bracu.ac.bd', 'weak')).failure,
          AuthFailure.passwordWeak,
        );
        expect(repo.calls, isEmpty);
      },
    );

    test('server failure becomes state', () async {
      final repo = FakeAuthRepository()..failNextWith = AuthFailure.emailTaken;
      expect(
        (await run(repo, 'N', 'a@g.bracu.ac.bd', 'Abcdefgh12')).failure,
        AuthFailure.emailTaken,
      );
    });
  });

  test('signOut clears the user and messages', () async {
    final repo = FakeAuthRepository(
      user: const SessionUser(id: 'x', email: 'a@g.bracu.ac.bd'),
    );
    final c = make(repo);
    await c.read(authControllerProvider.notifier).signOut();
    expect(c.read(authControllerProvider).user, isNull);
    expect(repo.calls, ['signOut']);
  });

  test('a session change from the repository updates the state', () async {
    final repo = FakeAuthRepository();
    final c = make(repo);
    c.read(authControllerProvider);
    await repo.signIn(email: 'z@g.bracu.ac.bd', password: 'pw');
    await Future<void>.delayed(Duration.zero);
    expect(c.read(authControllerProvider).user?.email, 'z@g.bracu.ac.bd');
  });

  test('clearMessages removes failure and notice', () async {
    final c = make(FakeAuthRepository());
    await c.read(authControllerProvider.notifier).signIn('bad', 'x');
    c.read(authControllerProvider.notifier).clearMessages();
    expect(c.read(authControllerProvider).failure, isNull);
  });
}
