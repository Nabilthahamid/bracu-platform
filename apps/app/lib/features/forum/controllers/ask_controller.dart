import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/forum_error.dart';
import '../models/forum_states.dart';
import '../repositories/forum_repository.dart';

const maxQuestionTags = 5;

/// The rules the server also enforces. Checking here only gives faster feedback.
Set<AskIssue> checkQuestionInput(String title, String body, int tagCount) {
  final t = title.trim().length;
  return {
    if (t > 0 && t < 10) AskIssue.titleTooShort,
    if (t > 250) AskIssue.titleTooLong,
    if (body.trim().length > 10000) AskIssue.bodyTooLong,
    if (tagCount > maxQuestionTags) AskIssue.tooManyTags,
  };
}

/// State for the "Ask a question" screen.
class AskController extends Notifier<AskState> {
  @override
  AskState build() => const AskState();

  ForumRepository get _repo => ref.read(forumRepositoryProvider);

  Future<void> loadTags() async {
    try {
      final tags = await _repo.tags();
      if (!ref.mounted) return;
      state = state.copyWith(tags: tags);
    } on ForumError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(error: e);
    }
  }

  void toggleTag(String id) {
    final next = {...state.selectedTagIds};
    if (!next.remove(id)) next.add(id);
    state = state.copyWith(
      selectedTagIds: next,
      issues: {...state.issues}..remove(AskIssue.tooManyTags),
    );
    if (next.length > maxQuestionTags) {
      state = state.copyWith(issues: {...state.issues, AskIssue.tooManyTags});
    }
  }

  /// Live check while typing.
  void validate(String title, String body) {
    final issues = checkQuestionInput(title, body, state.selectedTagIds.length);
    state = state.copyWith(issues: issues);
  }

  /// Sends the question. Returns the new id, or null when something is wrong; the reason
  /// is then in [AskState.issues] or [AskState.error].
  Future<String?> submit({
    required String title,
    required String body,
    required bool isAnonymous,
  }) async {
    final issues = checkQuestionInput(title, body, state.selectedTagIds.length);
    if (title.trim().length < 10) issues.add(AskIssue.titleTooShort);
    if (issues.isNotEmpty) {
      state = state.copyWith(issues: issues);
      return null;
    }
    state = state.copyWith(submitting: true, error: null, issues: const {});
    try {
      final id = await _repo.postQuestion(
        title: title.trim(),
        body: body.trim().isEmpty ? null : body.trim(),
        tagIds: state.selectedTagIds.toList(),
        isAnonymous: isAnonymous,
      );
      if (!ref.mounted) return id;
      state = state.copyWith(submitting: false, createdId: id);
      return id;
    } on ForumError catch (e) {
      if (!ref.mounted) return null;
      state = state.copyWith(submitting: false, error: e);
      return null;
    }
  }
}

final askControllerProvider = NotifierProvider<AskController, AskState>(
  AskController.new,
);
