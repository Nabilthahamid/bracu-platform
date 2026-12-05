import 'package:freezed_annotation/freezed_annotation.dart';

import '../../opportunities/models/opportunity_error.dart';

part 'app_notification.freezed.dart';

/// One row of `notifications`: something the app wants the person to know.
@freezed
abstract class AppNotification with _$AppNotification {
  const factory AppNotification({
    required String id,
    required String type,
    required String title,
    String? body,
    String? deepLink,
    DateTime? readAt,
    DateTime? createdAt,
  }) = _AppNotification;

  static AppNotification fromRow(Map<String, dynamic> r) => AppNotification(
    id: r['id'] as String,
    type: (r['type'] as String?) ?? '',
    title: (r['title'] as String?) ?? '',
    body: r['body'] as String?,
    deepLink: r['deep_link'] as String?,
    readAt: r['read_at'] == null
        ? null
        : DateTime.parse(r['read_at'] as String),
    createdAt: r['created_at'] == null
        ? null
        : DateTime.parse(r['created_at'] as String),
  );
}

@freezed
abstract class NotificationState with _$NotificationState {
  const NotificationState._();
  const factory NotificationState({
    @Default(true) bool loading,
    @Default([]) List<AppNotification> items,
    OpportunityError? error,
  }) = _NotificationState;

  int get unread => items.where((n) => n.readAt == null).length;
}
