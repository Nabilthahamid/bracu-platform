import 'package:bracu_platform/features/profile/controllers/profile_validators.dart';
import 'package:bracu_platform/features/profile/models/education.dart';
import 'package:bracu_platform/features/profile/models/employment.dart';
import 'package:bracu_platform/features/profile/models/profile_field_error.dart';
import 'package:bracu_platform/features/profile/models/project.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 12, 6);

  test('https links only', () {
    expect(isHttpsUrl('https://github.com/x'), isTrue);
    expect(isHttpsUrl('http://github.com/x'), isFalse);
    expect(isHttpsUrl('javascript:alert(1)'), isFalse);
    expect(checkOptionalUrl(''), isNull);
    expect(checkOptionalUrl('ftp://x.y'), ProfileFieldError.urlInvalid);
  });

  group('personal', () {
    test('name required', () {
      expect(validatePersonal(fullName: ' ', now: now), ProfileFieldError.required);
    });
    test('bio over 500', () {
      expect(
        validatePersonal(fullName: 'A', bio: 'x' * 501, now: now),
        ProfileFieldError.bioTooLong,
      );
      expect(validatePersonal(fullName: 'A', bio: 'x' * 500, now: now), isNull);
    });
    test('date of birth in the future', () {
      expect(
        validatePersonal(fullName: 'A', dateOfBirth: DateTime(2030), now: now),
        ProfileFieldError.dobInvalid,
      );
    });
  });

  group('contact', () {
    test('email, phone, links', () {
      expect(validateContact(email: 'bad'), ProfileFieldError.emailInvalid);
      expect(validateContact(phone: 'abc'), ProfileFieldError.phoneInvalid);
      expect(validateContact(github: 'http://x.io'), ProfileFieldError.urlInvalid);
      expect(
        validateContact(email: 'a@b.co', phone: '+880 1700-000000', github: 'https://g.io/a'),
        isNull,
      );
    });
  });

  test('objective limit is 300', () {
    expect(validateObjective('x' * 301), ProfileFieldError.objectiveTooLong);
    expect(validateObjective('x' * 300), isNull);
  });

  test('education needs institution and degree; years in order', () {
    expect(validateEducationEntry(const Education(), 2026), ProfileFieldError.required);
    expect(
      validateEducationEntry(
        const Education(institution: 'U', degree: 'BSc', startYear: 2022, endYear: 2020),
        2026,
      ),
      ProfileFieldError.yearOrder,
    );
    expect(
      validateEducationEntry(
        const Education(institution: 'U', degree: 'BSc', startYear: 2020, endYear: 2024),
        2026,
      ),
      isNull,
    );
  });

  test('employment end date must follow start date', () {
    expect(
      validateEmploymentEntry(
        Employment(
          title: 'Dev',
          companyName: 'Co',
          startDate: DateTime(2024, 5),
          endDate: DateTime(2024, 1),
        ),
      ),
      ProfileFieldError.dateOrder,
    );
  });

  test('project title required, link must be https', () {
    expect(validateProjectEntry(const Project(), 2026), ProfileFieldError.required);
    expect(
      validateProjectEntry(const Project(title: 'P', link: 'http://x.io'), 2026),
      ProfileFieldError.urlInvalid,
    );
  });

  test('cv: pdf up to 5 MB', () {
    expect(validateCvFile('application/pdf', 100), isNull);
    expect(validateCvFile('image/png', 100), ProfileFieldError.fileTypeInvalid);
    expect(
      validateCvFile('application/pdf', 5 * 1024 * 1024 + 1),
      ProfileFieldError.fileTooLarge,
    );
  });
}
