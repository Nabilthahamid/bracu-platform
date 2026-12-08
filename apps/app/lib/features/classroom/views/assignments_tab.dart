import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/assignment_controllers.dart';
import '../models/assignment_models.dart';
import '../models/classroom_models.dart';
import 'asg_text.dart';

/// The Assignments tab of a class. Students see published work; the teacher also sees drafts.
class AssignmentsTab extends ConsumerStatefulWidget {
  const AssignmentsTab({super.key, required this.classRoom});
  final ClassRoom classRoom;

  @override
  ConsumerState<AssignmentsTab> createState() => _State();
}

class _State extends ConsumerState<AssignmentsTab> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(assignmentListControllerProvider(widget.classRoom.id).notifier).load());
  }

  Future<void> _reload() => ref.read(assignmentListControllerProvider(widget.classRoom.id).notifier).load();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = widget.classRoom;
    final s = ref.watch(assignmentListControllerProvider(c.id));
    return Scaffold(
      floatingActionButton: c.canWrite
          ? FloatingActionButton.extended(
              key: const Key('newAssignment'),
              heroTag: 'newAssignment',
              onPressed: () async {
                await context.push('/classes/${c.id}/assignment/new');
                if (mounted) await _reload();
              },
              icon: const Icon(Icons.add),
              label: Text(l.asgNew),
            )
          : null,
      body: s.loading && s.items.isEmpty
          ? const SkeletonList(count: 3)
          : s.items.isEmpty
              ? EmptyState(icon: Icons.assignment_outlined, title: l.asgEmpty)
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: s.items.length,
                  itemBuilder: (_, i) {
                    final a = s.items[i];
                    return Card(
                      child: ListTile(
                        key: Key('asg-${a.id}'),
                        leading: const Icon(Icons.assignment_outlined),
                        title: Text(a.title),
                        subtitle: Text('${l.asgDue(formatWhen(context, a.dueAt))} · ${l.asgPointsOf(formatPoints(a.maxPoints))}'),
                        trailing: switch (a.status) {
                          AssignmentStatus.draft => Chip(label: Text(l.asgDraftTag)),
                          AssignmentStatus.closed => Chip(label: Text(l.asgClosedTag)),
                          _ => const Icon(Icons.chevron_right),
                        },
                        onTap: () async {
                          await context.push('/classes/${c.id}/assignments/${a.id}');
                          if (mounted) await _reload();
                        },
                      ),
                    );
                  },
                ),
    );
  }
}
