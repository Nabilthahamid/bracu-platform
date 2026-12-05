import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../models/opportunity.dart';
import '../models/opportunity_draft.dart';
import '../models/opportunity_error.dart';
import '../models/opportunity_fit.dart';
import '../models/opportunity_states.dart';
import '../models/queue_item.dart';

/// The only code that reads and writes opportunities. Reads go through the view
/// `opportunities_public` and functions; every write is a function call, so the server
/// decides who may do what.
abstract class OpportunityRepository {
  Future<List<Opportunity>> search(
    OpportunityFilters filters, {
    int limit = 20,
    int offset = 0,
  });
  Future<Opportunity> byId(String id);
  Future<OpportunityFit> fit(String id);
  Future<List<Opportunity>> myPosts();
  Future<String> create(OpportunityDraft draft);
  Future<void> update(String id, OpportunityDraft draft);
  Future<void> close(String id);
  Future<void> report(String id, String reason, {String? detail});
  Future<bool> canPost();

  // staff
  Future<List<QueueItem>> queue();
  Future<void> review(String id, String action, {String? reason});
  Future<String> postingSetting();
  Future<void> setPostingSetting(String value);
}

/// Turns a server error into an [OpportunityError]. Pure, so it can be unit tested.
OpportunityError mapOpportunityError(Object error) {
  if (error is OpportunityError) return error;
  if (error is PostgrestException) {
    final m = error.message;
    if (m == 'limit_reached') return const LimitReached();
    if (m == 'not_allowed' || error.code == '42501') return const NotAllowed();
    if (m == 'not_found' || error.code == 'P0002' || error.code == 'PGRST116') {
      return const NotFound();
    }
    if (m.startsWith('invalid_')) return Invalid(m.substring(8));
    if (error.code == '22023' || error.code == '23514' || error.code == '23505') {
      return const Invalid();
    }
    return Unknown(m);
  }
  if (error is AuthRetryableFetchException) return const Network();
  final text = error.toString();
  if (text.contains('SocketException') || text.contains('ClientException')) {
    return const Network();
  }
  return Unknown(text);
}

class SupabaseOpportunityRepository implements OpportunityRepository {
  SupabaseOpportunityRepository(this._c);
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
  Future<List<Opportunity>> search(
    OpportunityFilters f, {
    int limit = 20,
    int offset = 0,
  }) => _guard(() async {
    final data = await _c.rpc(
      'search_opportunities',
      params: {
        'p_query': f.query.trim().isEmpty ? null : f.query.trim(),
        'p_type': f.type?.name,
        'p_remote': f.remote,
        'p_location': f.location.trim().isEmpty ? null : f.location.trim(),
        'p_has_referral': f.hasReferral ? true : null,
        'p_deadline_soon': f.deadlineSoon,
        'p_sort': f.sort.name,
        'p_limit': limit,
        'p_offset': offset,
      },
    );
    return _rows(data).map(Opportunity.fromRow).toList();
  });

  @override
  Future<Opportunity> byId(String id) => _guard(() async {
    final row = await _c
        .from('opportunities_public')
        .select(
          'id, type, title, organization, description, requirements, location, '
          'is_remote, has_referral, deadline_at, apply_url, apply_email, created_at, is_mine',
        )
        .eq('id', id)
        .maybeSingle();
    if (row == null) throw const NotFound();
    return Opportunity.fromRow(row);
  });

  @override
  Future<OpportunityFit> fit(String id) => _guard(() async {
    final data = await _c.rpc('my_opportunity_fit', params: {'p_opportunity_id': id});
    final rows = _rows(data);
    if (rows.isEmpty) throw const NotFound();
    return OpportunityFit.fromRow(rows.first);
  });

  @override
  Future<List<Opportunity>> myPosts() => _guard(() async {
    final data = await _c.rpc('my_opportunities');
    return _rows(data).map(Opportunity.fromRow).toList();
  });

  @override
  Future<String> create(OpportunityDraft draft) => _guard(() async {
    final id = await _c.rpc('create_opportunity', params: draft.toParams());
    return id as String;
  });

  @override
  Future<void> update(String id, OpportunityDraft draft) => _guard(() async {
    await _c.rpc('update_opportunity', params: {'p_id': id, ...draft.toParams()});
  });

  @override
  Future<void> close(String id) =>
      _guard(() async => _c.rpc('close_opportunity', params: {'p_id': id}));

  @override
  Future<void> report(String id, String reason, {String? detail}) => _guard(
    () async => _c.rpc(
      'report_content',
      params: {
        'p_target_kind': 'opportunity',
        'p_target_id': id,
        'p_reason': reason,
        'p_detail': detail,
      },
    ),
  );

  @override
  Future<bool> canPost() => _guard(() async => (await _c.rpc('opp_can_post')) == true);

  @override
  Future<List<QueueItem>> queue() => _guard(() async {
    final data = await _c.rpc('staff_opportunity_queue');
    return _rows(data).map(QueueItem.fromRow).toList();
  });

  @override
  Future<void> review(String id, String action, {String? reason}) => _guard(
    () async => _c.rpc(
      'staff_review_opportunity',
      params: {'p_id': id, 'p_action': action, 'p_reason': reason},
    ),
  );

  @override
  Future<String> postingSetting() =>
      _guard(() async => (await _c.rpc('get_opportunity_posting')) as String);

  @override
  Future<void> setPostingSetting(String value) => _guard(
    () async => _c.rpc('staff_set_opportunity_posting', params: {'p_value': value}),
  );
}

final opportunityRepositoryProvider = Provider<OpportunityRepository>(
  (ref) => SupabaseOpportunityRepository(ref.watch(supabaseClientProvider)),
);
