import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../models/profile_models.dart';
import '../repositories/profile_repository.dart';
import 'profile_validators.dart';

/// Overridable in tests so "this year" is fixed.
final clockYearProvider = Provider<int>((ref) => DateTime.now().year);

class ProfileController extends Notifier<ProfileState> {
  @override
  ProfileState build() => const ProfileState();

  ProfileRepository get _repo => ref.read(profileRepositoryProvider);
  int get _year => ref.read(clockYearProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, failure: null, fieldError: null);
    try {
      final results = await Future.wait([
        _repo.getMyProfile(),
        _repo.education(),
        _repo.work(),
        _repo.mySkills(),
        _repo.skillCatalog(),
      ]);
      state = state.copyWith(
        loading: false,
        profile: results[0] as Profile?,
        education: results[1] as List<EducationEntry>,
        work: results[2] as List<WorkEntry>,
        skills: results[3] as List<UserSkill>,
        catalog: results[4] as List<Skill>,
      );
    } on DataException catch (e) {
      state = state.copyWith(loading: false, failure: e.failure);
    }
  }

  Future<void> save({
    String? headline,
    String? bio,
    int? batchYear,
    String? city,
    String? country,
    String? linkedin,
    String? github,
    required ProfileVisibility visibility,
  }) async {
    final bad = validateProfileForm(
      headline: headline,
      bio: bio,
      batchYear: batchYear,
      linkedin: linkedin,
      github: github,
      thisYear: _year,
    );
    if (bad != null) {
      state = state.copyWith(fieldError: bad, saved: false);
      return;
    }
    String? clean(String? v) =>
        (v == null || v.trim().isEmpty) ? null : v.trim();
    state = state.copyWith(
      saving: true,
      saved: false,
      failure: null,
      fieldError: null,
    );
    try {
      await _repo.saveProfile(
        Profile(
          userId: state.profile?.userId ?? '',
          headline: clean(headline),
          bio: clean(bio),
          batchYear: batchYear,
          currentCity: clean(city),
          currentCountry: clean(country),
          linkedinUrl: clean(linkedin),
          githubUrl: clean(github),
          visibility: visibility,
        ),
      );
      final fresh = await _repo.getMyProfile();
      state = state.copyWith(saving: false, saved: true, profile: fresh);
    } on DataException catch (e) {
      state = state.copyWith(saving: false, failure: e.failure);
    }
  }

  Future<void> _mutate(Future<void> Function() action) async {
    state = state.copyWith(failure: null, fieldError: null, saved: false);
    try {
      await action();
      await load();
    } on DataException catch (e) {
      state = state.copyWith(loading: false, failure: e.failure);
    }
  }

  Future<void> addEducation({
    String? institution,
    String? degree,
    String? field,
    int? startYear,
    int? endYear,
  }) async {
    if ((institution ?? '').trim().isEmpty) {
      state = state.copyWith(fieldError: ProfileFieldError.required);
      return;
    }
    final bad = validateEducation(
      start: startYear,
      end: endYear,
      thisYear: _year,
    );
    if (bad != null) {
      state = state.copyWith(fieldError: bad);
      return;
    }
    await _mutate(
      () => _repo.addEducation(
        institution: institution!.trim(),
        degree: degree?.trim(),
        field: field?.trim(),
        startYear: startYear,
        endYear: endYear,
      ),
    );
  }

  Future<void> deleteEducation(String id) =>
      _mutate(() => _repo.deleteEducation(id));

  Future<void> addWork({
    required String title,
    String? companyName,
    bool isCurrent = false,
    String? description,
  }) async {
    if (title.trim().isEmpty) {
      state = state.copyWith(fieldError: ProfileFieldError.required);
      return;
    }
    await _mutate(
      () => _repo.addWork(
        title: title.trim(),
        companyName: companyName,
        isCurrent: isCurrent,
        description: description?.trim(),
      ),
    );
  }

  Future<void> deleteWork(String id) => _mutate(() => _repo.deleteWork(id));

  Future<void> addSkill(String skillId, int level) async {
    if (level < 1 || level > 5) {
      state = state.copyWith(fieldError: ProfileFieldError.yearInvalid);
      return;
    }
    await _mutate(() => _repo.addSkill(skillId, level));
  }

  Future<void> removeSkill(String skillId) =>
      _mutate(() => _repo.removeSkill(skillId));

  void clearMessages() =>
      state = state.copyWith(failure: null, fieldError: null, saved: false);
}

final profileControllerProvider =
    NotifierProvider<ProfileController, ProfileState>(ProfileController.new);
