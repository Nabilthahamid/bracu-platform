import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/errors.dart';
import '../../../core/supabase/supabase_provider.dart';
import '../models/privacy_models.dart';

abstract class PrivacyRepository {
  /// Newest answer per purpose. A purpose never answered is absent (treated as "no").
  Future<Map<ConsentPurpose, bool>> latestConsents();
  Future<void> setConsent(ConsentPurpose purpose, bool granted);
  Future<List<DataRequest>> myRequests();
  Future<void> createRequest(RequestKind kind, String? detail);
}

class SupabasePrivacyRepository implements PrivacyRepository {
  SupabasePrivacyRepository(this._c);
  final SupabaseClient _c;

  String get _uid {
    final id = _c.auth.currentUser?.id;
    if (id == null) throw const DataException(DataFailure.permissionDenied);
    return id;
  }

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } catch (e) {
      throw wrapDataError(e);
    }
  }

  @override
  Future<Map<ConsentPurpose, bool>> latestConsents() => _guard(() async {
    final rows = await _c
        .from('consents')
        .select('purpose, granted, revoked_at, granted_at')
        .eq('user_id', _uid)
        .order('granted_at', ascending: false);
    final out = <ConsentPurpose, bool>{};
    for (final r in rows) {
      for (final p in ConsentPurpose.values) {
        if (p.db == r['purpose'] && !out.containsKey(p)) {
          out[p] = (r['granted'] as bool) && r['revoked_at'] == null;
        }
      }
    }
    return out;
  });

  @override
  Future<void> setConsent(ConsentPurpose purpose, bool granted) =>
      _guard(() async {
        // Append-only ledger: a withdrawal is a new row, never an edit.
        await _c.from('consents').insert({
          'user_id': _uid,
          'purpose': purpose.db,
          'policy_version': policyVersion,
          'granted': granted,
        });
      });

  @override
  Future<List<DataRequest>> myRequests() => _guard(() async {
    final rows = await _c
        .from('data_subject_requests')
        .select('id, kind, status, requested_at')
        .eq('user_id', _uid)
        .order('requested_at', ascending: false);
    return rows.map(DataRequest.fromRow).toList();
  });

  @override
  Future<void> createRequest(RequestKind kind, String? detail) =>
      _guard(() async {
        await _c.from('data_subject_requests').insert({
          'user_id': _uid,
          'kind': kind.db,
          'detail': detail,
        });
      });
}

final privacyRepositoryProvider = Provider<PrivacyRepository>(
  (ref) => SupabasePrivacyRepository(ref.watch(supabaseClientProvider)),
);
