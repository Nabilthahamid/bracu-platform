import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/answer.dart';
import '../models/comment.dart';
import '../models/forum_error.dart';
import '../models/forum_states.dart';
import '../models/question.dart';
import '../repositories/forum_repository.dart';

/// State for one question page: the question, its answers and their comments, plus every
/// action on them (vote, accept, answer, comment, edit, delete, report). One instance per
/// question id. The server decides what is allowed; this only runs the calls and keeps
/// the screen in step.
class QuestionDetailController extends Notifier<QuestionDetailState> {
  QuestionDetailController(this.questionId);
  final String questionId;

  @override
  QuestionDetailState build() => const QuestionDetailState();

  ForumRepository get _repo => ref.read(forumRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    await _fetchAll();
  }

  Future<void> _fetchAll() async {
    try {
      final questionF = _repo.question(questionId);
      final answersF = _repo.answers(questionId)..ignore();
      final question = await questionF;
      final answers = await answersF;
      final comments = await _repo.comments([
        questionId,
        ...answers.map((a) => a.id),
      ]);
      if (!ref.mounted) return;
      final grouped = <String, List<Comment>>{};
      for (final c in comments) {
        grouped.putIfAbsent(c.targetId, () => []).add(c);
      }
      state = state.copyWith(
        question: question,
        answers: answers,
        comments: grouped,
        loading: false,
      );
    } on ForumError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  /// Runs a write, then reloads. Errors land in [QuestionDetailState.error].
  Future<bool> _act(Future<void> Function() call, {ForumNotice? notice}) async {
    state = state.copyWith(busy: true, error: null, notice: null);
    try {
      await call();
      await _fetchAll();
      if (!ref.mounted) return true;
      state = state.copyWith(busy: false, notice: notice);
      return true;
    } on ForumError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, error: e);
      return false;
    }
  }

  /// Picking the vote you already have takes it back.
  Future<void> vote(String kind, String id, int value) async {
    final current = kind == 'question'
        ? state.question?.myVote
        : state.answers.where((a) => a.id == id).firstOrNull?.myVote;
    final send = current == value ? 0 : value;
    state = state.copyWith(error: null);
    try {
      final score = await _repo.castVote(kind, id, send);
      if (!ref.mounted) return;
      final mine = send == 0 ? null : send;
      if (kind == 'question') {
        final q = state.question;
        if (q != null) {
          state = state.copyWith(
            question: q.copyWith(score: score, myVote: mine),
          );
        }
      } else {
        state = state.copyWith(
          answers: [
            for (final a in state.answers)
              a.id == id ? a.copyWith(score: score, myVote: mine) : a,
          ],
        );
      }
    } on ForumError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(error: e);
    }
  }

  Future<bool> accept(String answerId) =>
      _act(() => _repo.acceptAnswer(questionId, answerId));

  Future<bool> postAnswer(String body) => _act(
    () => _repo.postAnswer(questionId, body),
    notice: ForumNotice.posted,
  );

  Future<bool> postComment(String kind, String targetId, String body) => _act(
    () => _repo.postComment(kind, targetId, body),
    notice: ForumNotice.posted,
  );

  Future<bool> edit(String kind, String id, String body) =>
      _act(() => _repo.editContent(kind, id, body), notice: ForumNotice.edited);

  Future<bool> delete(String kind, String id) =>
      _act(() => _repo.deleteContent(kind, id), notice: ForumNotice.deleted);

  /// Reporting changes nothing on this page, so there is no reload.
  Future<bool> report(String kind, String id, String reason) async {
    state = state.copyWith(error: null, notice: null);
    try {
      await _repo.reportContent(kind, id, reason);
      if (!ref.mounted) return true;
      state = state.copyWith(notice: ForumNotice.reported);
      return true;
    } on ForumError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(error: e);
      return false;
    }
  }

  void clearNotice() => state = state.copyWith(notice: null, error: null);

  /// The accepted answer, if any, for the screen to show first.
  Answer? get accepted => state.answers.where((a) => a.isAccepted).firstOrNull;

  Question? get question => state.question;
}

final questionDetailControllerProvider =
    NotifierProvider.family<
      QuestionDetailController,
      QuestionDetailState,
      String
    >(QuestionDetailController.new);
