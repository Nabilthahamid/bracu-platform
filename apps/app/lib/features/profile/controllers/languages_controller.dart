import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/language_skill.dart';
import '../models/profile_field_error.dart';
import '../models/profile_states.dart';
import 'profile_validators.dart';
import 'section_list_controller.dart';

/// Languages with read, write and speak levels.
class LanguagesController extends SectionListController<LanguageSkill> {
  @override
  Future<List<LanguageSkill>> fetch() => repo.languageList();
  @override
  Future<void> persist(LanguageSkill item) => repo.saveLanguage(item);
  @override
  Future<void> remove(String id) => repo.deleteLanguage(id);
  @override
  String? idOf(LanguageSkill item) => item.id;
  @override
  ProfileFieldError? validate(LanguageSkill item) => validateLanguageEntry(item);
}

final languagesControllerProvider =
    NotifierProvider<LanguagesController, SectionListState<LanguageSkill>>(
      LanguagesController.new,
    );
