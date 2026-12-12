import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../ask_router/views/ask_alumni_card.dart';
import '../controllers/question_detail_controller.dart';
import '../models/answer.dart';
import '../models/comment.dart';
import '../models/forum_states.dart';
import 'author_line.dart';
import 'comment_section.dart';
import 'content_menu.dart';
import 'forum_error_text.dart';
import 'report_dialog.dart';
import 'vote_column.dart';
import '../../../core/widgets/interactive_widgets.dart';

/// One question with its answers and comments. The accepted answer is listed first
/// (the server orders it that way). Accept shows only to the asker; Edit and Delete only
/// on your own posts; Report on everyone else's.
class QuestionDetailScreen extends ConsumerStatefulWidget {
  const QuestionDetailScreen({super.key, required this.questionId});
  final String questionId;

  @override
  ConsumerState<QuestionDetailScreen> createState() =>
      _QuestionDetailScreenState();
}

class _QuestionDetailScreenState extends ConsumerState<QuestionDetailScreen> {
  final _answer = TextEditingController();

  QuestionDetailController get _c =>
      ref.read(questionDetailControllerProvider(widget.questionId).notifier);

  @override
  void initState() {
    super.initState();
    Future.microtask(() => _c.load());
  }

  @override
  void dispose() {
    _answer.dispose();
    super.dispose();
  }

  String _noticeText(AppLocalizations l, ForumNotice n) => switch (n) {
    ForumNotice.posted => l.forumNoticePosted,
    ForumNotice.reported => l.forumNoticeReported,
    ForumNotice.deleted => l.forumNoticeDeleted,
    ForumNotice.edited => l.forumNoticeEdited,
    ForumNotice.resolved => l.forumNoticeResolved,
  };

  Future<String?> _editDialog(String initial) {
    final l = AppLocalizations.of(context);
    final text = TextEditingController(text: initial);
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: TextField(
          key: const Key('editField'),
          controller: text,
          autofocus: true,
          minLines: 2,
          maxLines: 8,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l.forumCancel),
          ),
          FilledButton(
            key: const Key('editSave'),
            onPressed: () => Navigator.pop(ctx, text.text),
            child: Text(l.forumSave),
          ),
        ],
      ),
    );
  }

  Future<void> _act(
    ContentAction action,
    String kind,
    String id,
    String body,
  ) async {
    switch (action) {
      case ContentAction.edit:
        final text = await _editDialog(body);
        if (text != null) await _c.edit(kind, id, text);
      case ContentAction.delete:
        if (await confirmDelete(context)) {
          final ok = await _c.delete(kind, id);
          if (ok && kind == 'question' && mounted) context.go('/forum');
        }
      case ContentAction.report:
        final reason = await showReportDialog(context);
        if (reason != null) await _c.report(kind, id, reason);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final provider = questionDetailControllerProvider(widget.questionId);
    final state = ref.watch(provider);
    ref.listen(provider.select((s) => (s.notice, s.error)), (_, next) {
      final (notice, error) = next;
      final msg = error != null
          ? forumErrorText(l, error)
          : notice != null
          ? _noticeText(l, notice)
          : null;
      if (msg != null) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(msg)));
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(l.forumTitle),
        leading: BackButton(onPressed: () => context.go('/forum')),
      ),
      body: _body(context, l, state),
    );
  }

  Widget _body(
    BuildContext context,
    AppLocalizations l,
    QuestionDetailState state,
  ) {
    if (state.loading) return const SkeletonList();
    final q = state.question;
    if (q == null) {
      return Center(
        child: Text(
          state.error != null
              ? forumErrorText(l, state.error!)
              : l.forumErrNotFound,
          key: const Key('detailError'),
        ),
      );
    }
    final theme = Theme.of(context);
    List<Comment> commentsOf(String id) => state.comments[id] ?? const [];
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                VoteColumn(
                  idKey: q.id,
                  score: q.score,
                  myVote: q.myVote,
                  enabled: !q.isMine,
                  onVote: (v) => _c.vote('question', q.id, v),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(q.title, style: theme.textTheme.titleLarge),
                      if (q.body != null) ...[
                        const SizedBox(height: 8),
                        Text(q.body!),
                      ],
                      if (q.tags.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6, runSpacing: 6,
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
                    ],
                  ),
                ),
                ContentMenu(
                  idKey: q.id,
                  isMine: q.isMine,
                  onSelected: (a) => _act(a, 'question', q.id, q.body ?? ''),
                ),
              ],
            ),
            if (q.isMine) AskAlumniCard(questionId: q.id),
            CommentSection(
              targetKind: 'question',
              targetId: q.id,
              comments: commentsOf(q.id),
              onPost: (b) => _c.postComment('question', q.id, b),
              onAction: (c, a) => _act(a, 'comment', c.id, c.body),
            ),
            const Divider(height: 32),
            Text(
              l.forumAnswerCount(state.answers.length),
              key: const Key('answerCount'),
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            for (final a in state.answers)
              _AnswerCard(
                key: Key('answer-${a.id}'),
                answer: a,
                canAccept: q.isMine && !a.isAccepted,
                onVote: (v) => _c.vote('answer', a.id, v),
                onAccept: () => _c.accept(a.id),
                onMenu: (act) => _act(act, 'answer', a.id, a.body),
                comments: commentsOf(a.id),
                onComment: (b) => _c.postComment('answer', a.id, b),
                onCommentAction: (c, act) => _act(act, 'comment', c.id, c.body),
              ),
            const Divider(height: 32),
            Text(l.forumYourAnswer, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            TextField(
              key: const Key('answerField'),
              controller: _answer,
              minLines: 3,
              maxLines: 10,
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: FilledButton(
                key: const Key('answerPost'),
                onPressed: state.busy
                    ? null
                    : () async {
                        final body = _answer.text.trim();
                        if (body.isEmpty) return;
                        if (await _c.postAnswer(body)) _answer.clear();
                      },
                child: Text(l.forumPostAnswer),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnswerCard extends StatelessWidget {
  const _AnswerCard({
    super.key,
    required this.answer,
    required this.canAccept,
    required this.onVote,
    required this.onAccept,
    required this.onMenu,
    required this.comments,
    required this.onComment,
    required this.onCommentAction,
  });

  final Answer answer;
  final bool canAccept;
  final void Function(int) onVote;
  final VoidCallback onAccept;
  final void Function(ContentAction) onMenu;
  final List<Comment> comments;
  final Future<bool> Function(String) onComment;
  final void Function(Comment, ContentAction) onCommentAction;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final a = answer;
    return Card(
      color: a.isAccepted ? Colors.green.shade50 : null,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                VoteColumn(
                  idKey: a.id,
                  score: a.score,
                  myVote: a.myVote,
                  enabled: !a.isMine,
                  onVote: onVote,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (a.isAccepted)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            key: Key('accepted-${a.id}'),
                            children: [
                              Icon(
                                Icons.check_circle,
                                size: 18,
                                color: Colors.green.shade700,
                              ),
                              const SizedBox(width: 4),
                              Text(l.forumAccepted),
                            ],
                          ),
                        ),
                      Text(a.body),
                      const SizedBox(height: 8),
                      AuthorLine(
                        name: a.authorName,
                        role: a.authorRole,
                        createdAt: a.createdAt,
                        edited: a.editedAt != null,
                      ),
                      if (canAccept)
                        TextButton.icon(
                          key: Key('accept-${a.id}'),
                          onPressed: onAccept,
                          icon: const Icon(Icons.check),
                          label: Text(l.forumAcceptButton),
                        ),
                    ],
                  ),
                ),
                ContentMenu(idKey: a.id, isMine: a.isMine, onSelected: onMenu),
              ],
            ),
            CommentSection(
              targetKind: 'answer',
              targetId: a.id,
              comments: comments,
              onPost: onComment,
              onAction: onCommentAction,
            ),
          ],
        ),
      ),
    );
  }
}
