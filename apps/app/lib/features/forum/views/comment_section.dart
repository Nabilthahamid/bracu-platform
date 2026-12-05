import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../models/comment.dart';
import 'author_line.dart';
import 'content_menu.dart';

/// The comments under one question or answer, plus a box to add one.
class CommentSection extends StatefulWidget {
  const CommentSection({
    super.key,
    required this.targetKind,
    required this.targetId,
    required this.comments,
    required this.onPost,
    required this.onAction,
  });

  final String targetKind;
  final String targetId;
  final List<Comment> comments;
  final Future<bool> Function(String body) onPost;
  final void Function(Comment comment, ContentAction action) onAction;

  @override
  State<CommentSection> createState() => _CommentSectionState();
}

class _CommentSectionState extends State<CommentSection> {
  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _post() async {
    final body = _text.text.trim();
    if (body.isEmpty) return;
    if (await widget.onPost(body)) _text.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(left: 8, top: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final c in widget.comments)
            Padding(
              key: Key('comment-${c.id}'),
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(c.body),
                        AuthorLine(
                          name: c.authorName,
                          role: c.authorRole,
                          createdAt: c.createdAt,
                          edited: c.editedAt != null,
                        ),
                      ],
                    ),
                  ),
                  ContentMenu(
                    idKey: c.id,
                    isMine: c.isMine,
                    onSelected: (a) => widget.onAction(c, a),
                  ),
                ],
              ),
            ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  key: Key('commentField-${widget.targetId}'),
                  controller: _text,
                  maxLength: 1000,
                  decoration: InputDecoration(
                    hintText: l.forumAddComment,
                    counterText: '',
                    isDense: true,
                  ),
                ),
              ),
              TextButton(
                key: Key('commentPost-${widget.targetId}'),
                onPressed: _post,
                child: Text(l.forumPostComment),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
