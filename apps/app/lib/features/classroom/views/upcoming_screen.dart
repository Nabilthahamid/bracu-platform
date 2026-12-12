import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/assignment_controllers.dart';
import 'asg_text.dart';

/// An agenda of the next 30 days: due dates and exams across all the student's classes.
class UpcomingScreen extends ConsumerStatefulWidget {
  const UpcomingScreen({super.key});

  @override
  ConsumerState<UpcomingScreen> createState() => _State();
}

class _State extends ConsumerState<UpcomingScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(upcomingControllerProvider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(upcomingControllerProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l.upTitle)),
      body: s.loading
          ? const SkeletonList(count: 4)
          : s.error != null
              ? Center(child: AsgErrorLine(s.error))
              : s.items.isEmpty
                  ? EmptyState(icon: Icons.event_available_outlined, title: l.upEmpty)
                  : ListView(
                      padding: const EdgeInsets.all(12),
                      children: [
                        for (final i in s.items)
                          Card(
                            child: ListTile(
                              key: Key('up-${i.id}'),
                              leading: Icon(switch (i.kind) { 'exam' => Icons.event_note_outlined, 'quiz' => Icons.quiz_outlined, _ => Icons.assignment_outlined }),
                              title: Text(i.title),
                              subtitle: Text('${i.courseCode} · ${formatWhen(context, i.whenAt)}'),
                              trailing: i.done ? Chip(label: Text(l.upDone)) : Text(switch (i.kind) { 'exam' => l.upExam, 'quiz' => l.upQuiz, _ => l.upAssignment }),
                              onTap: () => context.push(switch (i.kind) {
                                'exam' => '/classes/${i.classId}',
                                'quiz' => '/classes/${i.classId}/quizzes/${i.id}',
                                _ => '/classes/${i.classId}/assignments/${i.id}',
                              }),
                            ),
                          ),
                      ],
                    ),
    );
  }
}
