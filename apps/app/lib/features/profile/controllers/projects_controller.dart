import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/profile_field_error.dart';
import '../models/profile_states.dart';
import '../models/project.dart';
import 'profile_validators.dart';
import 'section_list_controller.dart';

/// Projects and achievements.
class ProjectsController extends SectionListController<Project> {
  @override
  Future<List<Project>> fetch() => repo.projectList();
  @override
  Future<void> persist(Project item) => repo.saveProject(item);
  @override
  Future<void> remove(String id) => repo.deleteProject(id);
  @override
  String? idOf(Project item) => item.id;
  @override
  ProfileFieldError? validate(Project item) =>
      validateProjectEntry(item, thisYear);
}

final projectsControllerProvider =
    NotifierProvider<ProjectsController, SectionListState<Project>>(
      ProjectsController.new,
    );
