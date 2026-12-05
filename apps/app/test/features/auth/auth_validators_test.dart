import 'package:bracu_platform/features/auth/controllers/auth_validators.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('validateEmail', () {
    test(
      'accepts normal addresses',
      () => expect(validateEmail('a@b.co'), isNull),
    );
    for (final bad in ['', 'abc', 'a@b', 'a b@c.com', 'a@@b.com']) {
      test(
        'rejects "$bad"',
        () => expect(validateEmail(bad), AuthFailure.emailInvalid),
      );
    }
  });

  group('validateSignUpEmail', () {
    test('accepts student and staff BRACU domains, any case', () {
      expect(validateSignUpEmail('x.y@g.bracu.ac.bd'), isNull);
      expect(validateSignUpEmail('  Staff@BRACU.ac.bd '), isNull);
    });
    for (final bad in [
      'a@gmail.com',
      'a@g.bracu.ac.bd.evil.com',
      'a@evilbracu.ac.bd',
    ]) {
      test(
        'rejects $bad',
        () => expect(validateSignUpEmail(bad), AuthFailure.notBracuEmail),
      );
    }
    test('malformed stays "invalid", not "not BRACU"', () {
      expect(validateSignUpEmail('nope'), AuthFailure.emailInvalid);
    });
  });

  group('validatePassword', () {
    test(
      'accepts a strong password',
      () => expect(validatePassword('Abcdefgh12'), isNull),
    );
    for (final bad in [
      'Short1a',
      'alllowercase12',
      'ALLUPPERCASE12',
      'NoDigitsHereAtAll',
    ]) {
      test(
        'rejects "$bad"',
        () => expect(validatePassword(bad), AuthFailure.passwordWeak),
      );
    }
  });
}
