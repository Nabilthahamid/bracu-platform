import 'package:bracu_platform/core/errors.dart';
import 'package:bracu_platform/features/profile/controllers/profile_controller.dart';
import 'package:bracu_platform/features/profile/models/profile_models.dart';
import 'package:bracu_platform/features/profile/repositories/profile_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_profile_repository.dart';

(ProviderContainer, FakeProfileRepository) make() {
  final repo = FakeProfileRepository();
  final c = ProviderContainer(
    overrides: [
      profileRepositoryProvider.overrideWithValue(repo),
      clockYearProvider.overrideWithValue(2026),
    ],
  );
  addTearDown(c.dispose);
  return (c, repo);
}

void main() {
  test('load fills profile, lists and catalogue', () async {
    final (c, repo) = make();
    repo.edu = const [EducationEntry(id: 'e', institution: 'U')];
    await c.read(profileControllerProvider.notifier).load();
    final s = c.read(profileControllerProvider);
    expect(s.loading, isFalse);
    expect(s.profile?.userId, 'u1');
    expect(s.education.single.institution, 'U');
    expect(s.catalog.length, 2);
  });

  test('load failure becomes state, not a crash', () async {
    final (c, repo) = make();
    repo.failNextWith = DataFailure.network;
    await c.read(profileControllerProvider.notifier).load();
    expect(c.read(profileControllerProvider).failure, DataFailure.network);
    expect(c.read(profileControllerProvider).loading, isFalse);
  });

  group('save', () {
    test('trims, turns blanks into null and marks saved', () async {
      final (c, repo) = make();
      await c
          .read(profileControllerProvider.notifier)
          .save(
            headline: '  Engineer ',
            bio: '   ',
            batchYear: 2022,
            visibility: ProfileVisibility.private,
          );
      expect(repo.lastSaved?.headline, 'Engineer');
      expect(repo.lastSaved?.bio, isNull);
      expect(repo.lastSaved?.visibility, ProfileVisibility.private);
      expect(c.read(profileControllerProvider).saved, isTrue);
    });

    test('invalid input never reaches the repository', () async {
      final (c, repo) = make();
      await c
          .read(profileControllerProvider.notifier)
          .save(
            linkedin: 'http://insecure.example',
            visibility: ProfileVisibility.bracuOnly,
          );
      expect(
        c.read(profileControllerProvider).fieldError,
        ProfileFieldError.urlInvalid,
      );
      expect(repo.calls, isEmpty);
    });

    test('server refusal is shown and not marked saved', () async {
      final (c, repo) = make();
      repo.failNextWith = DataFailure.permissionDenied;
      await c
          .read(profileControllerProvider.notifier)
          .save(visibility: ProfileVisibility.bracuOnly);
      final s = c.read(profileControllerProvider);
      expect(s.failure, DataFailure.permissionDenied);
      expect(s.saved, isFalse);
      expect(s.saving, isFalse);
    });
  });

  group('education', () {
    test('institution is required', () async {
      final (c, repo) = make();
      await c
          .read(profileControllerProvider.notifier)
          .addEducation(institution: '  ');
      expect(
        c.read(profileControllerProvider).fieldError,
        ProfileFieldError.required,
      );
      expect(repo.calls, isEmpty);
    });

    test('end year before start year is refused', () async {
      final (c, repo) = make();
      await c
          .read(profileControllerProvider.notifier)
          .addEducation(institution: 'U', startYear: 2020, endYear: 2019);
      expect(
        c.read(profileControllerProvider).fieldError,
        ProfileFieldError.yearOrder,
      );
      expect(repo.calls, isEmpty);
    });

    test('add then delete refreshes the list', () async {
      final (c, repo) = make();
      final n = c.read(profileControllerProvider.notifier);
      await n.addEducation(
        institution: ' Fake U ',
        startYear: 2015,
        endYear: 2019,
      );
      expect(
        c.read(profileControllerProvider).education.single.institution,
        'Fake U',
      );
      await n.deleteEducation('e0');
      expect(c.read(profileControllerProvider).education, isEmpty);
      expect(repo.calls, ['addEducation:Fake U', 'deleteEducation:e0']);
    });
  });

  group('work and skills', () {
    test('job title is required', () async {
      final (c, repo) = make();
      await c.read(profileControllerProvider.notifier).addWork(title: ' ');
      expect(
        c.read(profileControllerProvider).fieldError,
        ProfileFieldError.required,
      );
      expect(repo.calls, isEmpty);
    });

    test('add work then delete', () async {
      final (c, _) = make();
      final n = c.read(profileControllerProvider.notifier);
      await n.addWork(title: 'Engineer', companyName: 'Fake Ltd');
      expect(
        c.read(profileControllerProvider).work.single.companyName,
        'Fake Ltd',
      );
      await n.deleteWork('w0');
      expect(c.read(profileControllerProvider).work, isEmpty);
    });

    test('skill level must be 1 to 5', () async {
      final (c, repo) = make();
      final n = c.read(profileControllerProvider.notifier);
      await n.addSkill('s1', 9);
      expect(repo.calls, isEmpty);
      await n.addSkill('s1', 4);
      expect(c.read(profileControllerProvider).skills.single.level, 4);
      await n.removeSkill('s1');
      expect(c.read(profileControllerProvider).skills, isEmpty);
    });
  });

  test('clearMessages resets feedback', () async {
    final (c, _) = make();
    final n = c.read(profileControllerProvider.notifier);
    await n.save(headline: 'x' * 300, visibility: ProfileVisibility.bracuOnly);
    n.clearMessages();
    expect(c.read(profileControllerProvider).fieldError, isNull);
  });
}
