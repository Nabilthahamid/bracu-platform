import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../models/profile_states.dart';
import '../repositories/profile_repository.dart';

/// The completeness bar: a score from 0 to 100 and the sections still missing. The
/// profile load fills it in; [refresh] asks the database again.
class CompletenessController extends Notifier<CompletenessState> {
  @override
  CompletenessState build() => const CompletenessState();

  void set(int score, List<String> missing) =>
      state = CompletenessState(score: score, missing: missing, loaded: true);

  Future<void> refresh() async {
    try {
      final c = await ref.read(profileRepositoryProvider).completeness();
      if (!ref.mounted) return;
      set(c.score, c.missing);
    } on DataException {
      // The bar keeps its last value; the profile screen reports real problems.
    }
  }
}

final completenessControllerProvider =
    NotifierProvider<CompletenessController, CompletenessState>(
      CompletenessController.new,
    );
