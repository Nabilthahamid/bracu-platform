import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../models/profile_states.dart';
import '../repositories/profile_repository.dart';

/// Another member's profile. The server removes every field they marked hidden and never
/// sends references or a CV, so there is nothing for the screen to hide.
class MemberProfileController extends Notifier<MemberProfileState> {
  MemberProfileController(this.userId);
  final String userId;

  @override
  MemberProfileState build() => const MemberProfileState();

  Future<void> load() async {
    state = state.copyWith(loading: true, failure: null);
    try {
      final b = await ref.read(profileRepositoryProvider).memberProfile(userId);
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, bundle: b);
    } on DataException catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, failure: e.failure);
    }
  }
}

final memberProfileControllerProvider =
    NotifierProvider.family<MemberProfileController, MemberProfileState, String>(
      MemberProfileController.new,
    );
