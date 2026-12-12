import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../models/ask_models.dart';

/// Ask Router calls. The limits, the consent check and every status change are in SQL.
abstract class AskRepository {
  Future<AskStatus> status(String questionId);
  Future<void> ask(String questionId);
  Future<List<AskOffer>> inbox();
  Future<void> respond(String routeId, bool accept);
  Future<AskSettings> settings();
  Future<void> saveSettings(AskSettings s);
}

AskError mapAskError(Object error) {
  if (error is AskError) return error;
  if (error is PostgrestException) {
    switch (error.message) {
      case 'consent_required':
        return AskError.consentRequired;
      case 'rate_limited':
        return AskError.weeklyLimit;
      case 'already_requested':
        return AskError.alreadyAsked;
      case 'not_open':
        return AskError.notOpen;
    }
    return error.code == '42501' ? AskError.notAllowed : AskError.unknown;
  }
  final text = error.toString();
  return text.contains('SocketException') || text.contains('ClientException') ? AskError.network : AskError.unknown;
}

class SupabaseAskRepository implements AskRepository {
  SupabaseAskRepository(this._c);
  final SupabaseClient _c;

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } catch (e) {
      throw mapAskError(e);
    }
  }

  List<Map<String, dynamic>> _rows(Object? d) => (d as List).cast<Map<String, dynamic>>();

  @override
  Future<AskStatus> status(String questionId) => _guard(
    () async => AskStatus.fromRow(_rows(await _c.rpc('ask_status', params: {'p_question': questionId})).first),
  );

  @override
  Future<void> ask(String questionId) => _guard(() => _c.rpc('ask_alumni', params: {'p_question': questionId}));

  @override
  Future<List<AskOffer>> inbox() => _guard(() async => _rows(await _c.rpc('my_ask_inbox')).map(AskOffer.fromRow).toList());

  @override
  Future<void> respond(String routeId, bool accept) =>
      _guard(() => _c.rpc('respond_ask', params: {'p_route': routeId, 'p_accept': accept}));

  @override
  Future<AskSettings> settings() => _guard(() async => AskSettings.fromRow(_rows(await _c.rpc('my_ask_settings')).first));

  @override
  Future<void> saveSettings(AskSettings s) => _guard(
    () => _c.rpc('set_ask_settings', params: {'p_mentoring': s.mentoring, 'p_paused': s.paused, 'p_weekly_limit': s.weeklyLimit}),
  );
}

final askRepositoryProvider = Provider<AskRepository>((ref) => SupabaseAskRepository(ref.watch(supabaseClientProvider)));
