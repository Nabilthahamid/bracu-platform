import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/classroom_controllers.dart';
import '../controllers/quiz_controllers.dart';
import 'asg_text.dart';

String quizStatusLabel(AppLocalizations l, String s) => switch (s) {
  'draft' => l.qzStatusDraft,
  'closed' => l.qzStatusClosed,
  _ => l.qzStatusPublished,
};

/// Quizzes of a class. Students see published ones; the teacher also sees drafts and the question bank.
class QuizzesScreen extends ConsumerStatefulWidget {
  const QuizzesScreen({super.key, required this.classId});
  final String classId;

  @override
  ConsumerState<QuizzesScreen> createState() => _State();
}

class _State extends ConsumerState<QuizzesScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(classDetailControllerProvider(widget.classId).notifier).load();
      ref.read(quizListControllerProvider(widget.classId).notifier).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(quizListControllerProvider(widget.classId));
    final writer = ref.watch(classDetailControllerProvider(widget.classId)).classRoom?.canWrite ?? false;
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.go('/classes/${widget.classId}')),
        title: Text(l.qzTitle),
        actions: [
          if (writer)
            IconButton(
              key: const Key('openQuestionBank'),
              tooltip: l.clsQuestionBank,
              icon: const Icon(Icons.library_books_outlined),
              onPressed: () => context.push('/classes/${widget.classId}/questions'),
            ),
        ],
      ),
      floatingActionButton: writer
          ? FloatingActionButton.extended(
              key: const Key('newQuiz'),
              onPressed: () async {
                await context.push('/classes/${widget.classId}/quiz/new');
                if (mounted) await ref.read(quizListControllerProvider(widget.classId).notifier).load();
              },
              icon: const Icon(Icons.add),
              label: Text(l.qzNew),
            )
          : null,
      body: s.loading && s.items.isEmpty
          ? const SkeletonList(count: 3)
          : s.items.isEmpty
              ? EmptyState(icon: Icons.quiz_outlined, title: l.qzEmpty)
              : ListView(
                  padding: const EdgeInsets.all(12),
                  children: [
                    AsgErrorLine(s.error),
                    for (final q in s.items)
                      Card(
                        child: ListTile(
                          key: Key('quiz-${q.id}'),
                          leading: const Icon(Icons.quiz_outlined),
                          title: Text(q.title),
                          subtitle: Text('${l.qzMinutes('${q.durationMinutes}')} · ${l.qzClosesAt(formatWhen(context, q.closesAt))}'),
                          trailing: Chip(label: Text(quizStatusLabel(l, q.status))),
                          onTap: () => context.push('/classes/${widget.classId}/quizzes/${q.id}'),
                        ),
                      ),
                  ],
                ),
    );
  }
}
