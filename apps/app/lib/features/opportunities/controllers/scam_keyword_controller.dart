import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/opportunity_error.dart';
import '../models/scam_pattern.dart';
import '../repositories/scam_keyword_repository.dart';

/// Staff screen for the scam keyword rules. The weights are fixed; only the words change.
class ScamKeywordController extends Notifier<ScamKeywordState> {
  @override
  ScamKeywordState build() => const ScamKeywordState();

  ScamKeywordRepository get _repo => ref.read(scamKeywordRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    await _run(() async {
      final items = await _repo.list();
      if (ref.mounted) state = state.copyWith(loading: false, items: items);
    });
  }

  Future<bool> add(String signal, String pattern) async {
    final p = pattern.trim();
    if (p.length < 2 || p.length > 300) {
      state = state.copyWith(error: const Invalid('pattern'));
      return false;
    }
    return _mutate(() => _repo.add(signal, p));
  }

  Future<bool> setActive(String id, bool active) =>
      _mutate(() => _repo.setActive(id, active));

  Future<bool> remove(String id) => _mutate(() => _repo.remove(id));

  Future<bool> _mutate(Future<void> Function() change) async {
    state = state.copyWith(error: null);
    try {
      await change();
      final items = await _repo.list();
      if (!ref.mounted) return true;
      state = state.copyWith(items: items);
      return true;
    } on OpportunityError catch (e) {
      if (ref.mounted) state = state.copyWith(error: e);
      return false;
    }
  }

  Future<void> _run(Future<void> Function() body) async {
    try {
      await body();
    } on OpportunityError catch (e) {
      if (ref.mounted) state = state.copyWith(loading: false, error: e);
    }
  }
}

final scamKeywordControllerProvider =
    NotifierProvider<ScamKeywordController, ScamKeywordState>(
      ScamKeywordController.new,
    );
