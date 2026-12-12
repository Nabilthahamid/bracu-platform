import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/report_controllers.dart';
import '../models/report_models.dart';
import 'asg_text.dart';

/// Progress for one class. A student sees their own; a teacher or ta sees one row per student.
/// Only published grades count.
class ProgressScreen extends ConsumerStatefulWidget {
  const ProgressScreen({super.key, required this.classId, required this.canWrite});
  final String classId;
  final bool canWrite;

  @override
  ConsumerState<ProgressScreen> createState() => _State();
}

class _State extends ConsumerState<ProgressScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(progressControllerProvider(widget.classId).notifier).load(writer: widget.canWrite));
  }

  Widget _card(AppLocalizations l, Progress p, {String? title}) => Card(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (title != null) Text(title, style: Theme.of(context).textTheme.titleSmall),
        Text(l.progAssignments('${p.submitted}', '${p.assignmentsTotal}')),
        Text(p.avgPercent == null ? l.progNoGrades : l.progAverage(p.avgPercent!.toStringAsFixed(1))),
        Text(p.attendancePercent == null ? l.progNoSessions : l.progAttendance('${p.attended}', '${p.sessionsTotal}', '${p.attendancePercent}')),
        Text(l.progLessons('${p.lessonsDone}', '${p.lessonsTotal}')),
      ]),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(progressControllerProvider(widget.classId));
    return Scaffold(
      appBar: AppBar(leading: BackButton(onPressed: () => context.go('/classes/${widget.classId}')), title: Text(l.progTitle)),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text(l.progNote),
        AsgErrorLine(s.error),
        if (s.mine != null) _card(l, s.mine!),
        for (final p in s.students) _card(l, p, title: p.name),
      ]),
    );
  }
}
