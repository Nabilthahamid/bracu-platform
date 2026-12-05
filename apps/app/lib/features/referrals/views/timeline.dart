import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../models/referral_event.dart';
import 'referral_text.dart';

/// The history of one request, oldest first.
class ReferralTimeline extends StatelessWidget {
  const ReferralTimeline({super.key, required this.events});
  final List<ReferralEvent> events;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final e in events)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.circle, size: 10),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    [
                      referralStatusText(l, e.to),
                      if (e.at != null) DateFormat.yMMMd().format(e.at!.toLocal()),
                      if ((e.note ?? '').isNotEmpty) '"${e.note}"',
                    ].join(' · '),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
