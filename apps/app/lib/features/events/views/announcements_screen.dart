import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../opportunities/views/opportunity_text.dart';
import '../../staff/controllers/staff_controller.dart';
import '../../staff/models/staff_models.dart';
import '../controllers/events_controllers.dart';

/// The announcements feed. Staff can also post (every active member gets a notification) and delete.
class AnnouncementsScreen extends ConsumerStatefulWidget {
  const AnnouncementsScreen({super.key});

  @override
  ConsumerState<AnnouncementsScreen> createState() =>
      _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends ConsumerState<AnnouncementsScreen> {
  final _title = TextEditingController();
  final _body = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(announcementControllerProvider.notifier).load(),
    );
  }

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(announcementControllerProvider);
    final c = ref.read(announcementControllerProvider.notifier);
    final isStaff = switch (ref.watch(myRolesProvider)) {
      AsyncData(:final value) => hasStaffRole(value),
      _ => false,
    };
    return Scaffold(
      appBar: AppBar(
        title: Text(l.anTitle),
        leading: BackButton(onPressed: () => context.go('/account')),
      ),
      body: SingleChildScrollView(
        child: PageBody(
          maxWidth: 760,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              if (isStaff)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextField(
                          key: const Key('anFieldTitle'),
                          controller: _title,
                          decoration: InputDecoration(
                            labelText: l.anFieldTitle,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          key: const Key('anFieldBody'),
                          controller: _body,
                          maxLines: 3,
                          decoration: InputDecoration(labelText: l.anFieldBody),
                        ),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerRight,
                          child: FilledButton(
                            key: const Key('anPost'),
                            onPressed: () async {
                              if (await c.post(_title.text, _body.text)) {
                                _title.clear();
                                _body.clear();
                              }
                            },
                            child: Text(l.anPost),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              if (state.posted) Text(l.anPosted, key: const Key('anPosted')),
              if (state.error != null)
                Text(
                  opportunityErrorText(l, state.error!),
                  key: const Key('opError'),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              if (state.loading)
                const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (state.items.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(l.anEmpty, key: const Key('anEmpty')),
                )
              else
                for (final a in state.items)
                  Card(
                    key: Key('ann-${a.id}'),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const IconBadge(
                            Icons.campaign_outlined,
                            color: Color(0xFFF2A900),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  a.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium,
                                ),
                                if (a.createdAt != null)
                                  Text(
                                    DateFormat.yMMMd().add_jm().format(
                                      a.createdAt!.toLocal(),
                                    ),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall,
                                  ),
                                const SizedBox(height: 6),
                                Text(a.body),
                              ],
                            ),
                          ),
                          if (isStaff)
                            IconButton(
                              key: Key('anDelete-${a.id}'),
                              tooltip: l.anDelete,
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => c.delete(a.id),
                            ),
                        ],
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
