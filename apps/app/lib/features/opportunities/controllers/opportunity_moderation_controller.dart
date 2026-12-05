import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/opportunity_error.dart';
import '../models/opportunity_states.dart';
import '../repositories/opportunity_repository.dart';

/// Staff queue: flagged posts first, then by scam score. Approve, reject (reason required) or hold.
class OpportunityModerationController extends Notifier<ModerationState> {
  @override
  ModerationState build() => const ModerationState();

  OpportunityRepository get _repo => ref.read(opportunityRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final items = await _repo.queue();
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, items: items);
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<bool> approve(String id) => _decide(id, 'approve');
  Future<bool> hold(String id) => _decide(id, 'hold');

  /// A reason is required; an empty one is refused here and again by the server.
  Future<bool> reject(String id, String reason) {
    if (reason.trim().isEmpty) {
      state = state.copyWith(error: const Invalid('reason'));
      return Future.value(false);
    }
    return _decide(id, 'reject', reason: reason.trim());
  }

  Future<bool> _decide(String id, String action, {String? reason}) async {
    state = state.copyWith(busy: true, error: null);
    try {
      await _repo.review(id, action, reason: reason);
      final items = await _repo.queue();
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

final opportunityModerationControllerProvider =
    NotifierProvider<OpportunityModerationController, ModerationState>(
      OpportunityModerationController.new,
    );
