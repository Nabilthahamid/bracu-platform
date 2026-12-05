import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../../opportunities/models/opportunity_error.dart';
import '../../opportunities/repositories/opportunity_repository.dart';
import '../models/candidate.dart';
import '../models/placement.dart';
import '../models/referral_request.dart';
import '../models/referral_status.dart';

/// The only code that reads and writes referrals and placements. Every status change is one
/// call to `referral_transition`; the history is written by the database, never the app.
abstract class ReferralRepository {
  Future<List<Candidate>> candidates(String opportunityId);
  Future<List<ResumeFile>> resumeFiles();
  Future<String> request({
    required String opportunityId,
    required String alumniId,
    required String resumeFileId,
    String? message,
  });
  Future<List<ReferralRequest>> myReferrals();
  Future<List<ReferralRequest>> inbox();
  Future<void> transition(String id, ReferralStatus to, {String? note});

  /// A link that works for 60 seconds. Only for the alumnus of an open request.
  Future<String> resumeLink(String referralId);

  // staff
  Future<List<Placement>> placementQueue();
  Future<void> createPlacement(String referralId);
  Future<void> verifyPlacement(String placementId);
}

class SupabaseReferralRepository implements ReferralRepository {
  SupabaseReferralRepository(this._c);
  final SupabaseClient _c;

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } catch (e) {
      throw mapOpportunityError(e);
    }
  }

  List<Map<String, dynamic>> _rows(Object? data) =>
      (data as List).cast<Map<String, dynamic>>();

  @override
  Future<List<Candidate>> candidates(String opportunityId) => _guard(() async {
    final data = await _c.rpc(
      'referral_candidates',
      params: {'p_opportunity_id': opportunityId},
    );
    return _rows(data).map(Candidate.fromRow).toList();
  });

  @override
  Future<List<ResumeFile>> resumeFiles() => _guard(() async {
    final uid = _c.auth.currentUser?.id;
    if (uid == null) throw const NotAllowed();
    final rows = await _c
        .from('files')
        .select('id, storage_key, created_at')
        .eq('owner_id', uid)
        .inFilter('mime_type', [
          'application/pdf',
          'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
        ])
        .order('created_at', ascending: false);
    return rows.map(ResumeFile.fromRow).toList();
  });

  @override
  Future<String> request({
    required String opportunityId,
    required String alumniId,
    required String resumeFileId,
    String? message,
  }) => _guard(() async {
    final id = await _c.rpc(
      'request_referral',
      params: {
        'p_opportunity_id': opportunityId,
        'p_alumni_id': alumniId,
        'p_resume_file_id': resumeFileId,
        'p_message': message,
      },
    );
    return id as String;
  });

  @override
  Future<List<ReferralRequest>> myReferrals() => _guard(() async {
    final data = await _c.rpc('my_referrals');
    return _rows(data).map(ReferralRequest.fromStudentRow).toList();
  });

  @override
  Future<List<ReferralRequest>> inbox() => _guard(() async {
    final data = await _c.rpc('referral_inbox');
    return _rows(data).map(ReferralRequest.fromInboxRow).toList();
  });

  @override
  Future<void> transition(String id, ReferralStatus to, {String? note}) => _guard(
    () async => _c.rpc(
      'referral_transition',
      params: {'p_referral_id': id, 'p_new_status': to.db, 'p_note': note},
    ),
  );

  @override
  Future<String> resumeLink(String referralId) => _guard(() async {
    final rows = _rows(
      await _c.rpc('referral_resume_file', params: {'p_referral_id': referralId}),
    );
    if (rows.isEmpty) throw const NotFound();
    return _c.storage
        .from(rows.first['out_bucket'] as String)
        .createSignedUrl(rows.first['out_key'] as String, 60);
  });

  @override
  Future<List<Placement>> placementQueue() => _guard(() async {
    final data = await _c.rpc('placement_review_queue');
    return _rows(data).map(Placement.fromRow).toList();
  });

  @override
  Future<void> createPlacement(String referralId) => _guard(
    () async => _c.rpc('create_placement_from_referral', params: {'p_referral_id': referralId}),
  );

  @override
  Future<void> verifyPlacement(String placementId) =>
      _guard(() async => _c.rpc('verify_placement', params: {'p_id': placementId}));
}

final referralRepositoryProvider = Provider<ReferralRepository>(
  (ref) => SupabaseReferralRepository(ref.watch(supabaseClientProvider)),
);
