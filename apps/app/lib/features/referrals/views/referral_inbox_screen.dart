import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../opportunities/views/opportunity_text.dart';
import '../controllers/referral_inbox_controller.dart';
import '../models/referral_status.dart';
import 'referral_text.dart';
import 'timeline.dart';

/// Section g (alumni): requests with the student's summary. Accept as referred, decline, then
/// update progress. The resume opens only through a 60-second link while the request is open.
class ReferralInboxScreen extends ConsumerStatefulWidget {
  const ReferralInboxScreen({super.key});

  @override
  ConsumerState<ReferralInboxScreen> createState() => _ReferralInboxScreenState();
}

class _ReferralInboxScreenState extends ConsumerState<ReferralInboxScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(referralInboxControllerProvider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(referralInboxControllerProvider);
    final ctrl = ref.read(referralInboxControllerProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.rfInboxTitle),
        leading: BackButton(onPressed: () => context.go('/account')),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: state.loading
              ? const SkeletonList()
              : ListView(
                  padding: const EdgeInsets.all(12),
                  children: [
                    if (state.error != null) Text(opportunityErrorText(l, state.error!), key: const Key('rfError')),
                    if (state.items.isEmpty) EmptyState(key: const Key('rfInboxEmpty'), icon: Icons.inbox_outlined, title: l.rfInboxEmpty),
                    for (final r in state.items)
                      Card(
                        key: Key('rfi-${r.id}'),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(r.studentName ?? '', style: Theme.of(context).textTheme.titleMedium),
                              if ((r.studentHeadline ?? '').isNotEmpty) Text(r.studentHeadline!),
                              if ((r.studentSummary ?? '').isNotEmpty) Text(r.studentSummary!),
                              Text(l.rfForPost(r.opportunityTitle ?? '')),
                              if ((r.message ?? '').isNotEmpty) Text('"${r.message}"'),
                              Chip(key: Key('rfiStatus-${r.id}'), label: Text(referralStatusText(l, r.status))),
                              ReferralTimeline(events: r.events),
                              Wrap(
                                spacing: 6, runSpacing: 6,
                                children: [
                                  if (r.resumeFileId != null)
                                    OutlinedButton(
                                      key: Key('rfiResume-${r.id}'),
                                      onPressed: () => ctrl.openResume(r.id),
                                      child: Text(l.rfOpenResume),
                                    ),
                                  for (final m in nextMoves(r.status, asStudent: false))
                                    FilledButton.tonal(
                                      key: Key('rfiMove-${r.id}-${m.db}'),
                                      onPressed: state.busy ? null : () => ctrl.move(r.id, m),
                                      child: Text(referralMoveText(l, m)),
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
      ),
    );
  }
}
