import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/opportunity_error.dart';
import '../models/opportunity_states.dart';
import '../repositories/opportunity_repository.dart';

const postingModes = ['verified_users', 'alumni_and_staff', 'staff_only'];

/// The setting that says who may post: any verified member, alumni and staff, or staff only.
class PostingSettingController extends Notifier<PostingSettingState> {
  @override
  PostingSettingState build() => const PostingSettingState();

  OpportunityRepository get _repo => ref.read(opportunityRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final v = await _repo.postingSetting();
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, value: v);
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<bool> save(String value) async {
    state = state.copyWith(saved: false, error: null);
    try {
      await _repo.setPostingSetting(value);
      if (!ref.mounted) return true;
      state = state.copyWith(value: value, saved: true);
      return true;
    } on OpportunityError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(error: e);
      return false;
    }
  }
}

final postingSettingControllerProvider =
    NotifierProvider<PostingSettingController, PostingSettingState>(PostingSettingController.new);
