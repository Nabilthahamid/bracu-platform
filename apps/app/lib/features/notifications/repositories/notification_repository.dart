import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../../opportunities/repositories/opportunity_repository.dart';
import '../models/app_notification.dart';

/// Reads the signed-in person's notifications and marks them read. Row Level Security shows
/// only their own rows and lets them change only `read_at`.
abstract class NotificationRepository {
  Future<List<AppNotification>> list({int limit = 50});
  Future<void> markRead(String id);
  Future<void> markAllRead();
}

class SupabaseNotificationRepository implements NotificationRepository {
  SupabaseNotificationRepository(this._c);
  final SupabaseClient _c;

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } catch (e) {
      throw mapOpportunityError(e);
    }
  }

  @override
  Future<List<AppNotification>> list({int limit = 50}) => _guard(() async {
    final data = await _c
        .from('notifications')
        .select()
        .order('created_at', ascending: false)
        .limit(limit);
    return (data as List)
        .cast<Map<String, dynamic>>()
        .map(AppNotification.fromRow)
        .toList();
  });

  @override
  Future<void> markRead(String id) => _guard(
    () => _c
        .from('notifications')
        .update({'read_at': DateTime.now().toUtc().toIso8601String()})
        .eq('id', id),
  );

  @override
  Future<void> markAllRead() => _guard(
    () => _c
        .from('notifications')
        .update({'read_at': DateTime.now().toUtc().toIso8601String()})
        .isFilter('read_at', null),
  );
}

final notificationRepositoryProvider = Provider<NotificationRepository>(
  (ref) => SupabaseNotificationRepository(ref.watch(supabaseClientProvider)),
);
