import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../../opportunities/repositories/opportunity_repository.dart';
import '../models/event_models.dart';

/// The only code that talks to Supabase for events, announcements and the impact page.
/// Every call is a SQL function, so the server decides who may do what.
abstract class EventsRepository {
  Future<List<EventItem>> events({bool past = false});
  Future<void> rsvp(String id);
  Future<void> cancelRsvp(String id);
  Future<String> createEvent(EventDraft d);
  Future<void> cancelEvent(String id);

  Future<List<Announcement>> announcements();
  Future<void> postAnnouncement(String title, String body, {DateTime? expires});
  Future<void> deleteAnnouncement(String id);

  Future<ImpactSummary> impact(int days);
}

class SupabaseEventsRepository implements EventsRepository {
  SupabaseEventsRepository(this._c);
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
  Future<List<EventItem>> events({bool past = false}) => _guard(() async {
    final data = await _c.rpc('list_events', params: {'p_past': past});
    return _rows(data).map(EventItem.fromRow).toList();
  });

  @override
  Future<void> rsvp(String id) =>
      _guard(() => _c.rpc('rsvp_event', params: {'p_id': id}));

  @override
  Future<void> cancelRsvp(String id) =>
      _guard(() => _c.rpc('cancel_rsvp', params: {'p_id': id}));

  @override
  Future<String> createEvent(EventDraft d) => _guard(() async {
    String? s(String v) => v.trim().isEmpty ? null : v.trim();
    final id = await _c.rpc(
      'staff_create_event',
      params: {
        'p_title': d.title.trim(),
        'p_description': s(d.description),
        'p_starts': d.startsAt?.toUtc().toIso8601String(),
        'p_ends': d.endsAt?.toUtc().toIso8601String(),
        'p_venue': s(d.venue),
        'p_city': s(d.city),
        'p_url': s(d.url),
        'p_capacity': d.capacity,
      },
    );
    return id as String;
  });

  @override
  Future<void> cancelEvent(String id) =>
      _guard(() => _c.rpc('staff_cancel_event', params: {'p_id': id}));

  @override
  Future<List<Announcement>> announcements() => _guard(() async {
    final data = await _c.rpc('list_announcements');
    return _rows(data).map(Announcement.fromRow).toList();
  });

  @override
  Future<void> postAnnouncement(
    String title,
    String body, {
    DateTime? expires,
  }) => _guard(
    () => _c.rpc(
      'staff_post_announcement',
      params: {
        'p_title': title.trim(),
        'p_body': body.trim(),
        'p_expires': expires?.toUtc().toIso8601String(),
      },
    ),
  );

  @override
  Future<void> deleteAnnouncement(String id) =>
      _guard(() => _c.rpc('staff_delete_announcement', params: {'p_id': id}));

  @override
  Future<ImpactSummary> impact(int days) => _guard(() async {
    final data = await _c.rpc('impact_summary', params: {'p_days': days});
    return ImpactSummary.fromJson(Map<String, dynamic>.from(data as Map));
  });
}

final eventsRepositoryProvider = Provider<EventsRepository>(
  (ref) => SupabaseEventsRepository(ref.watch(supabaseClientProvider)),
);
