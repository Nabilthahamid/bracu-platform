import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../../../core/files/file_picker_service.dart';
import '../models/field_visibility.dart';
import '../models/profile.dart';
import '../models/profile_field_error.dart';
import '../models/profile_states.dart';
import '../repositories/profile_repository.dart';
import 'completeness_controller.dart';
import 'profile_validators.dart';

/// Overridable in tests so "now" is fixed.
final clockProvider = Provider<DateTime>((ref) => DateTime.now());

/// The signed-in person's profile: one load for the whole screen, and the saves for the
/// single-form sections (personal, contact, objective) and the field visibility settings.
/// List sections have their own controllers.
class ProfileController extends Notifier<ProfileState> {
  @override
  ProfileState build() => const ProfileState();

  ProfileRepository get _repo => ref.read(profileRepositoryProvider);
  DateTime get _now => ref.read(clockProvider);

  /// Loads everything in one call. [silent] keeps the screen as it is while refreshing.
  Future<void> load({bool silent = false}) async {
    if (!silent) state = state.copyWith(loading: true, failure: null);
    try {
      final bundle = await _repo.loadBundle();
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, bundle: bundle, failure: null);
      ref
          .read(completenessControllerProvider.notifier)
          .set(bundle.score, bundle.missing);
      await _loadPhoto(bundle.profile?.avatarFileId);
    } on DataException catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, failure: e.failure);
    }
  }

  Future<void> refresh() => load(silent: true);

  Future<void> _loadPhoto(String? fileId) async {
    if (fileId == null) {
      if (state.photoUrl != null) state = state.copyWith(photoUrl: null);
      return;
    }
    try {
      final url = await _repo.signedFileUrl(fileId);
      if (ref.mounted) state = state.copyWith(photoUrl: url);
    } on DataException {
      // No photo is shown; the initial letter is used instead.
    }
  }

  Future<bool> _save(Future<void> Function() action) async {
    state = state.copyWith(
      saving: true,
      saved: false,
      failure: null,
      fieldError: null,
    );
    try {
      await action();
      await refresh();
      if (!ref.mounted) return true;
      state = state.copyWith(saving: false, saved: true);
      return true;
    } on DataException catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(saving: false, failure: e.failure);
      return false;
    }
  }

  bool _refuse(ProfileFieldError? bad) {
    if (bad == null) return false;
    state = state.copyWith(fieldError: bad, saved: false);
    return true;
  }

  Future<bool> savePersonal({
    required String fullName,
    String? headline,
    DateTime? dateOfBirth,
    String? gender,
    String? nationality,
    String? religion,
    String? bloodGroup,
    String? bio,
  }) async {
    if (_refuse(
      validatePersonal(
        fullName: fullName,
        bio: bio,
        dateOfBirth: dateOfBirth,
        now: _now,
      ),
    )) {
      return false;
    }
    return _save(
      () => _repo.savePersonal(
        fullName: fullName,
        headline: headline,
        dateOfBirth: dateOfBirth,
        gender: gender,
        nationality: nationality,
        religion: religion,
        bloodGroup: bloodGroup,
        bio: bio,
      ),
    );
  }

  Future<bool> saveContact({
    String? contactEmail,
    String? phone,
    String? city,
    String? country,
    String? linkedin,
    String? github,
    String? portfolio,
  }) async {
    if (_refuse(
      validateContact(
        email: contactEmail,
        phone: phone,
        linkedin: linkedin,
        github: github,
        portfolio: portfolio,
      ),
    )) {
      return false;
    }
    return _save(
      () => _repo.saveContact(
        contactEmail: contactEmail,
        phone: phone,
        city: city,
        country: country,
        linkedin: linkedin,
        github: github,
        portfolio: portfolio,
      ),
    );
  }

  Future<bool> saveObjective({
    String? objective,
    required List<String> openTo,
  }) async {
    if (_refuse(validateObjective(objective))) return false;
    return _save(
      () => _repo.saveObjective(objective: objective, openTo: openTo),
    );
  }

  Future<bool> saveVisibility(
    Map<String, FieldLevel> levels, {
    ProfileVisibility? profile,
  }) => _save(() async {
    await _repo.saveFieldVisibility(levels);
    if (profile != null) await _repo.setProfileVisibility(profile);
  });

  /// Photo: png or jpg up to 2 MB. The file is registered by the database.
  Future<bool> uploadPhoto(PickedFile file) async {
    if (_refuse(validatePhotoFile(file.mime, file.bytes.length))) return false;
    return _save(() => _repo.uploadProfileFile('avatar', file));
  }

  void clearMessages() =>
      state = state.copyWith(failure: null, fieldError: null, saved: false);
}

final profileControllerProvider =
    NotifierProvider<ProfileController, ProfileState>(ProfileController.new);
