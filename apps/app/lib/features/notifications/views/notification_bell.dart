import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/notification_controller.dart';

/// A bell with the unread count. Loads the list once when first shown; failures are silent here
/// (the notification page reports them).
class NotificationBell extends ConsumerStatefulWidget {
  const NotificationBell({super.key});

  @override
  ConsumerState<NotificationBell> createState() => _NotificationBellState();
}

class _NotificationBellState extends ConsumerState<NotificationBell> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      try {
        await ref.read(notificationControllerProvider.notifier).load();
      } catch (_) {
        // Decorative; the page shows real errors.
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final unread = ref.watch(
      notificationControllerProvider.select((s) => s.unread),
    );
    return IconButton(
      key: const Key('notificationBell'),
      tooltip: l.notifTitle,
      onPressed: () => context.go('/notifications'),
      icon: Badge(
        isLabelVisible: unread > 0,
        label: Text('$unread'),
        child: const Icon(Icons.notifications_outlined),
      ),
    );
  }
}
