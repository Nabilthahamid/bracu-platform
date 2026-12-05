import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/profile_field_error.dart';
import '../models/profile_states.dart';
import '../models/reference.dart';
import 'profile_validators.dart';
import 'section_list_controller.dart';

/// References. Only the owner and OCSAR staff can ever read these rows.
class ReferencesController extends SectionListController<Reference> {
  @override
  Future<List<Reference>> fetch() => repo.referenceList();
  @override
  Future<void> persist(Reference item) => repo.saveReference(item);
  @override
  Future<void> remove(String id) => repo.deleteReference(id);
  @override
  String? idOf(Reference item) => item.id;
  @override
  ProfileFieldError? validate(Reference item) => validateReferenceEntry(item);
}

final referencesControllerProvider =
    NotifierProvider<ReferencesController, SectionListState<Reference>>(
      ReferencesController.new,
    );
