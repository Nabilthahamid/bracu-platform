import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/opportunity.dart';
import '../models/opportunity_error.dart';
import '../models/opportunity_states.dart';
import '../repositories/opportunity_repository.dart';

const opportunityPageSize = 20;

/// The list screen: type chips, filters, search, sort and pages of 20. A new filter starts again
/// from page one; a response that arrives after the filters changed is dropped.
class OpportunityListController extends Notifier<OpportunityListState> {
  int _generation = 0;

  @override
  OpportunityListState build() => const OpportunityListState();

  OpportunityRepository get _repo => ref.read(opportunityRepositoryProvider);

  Future<void> load() async {
    try {
      final can = await _repo.canPost();
      if (!ref.mounted) return;
      state = state.copyWith(canPost: can);
    } on OpportunityError {
      // The Post button stays hidden; the list call reports real problems.
    }
    await _reload();
  }

  Future<void> setType(OpportunityType? type) {
    final same = type == state.filters.type;
    state = state.copyWith(filters: state.filters.copyWith(type: same ? null : type));
    return _reload();
  }

  Future<void> setQuery(String q) {
    state = state.copyWith(filters: state.filters.copyWith(query: q.trim()));
    return _reload();
  }

  Future<void> setSort(OpportunitySort s) {
    state = state.copyWith(filters: state.filters.copyWith(sort: s));
    return _reload();
  }

  /// From the filter sheet.
  Future<void> applyFilters({
    bool? remote,
    String location = '',
    bool hasReferral = false,
    bool deadlineSoon = false,
  }) {
    state = state.copyWith(
      filters: state.filters.copyWith(
        remote: remote,
        location: location.trim(),
        hasReferral: hasReferral,
        deadlineSoon: deadlineSoon,
      ),
    );
    return _reload();
  }

  Future<void> clearFilters() {
    state = state.copyWith(
      filters: OpportunityFilters(type: state.filters.type, query: state.filters.query),
    );
    return _reload();
  }

  Future<void> refresh() => _reload();

  Future<void> loadMore() async {
    if (state.loading || state.loadingMore || !state.hasMore) return;
    final gen = _generation;
    state = state.copyWith(loadingMore: true, error: null);
    try {
      final page = await _repo.search(state.filters, limit: opportunityPageSize, offset: state.items.length);
      if (!ref.mounted || gen != _generation) return;
      state = state.copyWith(
        items: [...state.items, ...page],
        loadingMore: false,
        hasMore: page.length == opportunityPageSize,
      );
    } on OpportunityError catch (e) {
      if (!ref.mounted || gen != _generation) return;
      state = state.copyWith(loadingMore: false, error: e);
    }
  }

  Future<void> _reload() async {
    final gen = ++_generation;
    state = state.copyWith(loading: true, loadingMore: false, hasMore: true, error: null);
    try {
      final page = await _repo.search(state.filters, limit: opportunityPageSize, offset: 0);
      if (!ref.mounted || gen != _generation) return;
      state = state.copyWith(
        items: page,
        loading: false,
        hasMore: page.length == opportunityPageSize,
      );
    } on OpportunityError catch (e) {
      if (!ref.mounted || gen != _generation) return;
      state = state.copyWith(loading: false, items: const [], error: e);
    }
  }
}

final opportunityListControllerProvider =
    NotifierProvider<OpportunityListController, OpportunityListState>(OpportunityListController.new);
