import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  group('mapAuthError', () {
    AuthFailure map(String message, {String? code}) =>
        mapAuthError(AuthException(message, code: code));

    test(
      'invalid credentials',
      () => expect(
        map('x', code: 'invalid_credentials'),
        AuthFailure.invalidCredentials,
      ),
    );
    test(
      'email not confirmed',
      () => expect(
        map('x', code: 'email_not_confirmed'),
        AuthFailure.emailNotConfirmed,
      ),
    );
    test(
      'weak password',
      () => expect(map('x', code: 'weak_password'), AuthFailure.passwordWeak),
    );
    test('already registered', () {
      expect(map('x', code: 'user_already_exists'), AuthFailure.emailTaken);
      expect(map('x', code: 'email_exists'), AuthFailure.emailTaken);
    });
    test('database trigger refusing a non-BRACU address', () {
      expect(map('Database error saving new user'), AuthFailure.notBracuEmail);
    });
    test('our own database message for a non-BRACU address', () {
      expect(
        map('only BRACU email addresses can sign up'),
        AuthFailure.notBracuEmail,
      );
    });
    test('network error', () {
      expect(
        mapAuthError(AuthRetryableFetchException(message: 'offline')),
        AuthFailure.network,
      );
    });
    test('anything else is unknown', () {
      expect(map('boom'), AuthFailure.unknown);
      expect(mapAuthError(StateError('x')), AuthFailure.unknown);
    });
  });
}
