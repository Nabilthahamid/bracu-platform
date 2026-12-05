import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/opportunity.dart';
import '../models/opportunity_error.dart';
import '../models/opportunity_states.dart';
import '../repositories/opportunity_repository.dart';

/// The poster's own posts, with status chips (pending, approved, rejected, closed).
class MyPostsController extends Notifier<MyPostsState> {
  @override
  MyPostsState build() => const MyPostsState();

  OpportunityRepository get _repo => ref.read(opportunityRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final items = await _repo.myPosts();
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, items: items);
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  void setFilter(PostStatus? status) =>
      state = state.copyWith(filter: status == state.filter ? null : status);

  List<Opportunity> get visible => state.filter == null
      ? state.items
      : state.items.where((o) => o.status == state.filter).toList();

  Future<bool> close(String id) async {
    try {
      await _repo.close(id);
      await load();
      return true;
    } on OpportunityError catch (e) {
      if (ref.mounted) state = state.copyWith(error: e);
      return false;
    }
  }
}

final myPostsControllerProvider =
    NotifierProvider<MyPostsController, MyPostsState>(MyPostsController.new);
