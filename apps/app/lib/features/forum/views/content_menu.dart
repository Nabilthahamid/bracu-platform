import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';

enum ContentAction { edit, delete, report }

/// The "..." menu on a question, answer or comment. Your own post offers Edit and Delete;
/// someone else's offers Report. The server enforces both again.
class ContentMenu extends StatelessWidget {
  const ContentMenu({
    super.key,
    required this.idKey,
    required this.isMine,
    required this.onSelected,
  });

  final String idKey;
  final bool isMine;
  final void Function(ContentAction action) onSelected;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PopupMenuButton<ContentAction>(
      key: Key('menu-$idKey'),
      onSelected: onSelected,
      itemBuilder: (_) => [
        if (isMine) ...[
          PopupMenuItem(
            key: Key('edit-$idKey'),
            value: ContentAction.edit,
            child: Text(l.forumEdit),
          ),
          PopupMenuItem(
            key: Key('delete-$idKey'),
            value: ContentAction.delete,
            child: Text(l.forumDelete),
          ),
        ] else
          PopupMenuItem(
            key: Key('report-$idKey'),
            value: ContentAction.report,
            child: Text(l.forumReport),
          ),
      ],
    );
  }
}
