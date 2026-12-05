import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../models/profile_field_error.dart';
import '../models/profile_states.dart';
import '../repositories/profile_repository.dart';
import 'profile_controller.dart';

/// Shared behaviour of every list section: load, validate, add or edit, delete. Each section
/// is a small subclass that says which repository calls and which checks to use. After a
/// change the profile screen is refreshed so the completeness bar stays right.
abstract class SectionListController<T> extends Notifier<SectionListState<T>> {
  @override
  SectionListState<T> build() => SectionListState<T>();

  ProfileRepository get repo => ref.read(profileRepositoryProvider);
  int get thisYear => ref.read(clockProvider).year;

  Future<List<T>> fetch();
  Future<void> persist(T item);
  Future<void> remove(String id);
  String? idOf(T item);
  ProfileFieldError? validate(T item);

  Future<void> load() async {
    state = state.copyWith(loading: true, failure: null);
    try {
      final items = await fetch();
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, items: items);
    } on DataException catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, failure: e.failure);
    }
  }

  /// Adds the item, or updates it when it already has an id. Returns true on success.
  Future<bool> save(T item) async {
    final bad = validate(item);
    if (bad != null) {
      state = state.copyWith(fieldError: bad, saved: false);
      return false;
    }
    return _run(() => persist(item));
  }

  Future<bool> delete(String id) => _run(() => remove(id));

  Future<bool> _run(Future<void> Function() action) async {
    state = state.copyWith(
      saving: true,
      saved: false,
      failure: null,
      fieldError: null,
    );
    try {
      await action();
      final items = await fetch();
      if (!ref.mounted) return true;
      state = state.copyWith(saving: false, saved: true, items: items);
      await ref.read(profileControllerProvider.notifier).refresh();
      return true;
    } on DataException catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(saving: false, failure: e.failure);
      return false;
    }
  }

  void clearMessages() =>
      state = state.copyWith(failure: null, fieldError: null, saved: false);
}
