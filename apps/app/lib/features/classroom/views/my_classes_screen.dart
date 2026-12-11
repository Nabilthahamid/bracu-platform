import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../staff/controllers/staff_controller.dart';
import '../controllers/classroom_controllers.dart';
import '../models/classroom_models.dart';
import 'class_text.dart';

/// The Teaching tab and the Create button are shown only to people with the teacher role.
/// (The server refuses create_class for anyone else.)
bool isTeacherRole(Set<String> roles) => roles.contains('teacher');

class MyClassesScreen extends ConsumerStatefulWidget {
  const MyClassesScreen({super.key});

  @override
  ConsumerState<MyClassesScreen> createState() => _MyClassesScreenState();
}

class _MyClassesScreenState extends ConsumerState<MyClassesScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(myClassesControllerProvider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(myClassesControllerProvider);
    final roles = ref.watch(myRolesProvider).value ?? const <String>{};
    final teacher = isTeacherRole(roles);
    final showTeaching = teacher || s.teaching.isNotEmpty;

    Widget list(List<ClassRoom> items, String emptyTitle, String? emptyMsg) {
      if (s.loading && !s.loaded) return const SkeletonList(count: 4);
      if (s.error != null && items.isEmpty) {
        return Center(child: ClassErrorLine(s.error));
      }
      if (items.isEmpty) {
        return EmptyState(
          icon: Icons.school_outlined,
          title: emptyTitle,
          message: emptyMsg,
        );
      }
      return RefreshIndicator(
        onRefresh: () => ref.read(myClassesControllerProvider.notifier).load(),
        child: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: items.length,
          itemBuilder: (_, i) => StaggerIn(
            index: i,
            child: _ClassCard(items[i]),
          ),
        ),
      );
    }

    final enrolled = list(s.enrolled, l.clsEmptyEnrolled, l.clsEmptyEnrolledMsg);
    final actions = <Widget>[
      if (!teacher)
        IconButton(
          key: const Key('requestTeacher'),
          tooltip: l.clsRequestTeacher,
          icon: const Icon(Icons.workspace_premium_outlined),
          onPressed: () => context.push('/classes/teacher-request'),
        ),
    ];

    final body = showTeaching
        ? DefaultTabController(
            length: 2,
            child: Column(
              children: [
                TabBar(
                  tabs: [
                    Tab(key: const Key('tabTeaching'), text: l.clsTeaching),
                    Tab(key: const Key('tabEnrolled'), text: l.clsEnrolled),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      list(s.teaching, l.clsEmptyTeaching, null),
                      enrolled,
                    ],
                  ),
                ),
              ],
            ),
          )
        : enrolled;

    return Scaffold(
      appBar: AppBar(title: Text(l.clsTitle), actions: actions),
      body: body,
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (teacher)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: FloatingActionButton.extended(
                key: const Key('createClass'),
                heroTag: 'createClass',
                onPressed: () => context.push('/classes/new'),
                icon: const Icon(Icons.add),
                label: Text(l.clsCreate),
              ),
            ),
          // the server refuses join_class for teachers
          if (!teacher)
            FloatingActionButton.extended(
              key: const Key('joinClass'),
              heroTag: 'joinClass',
              onPressed: () => context.push('/classes/join'),
              icon: const Icon(Icons.login),
              label: Text(l.clsJoin),
            ),
        ],
      ),
    );
  }
}

class _ClassCard extends StatelessWidget {
  const _ClassCard(this.c);
  final ClassRoom c;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Pressable(
      child: Card(
        child: ListTile(
          key: Key('class-${c.id}'),
          title: Text(c.title),
          subtitle: Text(
            '${c.term} · ${c.section}\n${l.clsTeacherLine(c.teacherName)}'
            '${c.isArchived ? '\n${l.clsArchivedBanner}' : ''}',
          ),
          isThreeLine: true,
          trailing: c.unreadCount > 0
              ? Badge(label: Text('${c.unreadCount}'))
              : const Icon(Icons.chevron_right),
          onTap: () => context.push('/classes/${c.id}'),
        ),
      ),
    );
  }
}
