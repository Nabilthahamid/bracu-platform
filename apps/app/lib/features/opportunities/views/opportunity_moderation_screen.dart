import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/opportunity_moderation_controller.dart';
import '../models/opportunity.dart';
import 'opportunity_text.dart';
import 'staff_gate.dart';

/// Section h (staff only): the queue, flagged posts first, then by scam score. Shows the
/// signals. Approve, Reject (a reason is required) or Hold. The score is a hint, not proof.
class OpportunityModerationScreen extends ConsumerWidget {
  const OpportunityModerationScreen({super.key});

  Future<void> _reject(BuildContext context, WidgetRef ref, String id) async {
    final reason = await showDialog<String>(
      context: context,
      builder: (ctx) => const _RejectDialog(),
    );
    if (reason != null) {
      await ref.read(opportunityModerationControllerProvider.notifier).reject(id, reason);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    return StaffGate(
      title: l.opModerationTitle,
      onStaff: (r) => r.read(opportunityModerationControllerProvider.notifier).load(),
      child: Consumer(
        builder: (context, ref, _) {
          final state = ref.watch(opportunityModerationControllerProvider);
          final ctrl = ref.read(opportunityModerationControllerProvider.notifier);
          if (state.loading && state.items.isEmpty) return const SkeletonList();
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: const EdgeInsets.all(12),
                children: [
                  if (state.error != null)
                    Text(opportunityErrorText(l, state.error!), key: const Key('omError')),
                  if (state.items.isEmpty) EmptyState(key: const Key('omEmpty'), icon: Icons.fact_check_outlined, title: l.opQueueEmpty),
                  for (final q in state.items)
                    Card(
                      key: Key('om-${q.id}'),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(q.title, style: Theme.of(context).textTheme.titleMedium),
                            Text('${q.organization ?? ''} · ${opportunityTypeText(l, q.type)} · ${q.posterName ?? ''}'),
                            Text(q.description ?? '', maxLines: 4, overflow: TextOverflow.ellipsis),
                            if ((q.applyUrl ?? '').isNotEmpty) Text(q.applyUrl!),
                            if ((q.applyEmail ?? '').isNotEmpty) Text(q.applyEmail!),
                            const SizedBox(height: 4),
                            Wrap(
                              spacing: 6, runSpacing: 6,
                              children: [
                                if (q.status == PostStatus.flagged) Chip(label: Text(l.opStatusFlagged)),
                                if (q.scamScore != null)
                                  Chip(key: Key('omScore-${q.id}'), label: Text(l.opScamScore(q.scamScore!.toStringAsFixed(2)))),
                                if (q.reportCount > 0) Chip(label: Text(l.opReports(q.reportCount))),
                                for (final s in q.signals.keys) Chip(label: Text(scamSignalText(l, s))),
                              ],
                            ),
                            Row(
                              children: [
                                FilledButton(
                                  key: Key('omApprove-${q.id}'),
                                  onPressed: state.busy ? null : () => ctrl.approve(q.id),
                                  child: Text(l.opApprove),
                                ),
                                const SizedBox(width: 6),
                                OutlinedButton(
                                  key: Key('omReject-${q.id}'),
                                  onPressed: state.busy ? null : () => _reject(context, ref, q.id),
                                  child: Text(l.opReject),
                                ),
                                const SizedBox(width: 6),
                                TextButton(
                                  key: Key('omHold-${q.id}'),
                                  onPressed: state.busy ? null : () => ctrl.hold(q.id),
                                  child: Text(l.opHold),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  TextButton(onPressed: () => context.go('/account'), child: Text(l.opBack)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Asks for the reason. It owns its text controller so the controller outlives the closing animation.
class _RejectDialog extends StatefulWidget {
  const _RejectDialog();

  @override
  State<_RejectDialog> createState() => _RejectDialogState();
}

class _RejectDialogState extends State<_RejectDialog> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l.opRejectTitle),
      content: TextField(
        key: const Key('omReasonField'),
        controller: _reason,
        maxLength: 300,
        decoration: InputDecoration(labelText: l.opRejectReason),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.opCancel)),
        FilledButton(
          key: const Key('omReasonSend'),
          onPressed: () => Navigator.pop(context, _reason.text),
          child: Text(l.opReject),
        ),
      ],
    );
  }
}
