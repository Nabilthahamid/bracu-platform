import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/links/link_opener.dart';
import '../../../core/share/share_service.dart';
import '../../referrals/repositories/referral_repository.dart';
import '../models/opportunity_error.dart';
import '../models/opportunity_states.dart';
import '../repositories/opportunity_repository.dart';

/// One opportunity: details, the fit score, whether anyone can be asked for a referral, and
/// the actions Apply, Share and Report. One instance per opportunity id.
class OpportunityDetailController extends Notifier<OpportunityDetailState> {
  OpportunityDetailController(this.id);
  final String id;

  @override
  OpportunityDetailState build() => const OpportunityDetailState();

  OpportunityRepository get _repo => ref.read(opportunityRepositoryProvider);

  Future<void> load() async {
    state = const OpportunityDetailState();
    try {
      final o = await _repo.byId(id);
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, opportunity: o);
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
      return;
    }
    // The fit and the candidates are extras: if they fail the page still works.
    try {
      final fit = await _repo.fit(id);
      if (ref.mounted) state = state.copyWith(fit: fit);
    } on OpportunityError {
      // no fit chip
    }
    try {
      final c = await ref.read(referralRepositoryProvider).candidates(id);
      if (ref.mounted) state = state.copyWith(hasCandidates: c.isNotEmpty);
    } on OpportunityError {
      // no referral button
    }
  }

  /// Opens the poster's link, or the email app, outside this app. The view shows the
  /// "You are leaving the app" notice first.
  Future<bool> openApply() async {
    final o = state.opportunity;
    if (o == null) return false;
    final url = o.applyUrl;
    final target = (url != null && url.isNotEmpty) ? url : 'mailto:${o.applyEmail}';
    if (url == null && (o.applyEmail ?? '').isEmpty) return false;
    return ref.read(linkOpenerProvider).open(target);
  }

  /// Only an approved post is ever loaded here, so only an approved post can be shared.
  Future<void> share(String text, {String? subject}) async {
    final o = state.opportunity;
    if (o == null) return;
    await ref.read(shareServiceProvider).share(
      text: '$text\n${opportunityLink(o.id)}',
      subject: subject ?? o.title,
    );
    if (ref.mounted) state = state.copyWith(notice: DetailNotice.shared);
  }

  Future<bool> report(String reason, {String? detail}) async {
    try {
      await _repo.report(id, reason, detail: detail);
      if (ref.mounted) state = state.copyWith(notice: DetailNotice.reported, error: null);
      return true;
    } on OpportunityError catch (e) {
      if (ref.mounted) state = state.copyWith(error: e);
      return false;
    }
  }

  void clearNotice() => state = state.copyWith(notice: null, error: null);
}

final opportunityDetailControllerProvider = NotifierProvider.family<
  OpportunityDetailController,
  OpportunityDetailState,
  String
>(OpportunityDetailController.new);
