import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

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
    return Card(
      child: ListTile(
        key: Key('opTile-${item.id}'),
        title: Text(item.title),
        subtitle: Text([
          if ((item.organization ?? '').isNotEmpty) item.organization!,
          opportunityTypeText(l, item.type),
          if (item.isRemote == true) l.opRemote else if ((item.location ?? '').isNotEmpty) item.location!,
          if (deadline != null) l.opDeadlineOn(DateFormat.yMMMd().format(deadline)),
        ].join(' · ')),
        trailing: item.hasReferral ? Chip(label: Text(l.opHasReferral), visualDensity: VisualDensity.compact) : null,
        onTap: () => context.go('/opportunities/${item.id}'),
      ),
    );
  }
}
