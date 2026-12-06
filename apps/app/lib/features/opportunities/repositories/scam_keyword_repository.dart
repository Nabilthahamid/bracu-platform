import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../models/scam_pattern.dart';
import 'opportunity_repository.dart';

/// Staff edit the keyword rules in `scam_patterns`. Row Level Security allows staff only;
/// a trigger refuses a pattern that is not a valid regular expression (`invalid_pattern`).
abstract class ScamKeywordRepository {
  Future<List<ScamPattern>> list();
  Future<void> add(String signal, String pattern);
  Future<void> setActive(String id, bool active);
  Future<void> remove(String id);
}

class SupabaseScamKeywordRepository implements ScamKeywordRepository {
  SupabaseScamKeywordRepository(this._c);
  final SupabaseClient _c;

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } catch (e) {
      throw mapOpportunityError(e);
    }
  }

  @override
  Future<List<ScamPattern>> list() => _guard(() async {
    final data = await _c
        .from('scam_patterns')
        .select()
        .order('signal')
        .order('pattern');
    return (data as List)
        .cast<Map<String, dynamic>>()
        .map(ScamPattern.fromRow)
        .toList();
  });

  @override
  Future<void> add(String signal, String pattern) => _guard(
    () =>
        _c.from('scam_patterns').insert({'signal': signal, 'pattern': pattern}),
  );

  @override
  Future<void> setActive(String id, bool active) => _guard(
    () => _c.from('scam_patterns').update({'is_active': active}).eq('id', id),
  );

  @override
  Future<void> remove(String id) =>
      _guard(() => _c.from('scam_patterns').delete().eq('id', id));
}

final scamKeywordRepositoryProvider = Provider<ScamKeywordRepository>(
  (ref) => SupabaseScamKeywordRepository(ref.watch(supabaseClientProvider)),
);
