import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/education.dart';
import '../models/profile_field_error.dart';
import '../models/profile_states.dart';
import 'profile_validators.dart';
import 'section_list_controller.dart';

/// Academic qualifications. The verified mark is set by OCSAR staff in the database and
/// is never sent from here.
class EducationController extends SectionListController<Education> {
  @override
  Future<List<Education>> fetch() => repo.educationList();
  @override
  Future<void> persist(Education item) => repo.saveEducation(item);
  @override
  Future<void> remove(String id) => repo.deleteEducation(id);
  @override
  String? idOf(Education item) => item.id;
  @override
  ProfileFieldError? validate(Education item) =>
      validateEducationEntry(item, thisYear);
}

final educationControllerProvider =
    NotifierProvider<EducationController, SectionListState<Education>>(
      EducationController.new,
    );
