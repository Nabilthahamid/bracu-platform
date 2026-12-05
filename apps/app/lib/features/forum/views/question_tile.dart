import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../models/question.dart';
import 'author_line.dart';

/// One question in the list: title, a short body, tags, answer count and score.
class QuestionTile extends StatelessWidget {
  const QuestionTile({super.key, required this.question, required this.onTap});

  final Question question;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final q = question;
    return Card(
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(q.title, style: theme.textTheme.titleMedium),
                if (q.body != null && q.body!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    q.body!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
                if (q.tags.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      for (final t in q.tags)
                        Chip(
                          label: Text(t.name),
                          visualDensity: VisualDensity.compact,
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 8),
                AuthorLine(
                  name: q.authorName,
                  role: q.authorRole,
                  createdAt: q.createdAt,
                  edited: q.editedAt != null,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      q.acceptedAnswerId != null
                          ? Icons.check_circle
                          : Icons.chat_bubble_outline,
                      size: 16,
                      color: q.acceptedAnswerId != null
                          ? Colors.green.shade700
                          : null,
                    ),
                    const SizedBox(width: 4),
                    Text(l.forumAnswerCount(q.answerCount)),
                    const SizedBox(width: 16),
                    const Icon(Icons.arrow_upward, size: 16),
                    Text('${q.score}'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
