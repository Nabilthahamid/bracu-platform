import 'package:freezed_annotation/freezed_annotation.dart';

import 'answer.dart';
import 'comment.dart';
import 'forum_error.dart';
import 'forum_report.dart';
import 'question.dart';
import 'tag.dart';

part 'forum_states.freezed.dart';

enum QuestionSort { newest, top, unanswered }

/// Problems found in the ask form before anything is sent.
enum AskIssue { titleTooShort, titleTooLong, bodyTooLong, tooManyTags }

/// A short confirmation a screen shows once, then clears.
enum ForumNotice { posted, reported, deleted, edited, resolved }

@freezed
abstract class ForumListState with _$ForumListState {
  const factory ForumListState({
    @Default([]) List<Question> items,
    @Default([]) List<Tag> tags,
    @Default('') String query,
    String? tagId,
    @Default(QuestionSort.newest) QuestionSort sort,
    @Default(true) bool loading,
    @Default(false) bool loadingMore,
    @Default(true) bool hasMore,
    ForumError? error,
  }) = _ForumListState;
}

@freezed
abstract class AskState with _$AskState {
  const factory AskState({
    @Default([]) List<Tag> tags,
    @Default({}) Set<String> selectedTagIds,
    @Default({}) Set<AskIssue> issues,
    @Default(false) bool submitting,
    String? createdId,
    ForumError? error,
  }) = _AskState;
}

@freezed
abstract class QuestionDetailState with _$QuestionDetailState {
  const factory QuestionDetailState({
    Question? question,
    @Default([]) List<Answer> answers,

    /// Comments grouped by the id of the question or answer they belong to.
    @Default({}) Map<String, List<Comment>> comments,
    @Default(true) bool loading,
    @Default(false) bool busy,
    ForumNotice? notice,
    ForumError? error,
  }) = _QuestionDetailState;
}

@freezed
abstract class ModerationState with _$ModerationState {
  const factory ModerationState({
    @Default([]) List<ForumReport> items,
    @Default([]) List<Tag> tags,

    /// Names revealed this session, by question id. Each reveal was logged by the server.
    @Default({}) Map<String, String> revealed,
    @Default(true) bool loading,
    ForumNotice? notice,
    ForumError? error,
  }) = _ModerationState;
}
