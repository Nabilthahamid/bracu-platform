import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/errors.dart';
import '../../../core/supabase/supabase_provider.dart';
import '../models/verification_models.dart';

abstract class VerificationRepository {
  Future<List<VerificationRecord>> myVerifications();
  Future<void> claimRecord(String token);
}

/// Maps the database's claim errors (see claim_alumni_record) to a [ClaimFailure].
ClaimFailure mapClaimError(Object error) {
  if (error is PostgrestException) {
    final m = error.message;
    if (error.code == 'P0002' || m.contains('invalid or expired claim token')) {
      return ClaimFailure.invalidToken;
    }
    if (m.contains('different email')) return ClaimFailure.differentEmail;
    if (m.contains('confirm your email')) return ClaimFailure.notActive;
    return ClaimFailure.unknown;
  }
  return mapDataError(error) == DataFailure.network
      ? ClaimFailure.network
      : ClaimFailure.unknown;
}

class ClaimException implements Exception {
  const ClaimException(this.failure);
  final ClaimFailure failure;
}

class SupabaseVerificationRepository implements VerificationRepository {
  SupabaseVerificationRepository(this._c);
  final SupabaseClient _c;

  @override
  Future<List<VerificationRecord>> myVerifications() async {
    try {
      final uid = _c.auth.currentUser?.id;
      if (uid == null) throw const DataException(DataFailure.permissionDenied);
      final rows = await _c
          .from('verifications')
          .select('id, method, status, created_at')
          .eq('user_id', uid)
          .order('created_at', ascending: false);
      return rows.map(VerificationRecord.fromRow).toList();
    } catch (e) {
      throw wrapDataError(e);
    }
  }

  @override
  Future<void> claimRecord(String token) async {
    try {
      await _c.rpc('claim_alumni_record', params: {'p_token': token});
    } catch (e) {
      throw ClaimException(mapClaimError(e));
    }
  }
}

final verificationRepositoryProvider = Provider<VerificationRepository>(
  (ref) => SupabaseVerificationRepository(ref.watch(supabaseClientProvider)),
);
