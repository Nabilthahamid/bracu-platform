import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../../../core/files/file_picker_service.dart';
import '../models/profile_field_error.dart';
import '../models/profile_states.dart';
import '../models/training.dart';
import 'profile_validators.dart';
import 'section_list_controller.dart';

/// Training and certificates. A certificate file is optional (pdf, png or jpg, 5 MB).
class TrainingController extends SectionListController<Training> {
  @override
  Future<List<Training>> fetch() => repo.trainingList();
  @override
  Future<void> persist(Training item) => repo.saveTraining(item);
  @override
  Future<void> remove(String id) => repo.deleteTraining(id);
  @override
  String? idOf(Training item) => item.id;
  @override
  ProfileFieldError? validate(Training item) =>
      validateTrainingEntry(item, thisYear);

  /// Uploads a certificate and returns its file id (to put on the training), or null.
  Future<String?> uploadCertificate(PickedFile file) async {
    final bad = validateCertificateFile(file.mime, file.bytes.length);
    if (bad != null) {
      state = state.copyWith(fieldError: bad);
      return null;
    }
    try {
      return await repo.uploadProfileFile('certificate', file);
    } on DataException catch (e) {
      state = state.copyWith(failure: e.failure);
      return null;
    }
  }
}

final trainingControllerProvider =
    NotifierProvider<TrainingController, SectionListState<Training>>(
      TrainingController.new,
    );
