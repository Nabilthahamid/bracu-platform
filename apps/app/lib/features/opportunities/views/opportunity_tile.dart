import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../models/opportunity.dart';
import 'opportunity_text.dart';

/// One row of the list. Tapping opens the detail page.
class OpportunityTile extends StatelessWidget {
  const OpportunityTile({super.key, required this.item});
  final Opportunity item;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final deadline = item.deadlineAt;
    final scheme = Theme.of(context).colorScheme;
    final meta = <String>[
      opportunityTypeText(l, item.type),
      if (item.isRemote == true)
        l.opRemote
      else if ((item.location ?? '').isNotEmpty)
        item.location!,
    ];
    return HoverLift(
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: Key('opTile-${item.id}'),
          onTap: () => context.go('/opportunities/${item.id}'),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                const IconBadge(Icons.work_outline),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      if ((item.organization ?? '').isNotEmpty)
                        Text(
                          item.organization!,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          for (final m in meta)
                            Chip(
                              label: Text(m),
                              visualDensity: VisualDensity.compact,
                            ),
                          if (item.hasReferral)
                            Chip(
                              avatar: const Icon(
                                Icons.handshake_outlined,
                                size: 16,
                              ),
                              label: Text(l.opHasReferral),
                              visualDensity: VisualDensity.compact,
                              backgroundColor: scheme.secondaryContainer,
                            ),
                          if (deadline != null)
                            Chip(
                              avatar: const Icon(Icons.schedule, size: 16),
                              label: Text(
                                l.opDeadlineOn(
                                  DateFormat.yMMMd().format(deadline),
                                ),
                              ),
                              visualDensity: VisualDensity.compact,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
