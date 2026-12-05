import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';

/// Up arrow, score, down arrow. [myVote] is 1, -1 or null. The buttons are off for your
/// own post ([enabled] false); the server refuses it as well.
class VoteColumn extends StatelessWidget {
  const VoteColumn({
    super.key,
    required this.idKey,
    required this.score,
    required this.myVote,
    required this.enabled,
    required this.onVote,
  });

  final String idKey;
  final int score;
  final int? myVote;
  final bool enabled;
  final void Function(int value) onVote;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          key: Key('voteUp-$idKey'),
          tooltip: l.forumUpvote,
          onPressed: enabled ? () => onVote(1) : null,
          color: myVote == 1 ? scheme.primary : null,
          icon: const Icon(Icons.arrow_upward),
        ),
        Text('$score', key: Key('score-$idKey')),
        IconButton(
          key: Key('voteDown-$idKey'),
          tooltip: l.forumDownvote,
          onPressed: enabled ? () => onVote(-1) : null,
          color: myVote == -1 ? scheme.primary : null,
          icon: const Icon(Icons.arrow_downward),
        ),
      ],
    );
  }
}
