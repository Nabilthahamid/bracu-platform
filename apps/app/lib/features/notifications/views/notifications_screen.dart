import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../opportunities/views/opportunity_text.dart';
import '../controllers/notification_controller.dart';

/// The list of notifications. Tapping one marks it read and opens its link inside the app.
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(notificationControllerProvider.notifier).load(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(notificationControllerProvider);
    final c = ref.read(notificationControllerProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.notifTitle),
        leading: BackButton(onPressed: () => context.go('/account')),
        actions: [
          if (state.unread > 0)
            TextButton(
              key: const Key('notifMarkAll'),
              onPressed: c.markAllRead,
              child: Text(l.notifMarkAll),
            ),
        ],
      ),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: PageBody(
                maxWidth: 720,
                child: Column(
                  children: [
                    if (state.error != null)
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          opportunityErrorText(l, state.error!),
                          key: const Key('opError'),
                        ),
                      ),
                    if (state.items.isEmpty && state.error == null)
                      Padding(
                        padding: const EdgeInsets.all(32),
                        child: Text(l.notifEmpty, key: const Key('notifEmpty')),
                      ),
                    for (final n in state.items)
                      Card(
                        key: Key('notif-${n.id}'),
                        child: ListTile(
                          leading: Icon(
                            n.readAt == null
                                ? Icons.circle
                                : Icons.circle_outlined,
                            size: 12,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          title: Text(
                            n.title,
                            style: TextStyle(
                              fontWeight: n.readAt == null
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                            ),
                          ),
                          subtitle: Text(
                            [
                              if ((n.body ?? '').isNotEmpty) n.body!,
                              if (n.createdAt != null)
                                DateFormat.yMMMd().add_jm().format(
                                  n.createdAt!.toLocal(),
                                ),
                            ].join('\n'),
                          ),
                          isThreeLine: (n.body ?? '').isNotEmpty,
                          onTap: () {
                            c.markRead(n.id);
                            final link = n.deepLink;
                            if (link != null &&
                                link.startsWith('/') &&
                                !link.startsWith('//')) {
                              context.go(link);
                            }
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),
    );
  }
}
