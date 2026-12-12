import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/failure_text.dart';
import '../../../core/widgets/interactive_widgets.dart';
import '../../../core/widgets/verification_text.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/staff_controller.dart';
import '../models/staff_models.dart';

/// Staff only: people waiting for manual verification, with Approve and Reject.
/// The server checks the staff role again on every decision; this page only decides
/// what to show. A View talks only to its controller; it never touches Supabase.
class StaffQueueView extends ConsumerStatefulWidget {
  const StaffQueueView({super.key});

  @override
  ConsumerState<StaffQueueView> createState() => _StaffQueueViewState();
}

class _StaffQueueViewState extends ConsumerState<StaffQueueView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(staffControllerProvider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final roles = ref.watch(myRolesProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l.staffQueueTitle)),
      body: switch (roles) {
        AsyncData(:final value) when hasStaffRole(value) => const _Queue(),
        AsyncData() || AsyncError() => Center(
          child: Text(l.staffOnly, key: const Key('staffOnly')),
        ),
        _ => const SkeletonList(),
      },
    );
  }
}

class _Queue extends ConsumerWidget {
  const _Queue();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(staffControllerProvider);
    if (state.loading) return const SkeletonList();
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (state.failure != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  dataFailureText(l, state.failure!),
                  key: const Key('staffFailure'),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            if (state.reviewed)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(l.reviewDone, key: const Key('reviewDone')),
              ),
            if (state.pending.isEmpty)
              EmptyState(key: const Key('queueEmpty'), icon: Icons.verified_outlined, title: l.queueEmpty),
            for (final p in state.pending)
              _QueueRow(key: Key('pending-${p.id}'), item: p),
          ],
        ),
      ),
    );
  }
}

class _QueueRow extends ConsumerStatefulWidget {
  const _QueueRow({super.key, required this.item});
  final PendingVerification item;

  @override
  ConsumerState<_QueueRow> createState() => _QueueRowState();
}

class _QueueRowState extends ConsumerState<_QueueRow> {
  final _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _decide(bool approve) {
    ref
        .read(staffControllerProvider.notifier)
        .review(widget.item.id, approve: approve, note: _note.text);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final p = widget.item;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              p.personName ?? p.personEmail ?? p.id,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (p.personEmail != null && p.personName != null)
              Text(p.personEmail!),
            Text(verificationMethodText(l, p.method)),
            if (p.note != null) Text(p.note!),
            const SizedBox(height: 8),
            TextField(
              key: Key('note-${p.id}'),
              controller: _note,
              decoration: InputDecoration(labelText: l.requestDetailLabel),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: [
                FilledButton(
                  key: Key('approve-${p.id}'),
                  onPressed: () => _decide(true),
                  child: Text(l.approveButton),
                ),
                OutlinedButton(
                  key: Key('reject-${p.id}'),
                  onPressed: () => _decide(false),
                  child: Text(l.rejectButton),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
