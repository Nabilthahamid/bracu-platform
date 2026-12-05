import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/employment.dart';
import '../models/profile_field_error.dart';
import '../models/profile_states.dart';
import 'profile_validators.dart';
import 'section_list_controller.dart';

/// Employment history.
class EmploymentController extends SectionListController<Employment> {
  @override
  Future<List<Employment>> fetch() => repo.employmentList();
  @override
  Future<void> persist(Employment item) => repo.saveEmployment(item);
  @override
  Future<void> remove(String id) => repo.deleteEmployment(id);
  @override
  String? idOf(Employment item) => item.id;
  @override
  ProfileFieldError? validate(Employment item) => validateEmploymentEntry(item);
}

final employmentControllerProvider =
    NotifierProvider<EmploymentController, SectionListState<Employment>>(
      EmploymentController.new,
    );
