import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/forum_error.dart';
import '../models/forum_states.dart';
import '../repositories/forum_repository.dart';

/// State for the staff moderation screen. The server checks the staff role on every call;
/// a student who reaches these methods only gets [NotAllowed].
class ModerationController extends Notifier<ModerationState> {
  @override
  ModerationState build() => const ModerationState();

  ForumRepository get _repo => ref.read(forumRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null, notice: null);
    try {
      final items = await _repo.reportQueue();
      final tags = await _repo.tags(includeInactive: true);
      if (!ref.mounted) return;
      state = state.copyWith(items: items, tags: tags, loading: false);
    } on ForumError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  /// [action] is 'dismiss', 'remove' or 'restore'.
  Future<void> resolve(String reportId, String action, {String? note}) async {
    state = state.copyWith(error: null, notice: null);
    try {
      await _repo.resolveReport(reportId, action, note: note);
      final items = await _repo.reportQueue();
      if (!ref.mounted) return;
      state = state.copyWith(items: items, notice: ForumNotice.resolved);
    } on ForumError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(error: e);
    }
  }

  /// Shows who asked an anonymous question. The server writes an audit row each time.
  Future<void> reveal(String questionId) async {
    state = state.copyWith(error: null);
    try {
      final name = await _repo.revealAuthor(questionId);
      if (!ref.mounted || name == null) return;
      state = state.copyWith(revealed: {...state.revealed, questionId: name});
    } on ForumError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(error: e);
    }
  }

  Future<void> saveTag(String name, {bool isActive = true}) async {
    state = state.copyWith(error: null);
    try {
      await _repo.saveTag(name.trim(), isActive: isActive);
      final tags = await _repo.tags(includeInactive: true);
      if (!ref.mounted) return;
      state = state.copyWith(tags: tags);
    } on ForumError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(error: e);
    }
  }
}

final moderationControllerProvider =
    NotifierProvider<ModerationController, ModerationState>(
      ModerationController.new,
    );
