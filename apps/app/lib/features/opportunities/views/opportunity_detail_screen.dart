import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/opportunity_detail_controller.dart';
import '../models/opportunity_fit.dart';
import '../models/opportunity_states.dart';
import 'opportunity_text.dart';

const _reportReasons = ['scam', 'spam', 'wrong_info', 'harassment', 'other'];

/// Section b: all details, the fit chip, Apply (with a leaving-the-app notice), Ask for a
/// referral (only when somebody can be asked), Share and Report.
class OpportunityDetailScreen extends ConsumerStatefulWidget {
  const OpportunityDetailScreen({super.key, required this.id});
  final String id;

  @override
  ConsumerState<OpportunityDetailScreen> createState() => _OpportunityDetailScreenState();
}

class _OpportunityDetailScreenState extends ConsumerState<OpportunityDetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(opportunityDetailControllerProvider(widget.id).notifier).load());
  }

  Future<void> _apply() async {
    final l = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.opLeavingTitle),
        content: Text(l.opLeavingBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.opCancel)),
          FilledButton(
            key: const Key('opLeaveContinue'),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.opContinue),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(opportunityDetailControllerProvider(widget.id).notifier).openApply();
    }
  }

  Future<void> _report() async {
    final l = AppLocalizations.of(context);
    final reason = await showDialog<String>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(l.opReportTitle),
        children: [
          for (final r in _reportReasons)
            SimpleDialogOption(
              key: Key('opReason-$r'),
              onPressed: () => Navigator.pop(ctx, r),
              child: Text(switch (r) {
                'scam' => l.opReasonScam,
                'spam' => l.opReasonSpam,
                'wrong_info' => l.opReasonWrong,
                'harassment' => l.opReasonHarass,
                _ => l.opReasonOther,
              }),
            ),
        ],
      ),
    );
    if (reason != null) {
      await ref.read(opportunityDetailControllerProvider(widget.id).notifier).report(reason);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(opportunityDetailControllerProvider(widget.id));
    final ctrl = ref.read(opportunityDetailControllerProvider(widget.id).notifier);
    final o = state.opportunity;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.opDetailTitle),
        leading: BackButton(onPressed: () => context.go('/opportunities')),
      ),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : o == null
          ? Center(
              child: Text(
                opportunityErrorText(l, state.error!),
                key: const Key('opError'),
              ),
            )
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(o.title, style: Theme.of(context).textTheme.titleLarge, key: const Key('opTitle')),
                    if ((o.organization ?? '').isNotEmpty) Text(o.organization!),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6, runSpacing: 6,
                      children: [
                        Chip(label: Text(opportunityTypeText(l, o.type))),
                        if (o.isRemote == true) Chip(label: Text(l.opRemote)),
                        if ((o.location ?? '').isNotEmpty) Chip(label: Text(o.location!)),
                        if (o.hasReferral) Chip(label: Text(l.opHasReferral)),
                        if (o.deadlineAt != null)
                          Chip(label: Text(l.opDeadlineOn(DateFormat.yMMMd().format(o.deadlineAt!)))),
                      ],
                    ),
                    if (state.fit != null) _FitChip(fit: state.fit!),
                    const SizedBox(height: 12),
                    Text(o.description ?? '', key: const Key('opDescription')),
                    if (o.skills.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(l.opSkillsRequired, style: Theme.of(context).textTheme.titleSmall),
                      Wrap(spacing: 6, runSpacing: 6, children: [for (final s in o.skills) Chip(label: Text(s))]),
                    ],
                    if (o.minCgpa != null) Text(l.opMinCgpaIs(o.minCgpa!.toStringAsFixed(2))),
                    if ((o.degree ?? '').isNotEmpty) Text(l.opDegreeIs(o.degree!)),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        FilledButton.icon(
                          key: const Key('opApply'),
                          onPressed: _apply,
                          icon: const Icon(Icons.open_in_new),
                          label: Text(l.opApply),
                        ),
                        if (state.hasCandidates && !o.isMine)
                          OutlinedButton.icon(
                            key: const Key('opAskReferral'),
                            onPressed: () => context.go('/opportunities/${o.id}/referral'),
                            icon: const Icon(Icons.handshake_outlined),
                            label: Text(l.opAskReferral),
                          ),
                        OutlinedButton.icon(
                          key: const Key('opShare'),
                          onPressed: () => ctrl.share(o.title),
                          icon: const Icon(Icons.share),
                          label: Text(l.opShare),
                        ),
                        if (!o.isMine)
                          TextButton.icon(
                            key: const Key('opReport'),
                            onPressed: _report,
                            icon: const Icon(Icons.flag_outlined),
                            label: Text(l.opReport),
                          ),
                      ],
                    ),
                    if (state.notice == DetailNotice.reported)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(l.opReported, key: const Key('opReported')),
                      ),
                    if (state.error != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(opportunityErrorText(l, state.error!), key: const Key('opError')),
                      ),
                    const SizedBox(height: 16),
                    Text(
                      l.opDisclaimer,
                      key: const Key('opDisclaimer'),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class _FitChip extends StatelessWidget {
  const _FitChip({required this.fit});
  final OpportunityFit fit;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Chip(key: const Key('opFit'), label: Text(l.opFitScore(fit.score))),
          if (fit.missingSkills.isNotEmpty)
            Text(l.opMissingSkills(fit.missingSkills.join(', ')), key: const Key('opMissing')),
          if (fit.eligibilityOk == false) Text(l.opNotEligible, key: const Key('opNotEligible')),
          if (fit.eligibilityOk == null) Text(l.opEligibilityUnknown),
        ],
      ),
    );
  }
}
