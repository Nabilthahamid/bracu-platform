import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../models/profile_field_error.dart';
import '../models/skill.dart';
import '../repositories/profile_repository.dart';
import 'profile_controller.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'skills_controller.freezed.dart';

@freezed
abstract class SkillsState with _$SkillsState {
  const factory SkillsState({
    @Default(true) bool loading,
    @Default(false) bool saving,
    @Default([]) List<UserSkill> items,
    @Default([]) List<Skill> catalog,
    DataFailure? failure,
    ProfileFieldError? fieldError,
  }) = _SkillsState;
}

/// A searchable picker over the shared skill catalogue, at most 30 skills per person.
class SkillsController extends Notifier<SkillsState> {
  @override
  SkillsState build() => const SkillsState();

  ProfileRepository get _repo => ref.read(profileRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, failure: null);
    try {
      final mine = await _repo.mySkills();
      final catalog = await _repo.skillCatalog();
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, items: mine, catalog: catalog);
    } on DataException catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, failure: e.failure);
    }
  }

  /// Catalogue skills whose name contains [query] and that are not already chosen.
  List<Skill> search(String query) {
    final q = query.trim().toLowerCase();
    final have = state.items.map((e) => e.skill.id).toSet();
    return state.catalog
        .where((s) => !have.contains(s.id))
        .where((s) => q.isEmpty || s.name.toLowerCase().contains(q))
        .take(20)
        .toList();
  }

  Future<bool> add(String skillId, SkillLevel level) async {
    final already = state.items.any((e) => e.skill.id == skillId);
    if (!already && state.items.length >= maxSkills) {
      state = state.copyWith(fieldError: ProfileFieldError.tooManySkills);
      return false;
    }
    return _run(() => _repo.addSkill(skillId, level.value));
  }

  Future<bool> remove(String skillId) => _run(() => _repo.removeSkill(skillId));

  Future<bool> _run(Future<void> Function() action) async {
    state = state.copyWith(saving: true, failure: null, fieldError: null);
    try {
      await action();
      final mine = await _repo.mySkills();
      if (!ref.mounted) return true;
      state = state.copyWith(saving: false, items: mine);
      await ref.read(profileControllerProvider.notifier).refresh();
      return true;
    } on DataException catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(saving: false, failure: e.failure);
      return false;
    }
  }
}

final skillsControllerProvider =
    NotifierProvider<SkillsController, SkillsState>(SkillsController.new);
