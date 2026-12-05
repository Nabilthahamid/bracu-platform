import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';

/// Asks why the post is being reported. Returns 'scam', 'spam', 'harassment',
/// 'wrong_info' or 'other', or null when cancelled.
Future<String?> showReportDialog(BuildContext context) {
  final l = AppLocalizations.of(context);
  final reasons = {
    'scam': l.forumReasonScam,
    'spam': l.forumReasonSpam,
    'harassment': l.forumReasonHarassment,
    'wrong_info': l.forumReasonWrongInfo,
    'other': l.forumReasonOther,
  };
  return showDialog<String>(
    context: context,
    builder: (ctx) => SimpleDialog(
      title: Text(l.forumReportTitle),
      children: [
        for (final e in reasons.entries)
          SimpleDialogOption(
            key: Key('reason-${e.key}'),
            onPressed: () => Navigator.pop(ctx, e.key),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(e.value),
            ),
          ),
      ],
    ),
  );
}

/// Asks the person to confirm a delete. Returns true when they confirm.
Future<bool> confirmDelete(BuildContext context) async {
  final l = AppLocalizations.of(context);
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      content: Text(l.forumDeleteConfirm),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(l.forumCancel),
        ),
        FilledButton(
          key: const Key('confirmDelete'),
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(l.forumDelete),
        ),
      ],
    ),
  );
  return ok ?? false;
}
