import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../opportunities/views/opportunity_text.dart';
import '../../opportunities/views/staff_gate.dart';
import '../controllers/placement_review_controller.dart';
import '../../../core/widgets/interactive_widgets.dart';

/// Section i (staff only): offers waiting for a placement (Create) and placements waiting for
/// confirmation (Verify). Only a verified placement is ever counted.
class PlacementReviewScreen extends ConsumerWidget {
  const PlacementReviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    return StaffGate(
      title: l.rfPlacementsTitle,
      onStaff: (r) => r.read(placementReviewControllerProvider.notifier).load(),
      child: Consumer(
        builder: (context, ref, _) {
          final state = ref.watch(placementReviewControllerProvider);
          final ctrl = ref.read(placementReviewControllerProvider.notifier);
          if (state.loading && state.items.isEmpty) return const SkeletonList();
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: const EdgeInsets.all(12),
                children: [
                  Text(l.rfPlacementsHelp),
                  if (state.error != null) Text(opportunityErrorText(l, state.error!), key: const Key('plError')),
                  if (state.items.isEmpty) Center(child: Text(l.rfPlacementsEmpty, key: const Key('plEmpty'))),
                  for (final p in state.items)
                    Card(
                      key: Key('pl-${p.placementId ?? p.referralId}'),
                      child: ListTile(
                        title: Text(p.studentName ?? ''),
                        subtitle: Text([
                          p.opportunityTitle ?? '',
                          if ((p.organization ?? '').isNotEmpty) p.organization!,
                          if ((p.alumniName ?? '').isNotEmpty) l.rfVia(p.alumniName!),
                        ].join(' · ')),
                        trailing: p.placementId == null
                            ? FilledButton(
                                key: Key('plCreate-${p.referralId}'),
                                onPressed: state.busy ? null : () => ctrl.create(p.referralId!),
                                child: Text(l.rfCreatePlacement),
                              )
                            : FilledButton(
                                key: Key('plVerify-${p.placementId}'),
                                onPressed: state.busy ? null : () => ctrl.verify(p.placementId!),
                                child: Text(l.rfVerifyPlacement),
                              ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
