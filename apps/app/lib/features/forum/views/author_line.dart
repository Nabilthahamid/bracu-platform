import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';

/// "Name · Alumni · 5 Dec 2026 · edited". With no name it shows "Anonymous" and no role,
/// because the server sends neither for an anonymous post.
class AuthorLine extends StatelessWidget {
  const AuthorLine({
    super.key,
    required this.name,
    required this.role,
    required this.createdAt,
    this.edited = false,
  });

  final String? name;
  final String? role;
  final DateTime? createdAt;
  final bool edited;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final date = createdAt == null
        ? null
        : DateFormat.yMMMd(locale).format(createdAt!.toLocal());
    final scheme = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          name ?? l.forumAnonymous,
          style: Theme.of(context).textTheme.labelLarge,
        ),
        if (role == 'alumnus')
          Container(
            key: const Key('alumniBadge'),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: scheme.secondaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              l.forumAlumniBadge,
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
        if (date != null)
          Text(date, style: Theme.of(context).textTheme.bodySmall),
        if (edited)
          Text(l.forumEdited, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
