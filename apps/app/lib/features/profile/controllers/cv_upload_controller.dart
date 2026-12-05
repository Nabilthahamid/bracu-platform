import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../../../core/files/file_picker_service.dart';
import '../../../core/links/link_opener.dart';
import '../models/profile_states.dart';
import '../repositories/profile_repository.dart';
import 'profile_controller.dart';
import 'profile_validators.dart';

/// CV upload: PDF only, up to 5 MB, stored privately and opened only through a link that
/// works for 60 seconds. (Reading the CV to fill in the profile is the separate resume
/// import, which is unchanged.)
class CvUploadController extends Notifier<CvState> {
  @override
  CvState build() => const CvState();

  ProfileRepository get _repo => ref.read(profileRepositoryProvider);

  /// Asks the person for a PDF, checks it, uploads it, and refreshes the profile.
  Future<bool> pickAndUpload() async {
    final file = await ref
        .read(filePickerServiceProvider)
        .pickDocument(extensions: const ['pdf']);
    if (file == null) return false;
    return upload(file);
  }

  Future<bool> upload(PickedFile file) async {
    final bad = validateCvFile(file.mime, file.bytes.length);
    if (bad != null) {
      state = state.copyWith(fieldError: bad, uploaded: false);
      return false;
    }
    state = state.copyWith(
      uploading: true,
      uploaded: false,
      fieldError: null,
      failure: null,
    );
    try {
      final id = await _repo.uploadProfileFile('cv', file);
      await ref.read(profileControllerProvider.notifier).refresh();
      if (!ref.mounted) return true;
      state = state.copyWith(uploading: false, uploaded: true, fileId: id);
      return true;
    } on DataException catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(uploading: false, failure: e.failure);
      return false;
    }
  }

  /// Opens the CV through a fresh 60-second link. Returns false when there is no CV.
  Future<bool> open() async {
    final id =
        state.fileId ??
        ref.read(profileControllerProvider).bundle?.profile?.cvFileId;
    if (id == null) return false;
    try {
      final url = await _repo.signedFileUrl(id);
      return await ref.read(linkOpenerProvider).open(url);
    } on DataException catch (e) {
      state = state.copyWith(failure: e.failure);
      return false;
    }
  }
}

final cvUploadControllerProvider =
    NotifierProvider<CvUploadController, CvState>(CvUploadController.new);
