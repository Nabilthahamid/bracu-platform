import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../opportunities/models/opportunity_error.dart';
import '../models/referral_states.dart';
import '../repositories/referral_repository.dart';

/// Staff: offers waiting for a placement, and placements waiting for verification. Only a
/// verified placement is ever counted.
class PlacementReviewController extends Notifier<PlacementReviewState> {
  @override
  PlacementReviewState build() => const PlacementReviewState();

  ReferralRepository get _repo => ref.read(referralRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final items = await _repo.placementQueue();
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, items: items);
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<bool> create(String referralId) => _run(() => _repo.createPlacement(referralId));
  Future<bool> verify(String placementId) => _run(() => _repo.verifyPlacement(placementId));

  Future<bool> _run(Future<void> Function() action) async {
    state = state.copyWith(busy: true, error: null);
    try {
      await action();
      final items = await _repo.placementQueue();
      if (!ref.mounted) return true;
      state = state.copyWith(busy: false, items: items);
      return true;
    } on OpportunityError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, error: e);
      return false;
    }
  }
}

final placementReviewControllerProvider =
    NotifierProvider<PlacementReviewController, PlacementReviewState>(PlacementReviewController.new);
