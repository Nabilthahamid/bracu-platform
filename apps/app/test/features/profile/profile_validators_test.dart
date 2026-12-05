import 'package:bracu_platform/features/profile/controllers/profile_validators.dart';
import 'package:bracu_platform/features/profile/models/profile_models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const year = 2026;
  group('validateProfileForm', () {
    ProfileFieldError? run({
      String? h,
      String? b,
      int? batch,
      String? li,
      String? gh,
    }) => validateProfileForm(
      headline: h,
      bio: b,
      batchYear: batch,
      linkedin: li,
      github: gh,
      thisYear: year,
    );

    test('empty form is fine', () => expect(run(), isNull));
    test('valid values are fine', () {
      expect(
        run(
          h: 'Dev',
          b: 'Hi',
          batch: 2022,
          li: 'https://linkedin.com/in/x',
          gh: 'https://github.com/x',
        ),
        isNull,
      );
    });
    test(
      'headline over 200',
      () => expect(run(h: 'x' * 201), ProfileFieldError.headlineTooLong),
    );
    test('headline exactly 200 is ok', () => expect(run(h: 'x' * 200), isNull));
    test(
      'bio over 2000',
      () => expect(run(b: 'x' * 2001), ProfileFieldError.bioTooLong),
    );
    test('batch year limits', () {
      expect(run(batch: 1989), ProfileFieldError.yearInvalid);
      expect(run(batch: year + 7), ProfileFieldError.yearInvalid);
      expect(run(batch: year + 6), isNull);
    });
    test('links must be https', () {
      expect(run(li: 'http://x.com'), ProfileFieldError.urlInvalid);
      expect(run(gh: 'javascript:alert(1)'), ProfileFieldError.urlInvalid);
      expect(run(li: 'not a url'), ProfileFieldError.urlInvalid);
      expect(run(li: '  '), isNull);
    });
  });

  group('validateEducation', () {
    test(
      'ok',
      () => expect(
        validateEducation(start: 2015, end: 2019, thisYear: year),
        isNull,
      ),
    );
    test(
      'end before start',
      () => expect(
        validateEducation(start: 2019, end: 2015, thisYear: year),
        ProfileFieldError.yearOrder,
      ),
    );
    test(
      'absurd year',
      () => expect(
        validateEducation(start: 1800, thisYear: year),
        ProfileFieldError.yearInvalid,
      ),
    );
    test(
      'open ended is ok',
      () => expect(validateEducation(start: 2020, thisYear: year), isNull),
    );
  });
}
