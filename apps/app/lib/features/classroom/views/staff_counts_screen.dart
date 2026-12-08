import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/report_controllers.dart';
import 'asg_text.dart';

String staffMetricLabel(AppLocalizations l, String m) => switch (m) {
  'classes_active' => l.scClassesActive,
  'classes_archived' => l.scClassesArchived,
  'students_in_classes' => l.scStudents,
  'teachers' => l.scTeachers,
  'assignments' => l.scAssignments,
  'quizzes' => l.scQuizzes,
  'attendance_sessions' => l.scSessions,
  _ => m,
};

/// Staff see counts only, never a name or a grade. A number under 5 shows as "fewer than 5".
class StaffCountsScreen extends ConsumerStatefulWidget {
  const StaffCountsScreen({super.key});

  @override
  ConsumerState<StaffCountsScreen> createState() => _State();
}

class _State extends ConsumerState<StaffCountsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(staffCountsControllerProvider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(staffCountsControllerProvider);
    return Scaffold(
      appBar: AppBar(leading: BackButton(onPressed: () => context.go('/account')), title: Text(l.scTitle)),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text(l.scNote),
        AsgErrorLine(s.error),
        for (final c in s.counts)
          ListTile(
            key: Key('sc-${c.metric}'),
            title: Text(staffMetricLabel(l, c.metric)),
            trailing: Text(c.value == null ? l.scFewer : '${c.value}'),
          ),
      ]),
    );
  }
}
