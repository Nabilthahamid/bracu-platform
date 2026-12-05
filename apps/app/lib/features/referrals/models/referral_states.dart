import 'package:freezed_annotation/freezed_annotation.dart';

import '../../opportunities/models/opportunity_error.dart';
import 'candidate.dart';
import 'placement.dart';
import 'referral_request.dart';

part 'referral_states.freezed.dart';

/// Why the referral request form was refused before sending.
enum RequestIssue { candidateMissing, resumeMissing, messageLong }

@freezed
abstract class ReferralRequestState with _$ReferralRequestState {
  const factory ReferralRequestState({
    @Default(true) bool loading,
    @Default([]) List<Candidate> candidates,
    @Default([]) List<ResumeFile> files,
    String? candidateId,
    String? fileId,
    @Default('') String message,
    @Default({}) Set<RequestIssue> issues,
    @Default(false) bool submitting,
    @Default(false) bool submitted,
    OpportunityError? error,
  }) = _ReferralRequestState;
}

@freezed
abstract class ReferralListState with _$ReferralListState {
  const factory ReferralListState({
    @Default(true) bool loading,
    @Default(false) bool busy,
    @Default([]) List<ReferralRequest> items,
    OpportunityError? error,
  }) = _ReferralListState;
}

@freezed
abstract class PlacementReviewState with _$PlacementReviewState {
  const factory PlacementReviewState({
    @Default(true) bool loading,
    @Default(false) bool busy,
    @Default([]) List<Placement> items,
    OpportunityError? error,
  }) = _PlacementReviewState;
}
