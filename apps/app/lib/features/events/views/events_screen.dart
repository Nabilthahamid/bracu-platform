import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../opportunities/views/opportunity_text.dart';
import '../../staff/controllers/staff_controller.dart';
import '../../staff/models/staff_models.dart';
import '../controllers/events_controllers.dart';
import '../models/event_models.dart';

/// Events: upcoming or past, with "I'm going". Staff also see New event and Cancel event.
class EventsScreen extends ConsumerStatefulWidget {
  const EventsScreen({super.key});

  @override
  ConsumerState<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends ConsumerState<EventsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(eventListControllerProvider.notifier).load(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(eventListControllerProvider);
    final c = ref.read(eventListControllerProvider.notifier);
    final isStaff = switch (ref.watch(myRolesProvider)) {
      AsyncData(:final value) => hasStaffRole(value),
      _ => false,
    };
    return Scaffold(
      appBar: AppBar(
        title: Text(l.evTitle),
        leading: BackButton(onPressed: () => context.go('/account')),
      ),
      floatingActionButton: isStaff
          ? FloatingActionButton.extended(
              key: const Key('evNew'),
              onPressed: () => context.go('/staff/events/new'),
              icon: const Icon(Icons.add),
              label: Text(l.evNew),
            )
          : null,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 96),
        child: PageBody(
          maxWidth: 760,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              SegmentedButton<bool>(
                key: const Key('evSegment'),
                segments: [
                  ButtonSegment(value: false, label: Text(l.evUpcoming)),
                  ButtonSegment(value: true, label: Text(l.evPast)),
                ],
                selected: {state.past},
                onSelectionChanged: (s) => c.showPast(s.first),
              ),
              const SizedBox(height: 8),
              if (state.error != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    opportunityErrorText(l, state.error!),
                    key: const Key('opError'),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              if (state.loading)
                const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (state.items.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(l.evEmpty, key: const Key('evEmpty')),
                )
              else
                for (final e in state.items)
                  _EventCard(
                    event: e,
                    isStaff: isStaff,
                    busy: state.busyId == e.id,
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EventCard extends ConsumerWidget {
  const _EventCard({
    required this.event,
    required this.isStaff,
    required this.busy,
  });
  final EventItem event;
  final bool isStaff;
  final bool busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = ref.read(eventListControllerProvider.notifier);
    final t = Theme.of(context).textTheme;
    final when = DateFormat.yMMMEd().add_jm().format(event.startsAt.toLocal());
    final where = [
      event.venue,
      event.city,
    ].where((x) => x != null && x.isNotEmpty).join(', ');
    final ended = event.endsAt.isBefore(DateTime.now());
    return Card(
      key: Key('event-${event.id}'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const IconBadge(Icons.event_outlined),
                const SizedBox(width: 12),
                Expanded(child: Text(event.title, style: t.titleMedium)),
                if (event.cancelled)
                  Chip(
                    key: Key('evCancelled-${event.id}'),
                    label: Text(l.evCancelled),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(when, style: t.bodyMedium),
            if (where.isNotEmpty) Text(where, style: t.bodySmall),
            if ((event.description ?? '').isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(event.description!),
              ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Chip(
                  label: Text(l.evGoingCount(event.going)),
                  visualDensity: VisualDensity.compact,
                ),
                if (event.spotsLeft != null && !ended)
                  Chip(
                    label: Text(
                      event.isFull ? l.evFull : l.evSpotsLeft(event.spotsLeft!),
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            if (!event.cancelled && !ended) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (event.amGoing)
                    OutlinedButton(
                      key: Key('evLeave-${event.id}'),
                      onPressed: busy
                          ? null
                          : () => c.setGoing(event.id, false),
                      child: Text(l.evNotGoing),
                    )
                  else
                    FilledButton(
                      key: Key('evGo-${event.id}'),
                      onPressed: busy || event.isFull
                          ? null
                          : () => c.setGoing(event.id, true),
                      child: Text(l.evGoing),
                    ),
                  if (event.amGoing && (event.onlineUrl ?? '').isNotEmpty)
                    TextButton.icon(
                      key: Key('evJoin-${event.id}'),
                      icon: const Icon(Icons.videocam_outlined),
                      onPressed: () => launchUrl(Uri.parse(event.onlineUrl!)),
                      label: Text(l.evJoinLink),
                    ),
                  if (isStaff)
                    TextButton(
                      key: Key('evCancel-${event.id}'),
                      onPressed: busy ? null : () => c.cancelEvent(event.id),
                      child: Text(l.evCancelEvent),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
