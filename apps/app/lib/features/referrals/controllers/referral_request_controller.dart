import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../opportunities/models/opportunity_error.dart';
import '../models/referral_states.dart';
import '../repositories/referral_repository.dart';

/// Ask an alumnus for a referral: choose a candidate, attach one of your uploaded files,
/// write a message of up to 500 characters. One instance per opportunity id.
class ReferralRequestController extends Notifier<ReferralRequestState> {
  ReferralRequestController(this.opportunityId);
  final String opportunityId;

  @override
  ReferralRequestState build() => const ReferralRequestState();

  ReferralRepository get _repo => ref.read(referralRepositoryProvider);

  Future<void> load() async {
    state = const ReferralRequestState();
    try {
      final c = await _repo.candidates(opportunityId);
      final f = await _repo.resumeFiles();
      if (!ref.mounted) return;
      state = state.copyWith(
        loading: false,
        candidates: c,
        files: f,
        candidateId: c.length == 1 ? c.first.userId : null,
        fileId: f.isNotEmpty ? f.first.id : null,
      );
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  void pickCandidate(String id) => state = state.copyWith(candidateId: id, issues: const {});
  void pickFile(String id) => state = state.copyWith(fileId: id, issues: const {});
  void setMessage(String m) => state = state.copyWith(message: m, issues: const {});

  Set<RequestIssue> _check() => {
    if (state.candidateId == null) RequestIssue.candidateMissing,
    if (state.fileId == null) RequestIssue.resumeMissing,
    if (state.message.trim().length > 500) RequestIssue.messageLong,
  };

  Future<bool> submit() async {
    final issues = _check();
    if (issues.isNotEmpty) {
      state = state.copyWith(issues: issues);
      return false;
    }
    state = state.copyWith(submitting: true, error: null);
    try {
      await _repo.request(
        opportunityId: opportunityId,
        alumniId: state.candidateId!,
        resumeFileId: state.fileId!,
        message: state.message.trim().isEmpty ? null : state.message.trim(),
      );
      if (!ref.mounted) return true;
      state = state.copyWith(submitting: false, submitted: true);
      return true;
    } on OpportunityError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(submitting: false, error: e);
      return false;
    }
  }
}

final referralRequestControllerProvider = NotifierProvider.family<
  ReferralRequestController,
  ReferralRequestState,
  String
>(ReferralRequestController.new);
