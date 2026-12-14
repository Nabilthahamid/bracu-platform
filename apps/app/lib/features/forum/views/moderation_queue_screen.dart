import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../staff/controllers/staff_controller.dart';
import '../../staff/models/staff_models.dart';
import '../controllers/moderation_controller.dart';
import '../models/forum_report.dart';
import 'forum_error_text.dart';
import '../../../core/widgets/interactive_widgets.dart';

/// Staff only: reported posts with Dismiss, Remove and Restore, a logged "Reveal author"
/// for anonymous questions, and tag management. A student who opens this address sees
/// only "staff only"; the server also refuses every call.
class ModerationQueueScreen extends ConsumerStatefulWidget {
  const ModerationQueueScreen({super.key});

  @override
  ConsumerState<ModerationQueueScreen> createState() =>
      _ModerationQueueScreenState();
}

class _ModerationQueueScreenState extends ConsumerState<ModerationQueueScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final roles = await ref.read(myRolesProvider.future);
      if (hasStaffRole(roles) && mounted) {
        await ref.read(moderationControllerProvider.notifier).load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final roles = ref.watch(myRolesProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.modTitle),
        leading: BackButton(onPressed: () => context.go('/account')),
      ),
      body: switch (roles) {
        AsyncData(:final value) when hasStaffRole(value) => const _Queue(),
        AsyncData() || AsyncError() => Center(
          child: Text(l.staffOnly, key: const Key('staffOnly')),
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _Queue extends ConsumerStatefulWidget {
  const _Queue();

  @override
  ConsumerState<_Queue> createState() => _QueueState();
}

class _QueueState extends ConsumerState<_Queue> {
  final _tag = TextEditingController();

  @override
  void dispose() {
    _tag.dispose();
    super.dispose();
  }

  Future<void> _reveal(String questionId) async {
    final l = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Text(l.modRevealConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.forumCancel),
          ),
          FilledButton(
            key: const Key('revealConfirm'),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.modReveal),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(moderationControllerProvider.notifier).reveal(questionId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(moderationControllerProvider);
    final c = ref.read(moderationControllerProvider.notifier);
    if (state.loading && state.items.isEmpty) return const SkeletonList();
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (state.error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  forumErrorText(l, state.error!),
                  key: const Key('modError'),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            if (state.items.isEmpty)
              Text(l.modEmpty, key: const Key('modEmpty')),
            for (final r in state.items)
              _ReportCard(
                key: Key('report-${r.reportId}'),
                report: r,
                revealedName: r.questionId == null
                    ? null
                    : state.revealed[r.questionId],
                onResolve: (action, note) =>
                    c.resolve(r.reportId, action, note: note),
                onReveal: r.targetKind == 'question' && r.isAnonymous
                    ? () => _reveal(r.targetId)
                    : null,
              ),
            const Divider(height: 32),
            Text(
              l.modTagsTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: [
                for (final t in state.tags)
                  InputChip(
                    key: Key('modTag-${t.id}'),
                    label: Text(t.name),
                    selected: t.isActive,
                    tooltip: t.isActive ? l.modTagRetire : l.modTagActivate,
                    onPressed: () => c.saveTag(t.name, isActive: !t.isActive),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const Key('modTagField'),
                    controller: _tag,
                    decoration: InputDecoration(hintText: l.modTagHint),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  key: const Key('modTagAdd'),
                  onPressed: () async {
                    final name = _tag.text.trim();
                    if (name.isEmpty) return;
                    await c.saveTag(name);
                    _tag.clear();
                  },
                  child: Text(l.modTagAdd),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportCard extends StatefulWidget {
  const _ReportCard({
    super.key,
    required this.report,
    required this.revealedName,
    required this.onResolve,
    required this.onReveal,
  });

  final ForumReport report;
  final String? revealedName;
  final void Function(String action, String? note) onResolve;
  final VoidCallback? onReveal;

  @override
  State<_ReportCard> createState() => _ReportCardState();
}

class _ReportCardState extends State<_ReportCard> {
  final _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  String _reason(AppLocalizations l, String r) => switch (r) {
    'scam' => l.forumReasonScam,
    'spam' => l.forumReasonSpam,
    'harassment' => l.forumReasonHarassment,
    'wrong_info' => l.forumReasonWrongInfo,
    _ => l.forumReasonOther,
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final r = widget.report;
    final id = r.reportId;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8, runSpacing: 8,
              children: [
                Text(l.modReportCount(r.reportCount)),
                Text(r.reasons.map((x) => _reason(l, x)).join(', ')),
                if (r.isAnonymous) Text(l.modAnonymousQuestion),
              ],
            ),
            const SizedBox(height: 8),
            Text(r.snippet),
            if (widget.revealedName != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  l.modRevealed(widget.revealedName!),
                  key: Key('revealed-$id'),
                ),
              ),
            const SizedBox(height: 8),
            TextField(
              key: Key('modNote-$id'),
              controller: _note,
              decoration: InputDecoration(labelText: l.modNoteLabel),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton(
                  key: Key('dismiss-$id'),
                  onPressed: () => widget.onResolve('dismiss', _note.text),
                  child: Text(l.modDismiss),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  key: Key('remove-$id'),
                  onPressed: () => widget.onResolve('remove', _note.text),
                  child: Text(l.modRemove),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  key: Key('restore-$id'),
                  onPressed: () => widget.onResolve('restore', _note.text),
                  child: Text(l.modRestore),
                ),
                if (widget.onReveal != null)
                  TextButton(
                    key: Key('reveal-$id'),
                    onPressed: widget.onReveal,
                    child: Text(l.modReveal),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
