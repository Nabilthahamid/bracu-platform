import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../opportunities/views/staff_gate.dart';
import '../controllers/business_controllers.dart';
import '../models/business_models.dart';
import 'business_text.dart';
import '../../../core/widgets/interactive_widgets.dart';

/// Staff: pending and reported listings, flagged first. The link host is shown in plain text and
/// "Check link" opens the site outside the app.
class BusinessModerationScreen extends ConsumerWidget {
  const BusinessModerationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    return StaffGate(
      title: l.bizModTitle,
      onStaff: (ref) =>
          ref.read(businessModerationControllerProvider.notifier).load(),
      child: const _Queue(),
    );
  }
}

class _Queue extends ConsumerWidget {
  const _Queue();

  Future<void> _reject(
    BuildContext context,
    WidgetRef ref,
    BusinessQueueItem item,
  ) async {
    final l = AppLocalizations.of(context);
    final reason = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.bizReject),
        content: TextField(
          key: const Key('bizRejectReason'),
          controller: reason,
          maxLength: 300,
          decoration: InputDecoration(labelText: l.bizRejectReason),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.bizCancel),
          ),
          FilledButton(
            key: const Key('bizRejectConfirm'),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l.bizReject),
          ),
        ],
      ),
    );
    final text = reason.text;
    if (ok == true) {
      await ref
          .read(businessModerationControllerProvider.notifier)
          .review(item.id, 'reject', reason: text);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(businessModerationControllerProvider);
    final c = ref.read(businessModerationControllerProvider.notifier);
    if (state.loading && state.items.isEmpty) {
      return const SkeletonList();
    }
    return SingleChildScrollView(
      child: PageBody(
        maxWidth: 760,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            if (state.error != null)
              Text(
                businessErrorText(l, state.error!),
                key: const Key('bizError'),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            if (state.items.isEmpty)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(l.bizModEmpty, key: const Key('bizEmpty')),
              ),
            for (final i in state.items)
              Card(
                key: Key('bizQueue-${i.id}'),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              i.name,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ),
                          if (i.status == BusinessStatus.flagged)
                            Chip(
                              key: Key('bizFlagged-${i.id}'),
                              label: Text(l.bizFlagged),
                              visualDensity: VisualDensity.compact,
                            ),
                        ],
                      ),
                      Text(i.shortDescription),
                      const SizedBox(height: 4),
                      Text(
                        i.linkHost,
                        key: Key('bizHost-${i.id}'),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text('${i.categoryName} · ${l.bizOwnerBy(i.ownerName)}'),
                      if (i.reportCount > 0)
                        Text(
                          '${l.bizReportCount(i.reportCount)}: '
                          '${i.reasons.map((r) => businessReasonDbText(l, r)).join(', ')}',
                          key: Key('bizReports-${i.id}'),
                        ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          OutlinedButton.icon(
                            key: Key('bizCheck-${i.id}'),
                            icon: const Icon(Icons.open_in_new),
                            label: Text(l.bizCheckLink),
                            onPressed: () => c.checkLink(i),
                          ),
                          const SizedBox(height: 12),
                          FilledButton(
                            key: Key('bizApprove-${i.id}'),
                            onPressed: state.busyId == i.id
                                ? null
                                : () => c.review(i.id, 'approve'),
                            child: Text(l.bizApprove),
                          ),
                          const SizedBox(height: 12),
                          OutlinedButton(
                            key: Key('bizHold-${i.id}'),
                            onPressed: state.busyId == i.id
                                ? null
                                : () => c.review(i.id, 'hold'),
                            child: Text(l.bizHold),
                          ),
                          const SizedBox(height: 12),
                          OutlinedButton(
                            key: Key('bizRejectBtn-${i.id}'),
                            onPressed: state.busyId == i.id
                                ? null
                                : () => _reject(context, ref, i),
                            child: Text(l.bizReject),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
