import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../opportunities/models/opportunity_error.dart';
import '../models/referral_states.dart';
import '../models/referral_status.dart';
import '../repositories/referral_repository.dart';

/// The student's requests, each with a timeline. The only action is Withdraw.
class MyReferralsController extends Notifier<ReferralListState> {
  @override
  ReferralListState build() => const ReferralListState();

  ReferralRepository get _repo => ref.read(referralRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final items = await _repo.myReferrals();
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, items: items);
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<bool> withdraw(String id, {String? note}) async {
    state = state.copyWith(busy: true, error: null);
    try {
      await _repo.transition(id, ReferralStatus.withdrawn, note: note);
      final items = await _repo.myReferrals();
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

final myReferralsControllerProvider =
    NotifierProvider<MyReferralsController, ReferralListState>(MyReferralsController.new);
