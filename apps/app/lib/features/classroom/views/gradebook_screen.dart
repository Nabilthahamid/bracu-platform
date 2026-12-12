import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/assignment_controllers.dart';
import 'asg_text.dart';

/// Teacher: a table of students by assignments and exams, and CSV export.
/// Student: only their own lines; a class average appears only when 3 or more grades are published.
class GradebookScreen extends ConsumerStatefulWidget {
  const GradebookScreen({super.key, required this.classId, required this.asTeacher});
  final String classId;
  final bool asTeacher;

  @override
  ConsumerState<GradebookScreen> createState() => _State();
}

class _State extends ConsumerState<GradebookScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(gradebookControllerProvider(widget.classId).notifier).load(asTeacher: widget.asTeacher));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(gradebookControllerProvider(widget.classId));
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.go('/classes/${widget.classId}')),
        title: Text(l.gbTitle),
        actions: [
          if (widget.asTeacher)
            IconButton(
              key: const Key('exportCsv'),
              tooltip: l.gbExport,
              icon: const Icon(Icons.ios_share),
              onPressed: () => ref.read(gradebookControllerProvider(widget.classId).notifier).export(),
            ),
        ],
      ),
      body: s.loading
          ? const SkeletonList(count: 4)
          : s.error != null
              ? Center(child: AsgErrorLine(s.error))
              : widget.asTeacher
                  ? _teacherTable(context, l, s)
                  : _studentList(context, l, s),
    );
  }

  Widget _teacherTable(BuildContext context, AppLocalizations l, GradebookState s) {
    final cols = s.columns;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SingleChildScrollView(
        child: DataTable(
          key: const Key('teacherGradebook'),
          columns: [
            DataColumn(label: Text(l.gbStudent)),
            for (final c in cols) DataColumn(label: Text('${c.title} (/${formatPoints(c.maxPoints)})')),
          ],
          rows: [
            for (final st in s.students)
              DataRow(cells: [
                DataCell(Text(st.name)),
                for (final c in cols)
                  DataCell(Text(s.cell(st.id, c.itemId) == null ? '-' : formatPoints(s.cell(st.id, c.itemId)!))),
              ]),
          ],
        ),
      ),
    );
  }

  Widget _studentList(BuildContext context, AppLocalizations l, GradebookState s) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        for (final i in s.mine)
          Card(
            child: ListTile(
              key: Key('gb-${i.id}'),
              leading: Icon(switch (i.kind) { 'exam' => Icons.event_note_outlined, 'quiz' => Icons.quiz_outlined, _ => Icons.assignment_outlined }),
              title: Text(i.title),
              subtitle: Text([
                formatWhen(context, i.whenAt),
                if (i.kind == 'assignment') statusLabel(l, i.status),
                if (i.classAverage != null) l.gbClassAverage(formatPoints(i.classAverage!)),
              ].join(' · ')),
              trailing: Text(
                i.points == null ? l.gbNoGrade : '${formatPoints(i.points!)} / ${formatPoints(i.maxPoints)}',
                key: Key('gbPoints-${i.id}'),
              ),
            ),
          ),
      ],
    );
  }
}
