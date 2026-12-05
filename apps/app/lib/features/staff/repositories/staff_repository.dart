import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/errors.dart';
import '../../../core/supabase/supabase_provider.dart';
import '../models/staff_models.dart';

abstract class StaffRepository {
  Future<Set<String>> myRoles();
  Future<List<PendingVerification>> pendingVerifications();
  Future<void> review(
    String verificationId, {
    required bool approve,
    String? note,
  });
}

class SupabaseStaffRepository implements StaffRepository {
  SupabaseStaffRepository(this._c);
  final SupabaseClient _c;

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } catch (e) {
      throw wrapDataError(e);
    }
  }

  @override
  Future<Set<String>> myRoles() => _guard(() async {
    final uid = _c.auth.currentUser?.id;
    if (uid == null) return <String>{};
    final rows = await _c
        .from('user_roles')
        .select('roles(code)')
        .eq('user_id', uid);
    return rows
        .map((r) => (r['roles'] as Map<String, dynamic>?)?['code'] as String?)
        .whereType<String>()
        .toSet();
  });

  @override
  Future<List<PendingVerification>> pendingVerifications() => _guard(() async {
    final rows = await _c
        .from('verifications')
        .select(
          'id, method, note, created_at, users!verifications_user_id_fkey(full_name, email)',
        )
        .eq('status', 'pending')
        .order('created_at');
    return rows.map(PendingVerification.fromRow).toList();
  });

  @override
  Future<void> review(
    String verificationId, {
    required bool approve,
    String? note,
  }) => _guard(() async {
    await _c.rpc(
      'review_verification',
      params: {
        'p_verification': verificationId,
        'p_approve': approve,
        'p_note': note,
      },
    );
  });
}

final staffRepositoryProvider = Provider<StaffRepository>(
  (ref) => SupabaseStaffRepository(ref.watch(supabaseClientProvider)),
);
