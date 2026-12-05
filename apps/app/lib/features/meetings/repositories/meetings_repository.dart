import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../../opportunities/repositories/opportunity_repository.dart';
import '../models/meeting_models.dart';

/// The only code that talks to Supabase for meetings. Every call is a SQL function, so the
/// server decides who may do what and is the only place a status changes.
abstract class MeetingsRepository {
  Future<List<MeetingCandidate>> candidates();
  Future<String> request(MeetingDraft draft);
  Future<List<Meeting>> meetings();
  Future<void> propose(String meetingId, TimeOffer offer);
  Future<void> accept(String offerId);
  Future<void> declineOffer(String offerId);
  Future<void> withdrawOffer(String offerId);
  Future<void> declineMeeting(String meetingId);
  Future<void> cancel(String meetingId);
  Future<void> complete(String meetingId);
  Future<bool> emailReminders();
  Future<void> setEmailReminders(bool enabled);
}

class SupabaseMeetingsRepository implements MeetingsRepository {
  SupabaseMeetingsRepository(this._c);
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
  Future<List<MeetingCandidate>> candidates() => _guard(() async {
    final data = await _c.rpc('meeting_candidates');
    return _rows(data).map(MeetingCandidate.fromRow).toList();
  });

  @override
  Future<String> request(MeetingDraft d) => _guard(() async {
    final id = await _c.rpc(
      'request_meeting',
      params: {
        'p_alumni': d.alumniId,
        'p_kind': d.kind.db,
        'p_topic': d.topic.trim(),
        'p_message': d.message.trim().isEmpty ? null : d.message.trim(),
        'p_times': [
          for (final t in d.times)
            {
              'starts_at': t.startsAt.toUtc().toIso8601String(),
              'duration_min': t.durationMin,
              'note': t.note.trim().isEmpty ? null : t.note.trim(),
            },
        ],
      },
    );
    return id as String;
  });

  @override
  Future<List<Meeting>> meetings() => _guard(() async {
    final data = await _c.rpc('my_meetings');
    return _rows(data).map(Meeting.fromRow).toList();
  });

  @override
  Future<void> propose(String meetingId, TimeOffer o) => _guard(
    () => _c.rpc(
      'propose_time',
      params: {
        'p_meeting': meetingId,
        'p_starts': o.startsAt.toUtc().toIso8601String(),
        'p_minutes': o.durationMin,
        'p_note': o.note.trim().isEmpty ? null : o.note.trim(),
      },
    ),
  );

  @override
  Future<void> accept(String offerId) =>
      _guard(() => _c.rpc('accept_offer', params: {'p_offer': offerId}));

  @override
  Future<void> declineOffer(String offerId) =>
      _guard(() => _c.rpc('decline_offer', params: {'p_offer': offerId}));

  @override
  Future<void> withdrawOffer(String offerId) =>
      _guard(() => _c.rpc('withdraw_offer', params: {'p_offer': offerId}));

  @override
  Future<void> declineMeeting(String id) =>
      _guard(() => _c.rpc('decline_meeting', params: {'p_meeting': id}));

  @override
  Future<void> cancel(String id) =>
      _guard(() => _c.rpc('cancel_meeting', params: {'p_meeting': id}));

  @override
  Future<void> complete(String id) =>
      _guard(() => _c.rpc('complete_meeting', params: {'p_meeting': id}));

  @override
  Future<bool> emailReminders() =>
      _guard(() async => (await _c.rpc('get_reminder_email')) as bool);

  @override
  Future<void> setEmailReminders(bool enabled) => _guard(
    () => _c.rpc('set_reminder_email', params: {'p_enabled': enabled}),
  );
}

final meetingsRepositoryProvider = Provider<MeetingsRepository>(
  (ref) => SupabaseMeetingsRepository(ref.watch(supabaseClientProvider)),
);
