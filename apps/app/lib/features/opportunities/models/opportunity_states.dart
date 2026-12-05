import 'package:freezed_annotation/freezed_annotation.dart';

import 'opportunity.dart';
import 'opportunity_draft.dart';
import 'opportunity_error.dart';
import 'opportunity_fit.dart';
import 'queue_item.dart';

part 'opportunity_states.freezed.dart';

enum OpportunitySort { newest, deadline }

/// The filter sheet and chips on the list screen.
@freezed
abstract class OpportunityFilters with _$OpportunityFilters {
  const OpportunityFilters._();
  const factory OpportunityFilters({
    OpportunityType? type,
    @Default('') String query,
    bool? remote,
    @Default('') String location,
    @Default(false) bool hasReferral,
    @Default(false) bool deadlineSoon,
    @Default(OpportunitySort.newest) OpportunitySort sort,
  }) = _OpportunityFilters;
}

@freezed
abstract class OpportunityListState with _$OpportunityListState {
  const factory OpportunityListState({
    @Default(OpportunityFilters()) OpportunityFilters filters,
    @Default([]) List<Opportunity> items,
    @Default(true) bool loading,
    @Default(false) bool loadingMore,
    @Default(true) bool hasMore,
    @Default(false) bool canPost,
    OpportunityError? error,
  }) = _OpportunityListState;
}

enum DetailNotice { reported, shared }

@freezed
abstract class OpportunityDetailState with _$OpportunityDetailState {
  const factory OpportunityDetailState({
    @Default(true) bool loading,
    Opportunity? opportunity,
    OpportunityFit? fit,
    /// true when at least one person can be asked for a referral.
    @Default(false) bool hasCandidates,
    DetailNotice? notice,
    OpportunityError? error,
  }) = _OpportunityDetailState;
}

/// Why the post form was refused before sending.
enum DraftIssue {
  titleShort,
  titleLong,
  organizationMissing,
  descriptionShort,
  descriptionLong,
  skillsTooMany,
  cgpaRange,
  deadlinePast,
  contactMissing,
  linkInvalid,
  emailInvalid,
}

@freezed
abstract class PostState with _$PostState {
  const factory PostState({
    @Default(OpportunityDraft()) OpportunityDraft draft,
    /// null for a new post; the id when editing.
    String? editingId,
    @Default({}) Set<DraftIssue> issues,
    @Default(false) bool showPreview,
    @Default(false) bool submitting,
    @Default(false) bool submitted,
    @Default(true) bool canPost,
    @Default(false) bool isAlumni,
    OpportunityError? error,
  }) = _PostState;
}

@freezed
abstract class MyPostsState with _$MyPostsState {
  const factory MyPostsState({
    @Default(true) bool loading,
    @Default([]) List<Opportunity> items,
    PostStatus? filter,
    OpportunityError? error,
  }) = _MyPostsState;
}

@freezed
abstract class ModerationState with _$ModerationState {
  const factory ModerationState({
    @Default(true) bool loading,
    @Default(false) bool busy,
    @Default([]) List<QueueItem> items,
    OpportunityError? error,
  }) = _ModerationState;
}

@freezed
abstract class PostingSettingState with _$PostingSettingState {
  const factory PostingSettingState({
    @Default(true) bool loading,
    @Default('verified_users') String value,
    @Default(false) bool saved,
    OpportunityError? error,
  }) = _PostingSettingState;
}
