import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/links/link_opener.dart';
import '../../opportunities/models/opportunity_error.dart';
import '../models/referral_states.dart';
import '../models/referral_status.dart';
import '../repositories/referral_repository.dart';

/// The alumnus's inbox: accept as referred, decline, then update progress. The resume opens
/// only through a 60-second link and only while the request is open.
class ReferralInboxController extends Notifier<ReferralListState> {
  @override
  ReferralListState build() => const ReferralListState();

  ReferralRepository get _repo => ref.read(referralRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final items = await _repo.inbox();
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, items: items);
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<bool> move(String id, ReferralStatus to, {String? note}) async {
    state = state.copyWith(busy: true, error: null);
    try {
      await _repo.transition(id, to, note: note);
      final items = await _repo.inbox();
      if (!ref.mounted) return true;
      state = state.copyWith(busy: false, items: items);
      return true;
    } on OpportunityError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, error: e);
      return false;
    }
  }

  Future<bool> openResume(String id) async {
    try {
      final url = await _repo.resumeLink(id);
      return await ref.read(linkOpenerProvider).open(url);
    } on OpportunityError catch (e) {
      if (ref.mounted) state = state.copyWith(error: e);
      return false;
    }
  }
}

final referralInboxControllerProvider =
    NotifierProvider<ReferralInboxController, ReferralListState>(ReferralInboxController.new);
