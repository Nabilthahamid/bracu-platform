import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../models/staff_models.dart';
import '../repositories/staff_repository.dart';

/// The signed-in person's role codes. The server enforces every staff action again;
/// this only decides what to show.
final myRolesProvider = FutureProvider<Set<String>>((ref) async {
  return ref.watch(staffRepositoryProvider).myRoles();
});

class StaffController extends Notifier<StaffState> {
  @override
  StaffState build() => const StaffState();

  StaffRepository get _repo => ref.read(staffRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, failure: null, reviewed: false);
    try {
      final pending = await _repo.pendingVerifications();
      state = state.copyWith(loading: false, pending: pending);
    } on DataException catch (e) {
      state = state.copyWith(loading: false, failure: e.failure);
    }
  }

  Future<void> review(String id, {required bool approve, String? note}) async {
    state = state.copyWith(failure: null, reviewed: false);
    try {
      await _repo.review(id, approve: approve, note: note);
      final pending = await _repo.pendingVerifications();
      state = state.copyWith(pending: pending, reviewed: true);
    } on DataException catch (e) {
      state = state.copyWith(failure: e.failure);
    }
  }
}

final staffControllerProvider = NotifierProvider<StaffController, StaffState>(
  StaffController.new,
);
