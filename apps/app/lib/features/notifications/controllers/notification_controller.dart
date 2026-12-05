import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../opportunities/models/opportunity_error.dart';
import '../models/app_notification.dart';
import '../repositories/notification_repository.dart';

/// The bell and the notification list.
class NotificationController extends Notifier<NotificationState> {
  @override
  NotificationState build() => const NotificationState();

  NotificationRepository get _repo => ref.read(notificationRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(error: null);
    try {
      final items = await _repo.list();
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, items: items);
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<void> markRead(String id) async {
    final now = DateTime.now();
    state = state.copyWith(
      items: [
        for (final n in state.items)
          n.id == id && n.readAt == null ? n.copyWith(readAt: now) : n,
      ],
    );
    try {
      await _repo.markRead(id);
    } on OpportunityError catch (e) {
      if (ref.mounted) state = state.copyWith(error: e);
    }
  }

  Future<void> markAllRead() async {
    final now = DateTime.now();
    state = state.copyWith(
      items: [
        for (final n in state.items)
          n.readAt == null ? n.copyWith(readAt: now) : n,
      ],
    );
    try {
      await _repo.markAllRead();
    } on OpportunityError catch (e) {
      if (ref.mounted) state = state.copyWith(error: e);
    }
  }
}

final notificationControllerProvider =
    NotifierProvider<NotificationController, NotificationState>(
      NotificationController.new,
    );
