import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../staff/controllers/staff_controller.dart';
import '../../staff/models/staff_models.dart';
import '../controllers/classroom_controllers.dart';
import '../controllers/report_controllers.dart';
import '../models/classroom_models.dart';
import 'class_text.dart';
import 'assignments_tab.dart';
import 'exams_tab.dart';
import 'people_screen.dart';

class ClassHomeScreen extends ConsumerStatefulWidget {
  const ClassHomeScreen({super.key, required this.classId});
  final String classId;

  @override
  ConsumerState<ClassHomeScreen> createState() => _ClassHomeScreenState();
}

class _ClassHomeScreenState extends ConsumerState<ClassHomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(classDetailControllerProvider(widget.classId).notifier).load(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final provider = classDetailControllerProvider(widget.classId);
    final s = ref.watch(provider);
    final ctl = ref.read(provider.notifier);
    final c = s.classRoom;

    if (c == null) {
      return Scaffold(
        appBar: AppBar(
          leading: BackButton(onPressed: () => context.go('/classes')),
        ),
        body: s.error != null
            ? Center(child: ClassErrorLine(s.error))
            : const SkeletonList(count: 3),
      );
    }

    final isStaff = hasStaffRole(ref.watch(myRolesProvider).value ?? const {});
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(onPressed: () => context.go('/classes')),
          title: Text(c.title),
          actions: [
            if (!c.canWrite)
              IconButton(
                key: const Key('openStudy'),
                tooltip: l.clsStudy,
                icon: const Icon(Icons.auto_awesome_outlined),
                onPressed: () => context.push('/classes/${c.id}/study'),
              ),
            IconButton(
              key: const Key('openLessons'),
              tooltip: l.clsLessons,
              icon: const Icon(Icons.menu_book_outlined),
              onPressed: () => context.push('/classes/${c.id}/lessons'),
            ),
            IconButton(
              key: const Key('openQuizzes'),
              tooltip: l.clsQuizzes,
              icon: const Icon(Icons.quiz_outlined),
              onPressed: () => context.push('/classes/${c.id}/quizzes'),
            ),
            IconButton(
              key: const Key('openGradebook'),
              tooltip: l.gbTitle,
              icon: const Icon(Icons.grading_outlined),
              onPressed: () => context.push('/classes/${c.id}/gradebook', extra: c.canWrite),
            ),
            PopupMenuButton<String>(
              key: const Key('classMenu'),
              onSelected: (v) async {
                if (v == 'leave') {
                  final ok = await confirmDialog(context, title: l.clsLeave, body: l.clsLeaveBody);
                  if (ok && await ctl.leave() && context.mounted) context.go('/classes');
                } else if (v == 'archive') {
                  final ok = await confirmDialog(context, title: l.clsArchive, body: l.clsArchiveBody);
                  if (ok) await ctl.archive();
                } else if (v == 'attendance') {
                  context.push('/classes/${c.id}/attendance', extra: c.canWrite);
                } else if (v == 'progress') {
                  context.push('/classes/${c.id}/progress', extra: c.canWrite);
                } else if (v == 'endterm') {
                  final ok = await confirmDialog(context, title: l.eotTitle, body: l.eotBody);
                  if (ok && await ref.read(endOfTermControllerProvider(c.id).notifier).run()) await ctl.load();
                } else if (v == 'ai') {
                  context.push('/classes/${c.id}/ai');
                } else if (v == 'reset') {
                  await ctl.resetJoinCode();
                } else if (v == 'toggle') {
                  await ctl.setJoinEnabled(!(c.joinEnabled ?? true));
                }
              },
              itemBuilder: (_) => [
                PopupMenuItem(key: const Key('menuAttendance'), value: 'attendance', child: Text(l.attTitle)),
                PopupMenuItem(key: const Key('menuProgress'), value: 'progress', child: Text(l.progTitle)),
                if ((c.isTeacher || isStaff) && !c.isArchived)
                  PopupMenuItem(key: const Key('menuEndTerm'), value: 'endterm', child: Text(l.eotTitle)),
                if (c.isTeacher && !c.isArchived) ...[
                  PopupMenuItem(key: const Key('menuAi'), value: 'ai', child: Text(l.clsAiHelp)),
                  PopupMenuItem(value: 'reset', child: Text(l.clsResetCode)),
                  PopupMenuItem(value: 'toggle', child: Text(l.clsJoinOn)),
                ],
                if ((c.isTeacher || isStaff) && !c.isArchived)
                  PopupMenuItem(value: 'archive', child: Text(l.clsArchive)),
                if (!c.isTeacher)
                  PopupMenuItem(value: 'leave', child: Text(l.clsLeave)),
              ],
            ),
          ],
          bottom: TabBar(
            isScrollable: true,
            tabs: [
              Tab(key: const Key('tabAnnouncements'), text: l.clsTabAnnouncements),
              Tab(key: const Key('tabMaterials'), text: l.clsTabMaterials),
              Tab(key: const Key('tabAssignments'), text: l.clsTabAssignments),
              Tab(key: const Key('tabExams'), text: l.clsTabExams),
              Tab(key: const Key('tabPeople'), text: l.clsTabPeople),
            ],
          ),
        ),
        body: Column(
          children: [
            if (c.isArchived)
              MaterialBanner(
                content: Text(l.clsArchivedBanner),
                actions: const [SizedBox.shrink()],
              ),
            if (c.isTeacher && c.joinCode != null)
              ListTile(
                dense: true,
                leading: const Icon(Icons.vpn_key_outlined),
                title: SelectableText(l.clsJoinCodeLabel(c.joinCode!), key: const Key('joinCodeLabel')),
                trailing: Switch(
                  key: const Key('joinEnabled'),
                  value: c.joinEnabled ?? true,
                  onChanged: c.isArchived ? null : (v) => ctl.setJoinEnabled(v),
                ),
              ),
            ClassErrorLine(s.error),
            Expanded(
              child: TabBarView(
                children: [
                  _Announcements(classRoom: c, items: s.announcements, ctl: ctl, classId: widget.classId),
                  _Materials(classRoom: c, items: s.materials, classId: widget.classId, onChanged: ctl.load),
                  AssignmentsTab(classRoom: c),
                  ExamsTab(classRoom: c),
                  PeopleScreen(
                    people: s.people,
                    canRemove: c.isTeacher && !c.isArchived,
                    onRemove: (m) async {
                      await ctl.removeMember(m.userId);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Announcements extends StatelessWidget {
  const _Announcements({required this.classRoom, required this.items, required this.ctl, required this.classId});
  final ClassRoom classRoom;
  final List<Announcement> items;
  final ClassDetailController ctl;
  final String classId;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      floatingActionButton: classRoom.canWrite
          ? FloatingActionButton.extended(
              key: const Key('newAnnouncement'),
              heroTag: 'newAnnouncement',
              onPressed: () async {
                await context.push('/classes/$classId/announce');
                await ctl.load();
              },
              icon: const Icon(Icons.campaign_outlined),
              label: Text(l.clsNewAnnouncement),
            )
          : null,
      body: items.isEmpty
          ? EmptyState(icon: Icons.campaign_outlined, title: l.clsNoAnnouncements)
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: items.length,
              itemBuilder: (_, i) {
                final a = items[i];
                return Card(
                  child: ListTile(
                    key: Key('ann-${a.id}'),
                    leading: a.isPinned ? const Icon(Icons.push_pin_outlined) : null,
                    title: Text(a.title),
                    subtitle: Text(a.body),
                    trailing: classRoom.canWrite
                        ? IconButton(
                            tooltip: l.clsDelete,
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => ctl.deleteAnnouncement(a.id),
                          )
                        : null,
                  ),
                );
              },
            ),
    );
  }
}

class _Materials extends ConsumerWidget {
  const _Materials({required this.classRoom, required this.items, required this.classId, required this.onChanged});
  final ClassRoom classRoom;
  final List<ClassMaterial> items;
  final String classId;
  final Future<void> Function() onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final mc = ref.read(materialControllerProvider.notifier);
    return Scaffold(
      floatingActionButton: classRoom.canWrite
          ? FloatingActionButton.extended(
              key: const Key('addMaterial'),
              heroTag: 'addMaterial',
              onPressed: () async {
                await context.push('/classes/$classId/material');
                await onChanged();
              },
              icon: const Icon(Icons.upload_file_outlined),
              label: Text(l.clsAddMaterial),
            )
          : null,
      body: items.isEmpty
          ? EmptyState(icon: Icons.folder_open_outlined, title: l.clsNoMaterials)
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: items.length,
              itemBuilder: (_, i) {
                final m = items[i];
                return Card(
                  child: ListTile(
                    key: Key('mat-${m.id}'),
                    leading: Icon(switch (m.kind) {
                      MaterialKind.file => Icons.description_outlined,
                      MaterialKind.link => Icons.link,
                      MaterialKind.text => Icons.notes,
                    }),
                    title: Text(m.title),
                    subtitle: Text([
                      if (m.topic != null) m.topic!,
                      if (!m.isPublished) l.clsDraft,
                      if (m.kind == MaterialKind.text && m.body != null) m.body!,
                    ].join(' · ')),
                    onTap: m.kind == MaterialKind.text ? null : () => mc.open(m),
                    trailing: classRoom.canWrite
                        ? PopupMenuButton<String>(
                            onSelected: (v) async {
                              if (v == 'publish') await mc.setPublished(m.id, !m.isPublished);
                              if (v == 'delete') await mc.delete(m.id);
                              await onChanged();
                            },
                            itemBuilder: (_) => [
                              PopupMenuItem(
                                value: 'publish',
                                child: Text(m.isPublished ? l.clsUnpublish : l.clsPublish),
                              ),
                              PopupMenuItem(value: 'delete', child: Text(l.clsDelete)),
                            ],
                          )
                        : (m.kind == MaterialKind.text ? null : const Icon(Icons.open_in_new)),
                  ),
                );
              },
            ),
    );
  }
}
