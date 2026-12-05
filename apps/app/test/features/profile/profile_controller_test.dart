import 'package:bracu_platform/core/errors.dart';
import 'package:bracu_platform/core/files/file_picker_service.dart';
import 'package:bracu_platform/core/links/link_opener.dart';
import 'package:bracu_platform/features/profile/controllers/completeness_controller.dart';
import 'package:bracu_platform/features/profile/controllers/cv_upload_controller.dart';
import 'package:bracu_platform/features/profile/controllers/education_controller.dart';
import 'package:bracu_platform/features/profile/controllers/member_profile_controller.dart';
import 'package:bracu_platform/features/profile/controllers/profile_controller.dart';
import 'package:bracu_platform/features/profile/controllers/references_controller.dart';
import 'package:bracu_platform/features/profile/controllers/skills_controller.dart';
import 'package:bracu_platform/features/profile/models/education.dart';
import 'package:bracu_platform/features/profile/models/field_visibility.dart';
import 'package:bracu_platform/features/profile/models/profile.dart';
import 'package:bracu_platform/features/profile/models/profile_bundle.dart';
import 'package:bracu_platform/features/profile/models/profile_field_error.dart';
import 'package:bracu_platform/features/profile/models/reference.dart';
import 'package:bracu_platform/features/profile/models/skill.dart';
import 'package:bracu_platform/features/profile/repositories/profile_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_file_picker.dart';
import '../../helpers/fake_profile_repository.dart';

class FakeLinkOpener implements LinkOpener {
  final opened = <String>[];
  @override
  Future<bool> open(String url) async {
    opened.add(url);
    return true;
  }
}

(ProviderContainer, FakeProfileRepository) make({FakeFilePicker? picker, FakeLinkOpener? opener}) {
  final repo = FakeProfileRepository();
  final c = ProviderContainer(
    overrides: [
      profileRepositoryProvider.overrideWithValue(repo),
      clockProvider.overrideWithValue(DateTime(2026, 12, 6)),
      if (picker != null) filePickerServiceProvider.overrideWithValue(picker),
      if (opener != null) linkOpenerProvider.overrideWithValue(opener),
    ],
  );
  addTearDown(c.dispose);
  return (c, repo);
}

void main() {
  group('ProfileController', () {
    test('load fills the bundle and the completeness bar', () async {
      final (c, repo) = make();
      repo.score = 55;
      repo.missing = ['cv', 'skills'];
      await c.read(profileControllerProvider.notifier).load();
      expect(c.read(profileControllerProvider).bundle?.profile?.userId, 'u1');
      final bar = c.read(completenessControllerProvider);
      expect(bar.score, 55);
      expect(bar.missing, ['cv', 'skills']);
    });

    test('a failed load keeps the failure', () async {
      final (c, repo) = make();
      repo.failNextWith = DataFailure.network;
      await c.read(profileControllerProvider.notifier).load();
      expect(c.read(profileControllerProvider).failure, DataFailure.network);
    });

    test('invalid personal form is refused before any call', () async {
      final (c, repo) = make();
      final ok = await c.read(profileControllerProvider.notifier).savePersonal(fullName: '');
      expect(ok, isFalse);
      expect(c.read(profileControllerProvider).fieldError, ProfileFieldError.required);
      expect(repo.calls.where((x) => x.startsWith('savePersonal')), isEmpty);
    });

    test('valid personal form saves and reloads', () async {
      final (c, repo) = make();
      final ok = await c
          .read(profileControllerProvider.notifier)
          .savePersonal(fullName: 'Rafi A', headline: 'Student');
      expect(ok, isTrue);
      expect(repo.calls, contains('savePersonal:Rafi A'));
      final s = c.read(profileControllerProvider);
      expect(s.saved, isTrue);
      expect(s.bundle?.profile?.fullName, 'Rafi A');
    });

    test('contact with an http link is refused', () async {
      final (c, repo) = make();
      final ok = await c
          .read(profileControllerProvider.notifier)
          .saveContact(linkedin: 'http://linkedin.com/in/x');
      expect(ok, isFalse);
      expect(repo.calls, isNot(contains('saveContact')));
    });

    test('visibility levels reach the repository', () async {
      final (c, repo) = make();
      await c.read(profileControllerProvider.notifier).saveVisibility({
        'phone': FieldLevel.hidden,
      }, profile: ProfileVisibility.private);
      expect(repo.levels['phone'], FieldLevel.hidden);
      expect(repo.profile?.visibility, ProfileVisibility.private);
    });

    test('photo must be png or jpg', () async {
      final (c, repo) = make();
      final ok = await c.read(profileControllerProvider.notifier).uploadPhoto(fakePdf());
      expect(ok, isFalse);
      expect(repo.calls.where((x) => x.startsWith('upload')), isEmpty);
    });
  });

  group('list sections', () {
    test('education: validate, add, edit, delete', () async {
      final (c, repo) = make();
      final n = c.read(educationControllerProvider.notifier);
      expect(await n.save(const Education()), isFalse);
      expect(c.read(educationControllerProvider).fieldError, ProfileFieldError.required);

      expect(await n.save(const Education(institution: 'BRAC University', degree: 'BSc')), isTrue);
      expect(c.read(educationControllerProvider).items.single.id, isNotNull);

      final saved = c.read(educationControllerProvider).items.single;
      await n.save(saved.copyWith(degree: 'MSc'));
      expect(c.read(educationControllerProvider).items.single.degree, 'MSc');

      await n.delete(saved.id!);
      expect(c.read(educationControllerProvider).items, isEmpty);
      expect(repo.calls, contains('deleteEducation:${saved.id}'));
    });

    test('references load and save', () async {
      final (c, repo) = make();
      final n = c.read(referencesControllerProvider.notifier);
      expect(await n.save(const Reference()), isFalse);
      expect(await n.save(const Reference(name: 'Dr Fake', contact: 'fake@example.test')), isTrue);
      expect(repo.references.single.name, 'Dr Fake');
    });

    test('a failure is kept and saving stops', () async {
      final (c, repo) = make();
      repo.failNextWith = DataFailure.permissionDenied;
      final ok = await c
          .read(educationControllerProvider.notifier)
          .save(const Education(institution: 'U', degree: 'BSc'));
      expect(ok, isFalse);
      final s = c.read(educationControllerProvider);
      expect(s.failure, DataFailure.permissionDenied);
      expect(s.saving, isFalse);
    });
  });

  group('skills', () {
    test('search hides skills already chosen, add stores level 1/3/5', () async {
      final (c, repo) = make();
      final n = c.read(skillsControllerProvider.notifier);
      await n.load();
      expect(n.search('py').map((s) => s.name), ['Python']);
      await n.add('s1', SkillLevel.expert);
      expect(repo.calls, contains('addSkill:s1:5'));
      expect(n.search('py'), isEmpty);
    });

    test('the 31st skill is refused', () async {
      final (c, repo) = make();
      repo.catalog = [for (var i = 0; i < 31; i++) Skill(id: 'k$i', name: 'Skill $i')];
      repo.mine = [for (var i = 0; i < maxSkills; i++) UserSkill(skill: repo.catalog[i], level: 3)];
      final n = c.read(skillsControllerProvider.notifier);
      await n.load();
      expect(await n.add('k30', SkillLevel.beginner), isFalse);
      expect(c.read(skillsControllerProvider).fieldError, ProfileFieldError.tooManySkills);
    });
  });

  group('CV upload', () {
    test('a non-PDF is refused and never uploaded', () async {
      final (c, repo) = make();
      final ok = await c.read(cvUploadControllerProvider.notifier).upload(fakePdf(name: 'a.png'));
      expect(ok, isFalse);
      expect(c.read(cvUploadControllerProvider).fieldError, ProfileFieldError.fileTypeInvalid);
      expect(repo.lastUpload, isNull);
    });

    test('a file over 5 MB is refused', () async {
      final (c, repo) = make();
      final ok = await c
          .read(cvUploadControllerProvider.notifier)
          .upload(fakePdf(size: 5 * 1024 * 1024 + 1));
      expect(ok, isFalse);
      expect(c.read(cvUploadControllerProvider).fieldError, ProfileFieldError.fileTooLarge);
      expect(repo.lastUpload, isNull);
    });

    test('a PDF uploads as kind cv; open uses a signed link, not a stored URL', () async {
      final opener = FakeLinkOpener();
      final picker = FakeFilePicker(fakePdf());
      final (c, repo) = make(picker: picker, opener: opener);
      final n = c.read(cvUploadControllerProvider.notifier);
      expect(await n.pickAndUpload(), isTrue);
      expect(picker.lastExtensions, ['pdf']);
      expect(repo.lastUploadKind, 'cv');
      expect(await n.open(), isTrue);
      expect(opener.opened.single, startsWith('https://signed.example/'));
      expect(repo.calls.any((x) => x.startsWith('signed:')), isTrue);
    });

    test('open with no CV does nothing', () async {
      final opener = FakeLinkOpener();
      final (c, _) = make(opener: opener);
      expect(await c.read(cvUploadControllerProvider.notifier).open(), isFalse);
      expect(opener.opened, isEmpty);
    });
  });

  group('another member', () {
    test('shows exactly what the server returned', () async {
      final (c, repo) = make();
      repo.member = const ProfileBundle(
        profile: Profile(userId: 'u2', fullName: 'Other Member', phone: null),
      );
      final p = memberProfileControllerProvider('u2');
      await c.read(p.notifier).load();
      expect(repo.calls, contains('memberProfile:u2'));
      expect(c.read(p).bundle?.profile?.phone, isNull);
      expect(c.read(p).bundle?.references, isEmpty);
    });
  });
}
