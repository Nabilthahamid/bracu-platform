import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/forum_error.dart';
import '../models/forum_states.dart';
import '../models/question.dart';
import '../repositories/forum_repository.dart';

const forumPageSize = 20;

/// State for the forum home screen: the question list, its sort tab, search text, tag
/// filter and paging. A new search, tag or sort starts again from page one; a response
/// that arrives after the filters changed again is dropped.
class ForumListController extends Notifier<ForumListState> {
  int _generation = 0;

  @override
  ForumListState build() => const ForumListState();

  ForumRepository get _repo => ref.read(forumRepositoryProvider);

  Future<void> load() async {
    try {
      final tags = await _repo.tags();
      if (!ref.mounted) return;
      state = state.copyWith(tags: tags);
    } on ForumError {
      // The list can work without tag chips; the list call reports real problems.
    }
    await _reload();
  }

  Future<void> setSort(QuestionSort sort) {
    if (sort == state.sort && !state.loading) return Future.value();
    state = state.copyWith(sort: sort);
    return _reload();
  }

  Future<void> setQuery(String query) {
    state = state.copyWith(query: query.trim());
    return _reload();
  }

  /// Picks a tag, or clears the filter when the same tag is picked again (or null).
  Future<void> setTag(String? tagId) {
    state = state.copyWith(tagId: tagId == state.tagId ? null : tagId);
    return _reload();
  }

  Future<void> refresh() => _reload();

  Future<void> loadMore() async {
    if (state.loading || state.loadingMore || !state.hasMore) return;
    final gen = _generation;
    state = state.copyWith(loadingMore: true, error: null);
    try {
      final page = await _fetch(state.items.length);
      if (!ref.mounted || gen != _generation) return;
      state = state.copyWith(
        items: [...state.items, ...page],
        loadingMore: false,
        hasMore: page.length == forumPageSize,
      );
    } on ForumError catch (e) {
      if (!ref.mounted || gen != _generation) return;
      state = state.copyWith(loadingMore: false, error: e);
    }
  }

  Future<void> _reload() async {
    final gen = ++_generation;
    state = state.copyWith(
      loading: true,
      loadingMore: false,
      hasMore: true,
      error: null,
    );
    try {
      final page = await _fetch(0);
      if (!ref.mounted || gen != _generation) return;
      state = state.copyWith(
        items: page,
        loading: false,
        hasMore: page.length == forumPageSize,
      );
    } on ForumError catch (e) {
      if (!ref.mounted || gen != _generation) return;
      state = state.copyWith(loading: false, items: const [], error: e);
    }
  }

  Future<List<Question>> _fetch(int offset) => _repo.searchQuestions(
    query: state.query.isEmpty ? null : state.query,
    tagId: state.tagId,
    sort: state.sort,
    limit: forumPageSize,
    offset: offset,
  );
}

final forumListControllerProvider =
    NotifierProvider<ForumListController, ForumListState>(
      ForumListController.new,
    );
