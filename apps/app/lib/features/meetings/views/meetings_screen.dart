import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../opportunities/views/opportunity_text.dart';
import '../controllers/meeting_controllers.dart';
import '../models/meeting_models.dart';
import 'meeting_text.dart';
import 'time_offer_dialog.dart';

/// "Meetings": requests, offered times and scheduled meetings. A student can ask for a new one;
/// both people can offer times, accept one, cancel or finish. The server decides every move.
class MeetingsScreen extends ConsumerStatefulWidget {
  const MeetingsScreen({super.key});

  @override
  ConsumerState<MeetingsScreen> createState() => _MeetingsScreenState();
}

class _MeetingsScreenState extends ConsumerState<MeetingsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(meetingListControllerProvider.notifier).load(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(meetingListControllerProvider);
    final c = ref.read(meetingListControllerProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.mtTitle),
        leading: BackButton(onPressed: () => context.go('/account')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('mtAsk'),
        onPressed: () => context.go('/meetings/new'),
        icon: const Icon(Icons.add),
        label: Text(l.mtAsk),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 96),
        child: PageBody(
          maxWidth: 780,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Card(
                child: SwitchListTile(
                  key: const Key('mtEmailSwitch'),
                  title: Text(l.mtEmailReminder),
                  subtitle: Text(l.mtEmailReminderSub),
                  value: state.emailReminders,
                  onChanged: c.setEmailReminders,
                ),
              ),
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
                  child: Text(l.mtEmpty, key: const Key('mtEmpty')),
                )
              else
                for (final m in state.items)
                  _MeetingCard(meeting: m, busy: state.busyId == m.id),
            ],
          ),
        ),
      ),
    );
  }
}

class _MeetingCard extends ConsumerWidget {
  const _MeetingCard({required this.meeting, required this.busy});
  final Meeting meeting;
  final bool busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = ref.read(meetingListControllerProvider.notifier);
    final t = Theme.of(context).textTheme;
    final fmt = DateFormat.yMMMEd().add_jm();
    final m = meeting;
    final pending = m.pendingOffers;
    return Card(
      key: Key('meeting-${m.id}'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const IconBadge(Icons.event_available_outlined),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(m.topic, style: t.titleMedium),
                      Text(l.mtWith(m.otherName), style: t.bodySmall),
                    ],
                  ),
                ),
                Chip(
                  key: Key('mtStatus-${m.id}'),
                  label: Text(meetingStatusText(l, m.status)),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              children: [
                Chip(
                  label: Text(meetingKindText(l, m.kind)),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            if ((m.message ?? '').isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(m.message!),
              ),
            if (m.status == MeetingStatus.scheduled &&
                m.scheduledAt != null) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(Icons.schedule, size: 18),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      '${fmt.format(m.scheduledAt!.toLocal())} · ${l.mtMinutes(m.durationMin ?? 30)}',
                      key: Key('mtWhen-${m.id}'),
                      style: t.titleSmall,
                    ),
                  ),
                ],
              ),
              if ((m.scheduledNote ?? '').isNotEmpty)
                Text(m.scheduledNote!, style: t.bodySmall),
            ],
            if (m.status.isOpen) ...[
              const SizedBox(height: 10),
              Text(l.mtOffers, style: t.labelLarge),
              if (pending.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(l.mtNoOffers, style: t.bodySmall),
                )
              else
                for (final o in pending)
                  Padding(
                    key: Key('offer-${o.id}'),
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${o.mine ? l.mtOfferedByYou : l.mtOfferedByThem}: ${fmt.format(o.startsAt.toLocal())} · ${l.mtMinutes(o.durationMin)}'
                            '${(o.note ?? '').isEmpty ? '' : '\n${o.note}'}',
                          ),
                        ),
                        if (o.mine)
                          TextButton(
                            key: Key('mtWithdraw-${o.id}'),
                            onPressed: busy
                                ? null
                                : () => c.withdrawOffer(m, o.id),
                            child: Text(l.mtWithdraw),
                          )
                        else ...[
                          FilledButton(
                            key: Key('mtAccept-${o.id}'),
                            onPressed: busy ? null : () => c.accept(m, o.id),
                            child: Text(l.mtAccept),
                          ),
                          const SizedBox(width: 4),
                          TextButton(
                            key: Key('mtDeclineOffer-${o.id}'),
                            onPressed: busy
                                ? null
                                : () => c.declineOffer(m, o.id),
                            child: Text(l.mtDeclineOffer),
                          ),
                        ],
                      ],
                    ),
                  ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    key: Key('mtOffer-${m.id}'),
                    icon: const Icon(Icons.add_alarm),
                    onPressed: busy
                        ? null
                        : () async {
                            final offer = await showTimeOfferDialog(context);
                            if (offer != null) await c.propose(m, offer);
                          },
                    label: Text(l.mtOfferTime),
                  ),
                  if (m.canDecline)
                    TextButton(
                      key: Key('mtDecline-${m.id}'),
                      onPressed: busy ? null : () => c.decline(m),
                      child: Text(l.mtDeclineRequest),
                    ),
                  if (m.canComplete(DateTime.now()))
                    FilledButton(
                      key: Key('mtDone-${m.id}'),
                      onPressed: busy ? null : () => c.complete(m),
                      child: Text(l.mtDone),
                    ),
                  TextButton(
                    key: Key('mtCancel-${m.id}'),
                    onPressed: busy ? null : () => c.cancel(m),
                    child: Text(l.mtCancel),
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
