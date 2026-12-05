import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';

/// Shown only on items OCSAR staff verified.
class VerifiedBadge extends StatelessWidget {
  const VerifiedBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Chip(
      key: const Key('verifiedBadge'),
      avatar: const Icon(Icons.verified, size: 16),
      label: Text(l.pfVerifiedByStaff),
      visualDensity: VisualDensity.compact,
    );
  }
}
