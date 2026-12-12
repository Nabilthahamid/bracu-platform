import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/links/link_opener.dart';
import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/classroom_controllers.dart';
import '../controllers/quiz_controllers.dart';
import 'asg_text.dart';
import 'class_text.dart' show confirmDialog;

/// Modules and lessons of a class. A student ticks lessons done; a teacher or ta builds and publishes them.
class LessonsScreen extends ConsumerStatefulWidget {
  const LessonsScreen({super.key, required this.classId});
  final String classId;

  @override
  ConsumerState<LessonsScreen> createState() => _State();
}

class _State extends ConsumerState<LessonsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(classDetailControllerProvider(widget.classId).notifier).load();
      ref.read(lessonsControllerProvider(widget.classId).notifier).load();
    });
  }

  Future<void> _addModule() async {
    final l = AppLocalizations.of(context);
    final name = await _ask(context, l.lzAddModule, l.lzModuleName);
    if (name != null) await ref.read(lessonsControllerProvider(widget.classId).notifier).addModule(name);
  }

  Future<void> _addLesson(String moduleId) async {
    final l = AppLocalizations.of(context);
    final title = TextEditingController();
    final body = TextEditingController();
    final url = TextEditingController();
    var kind = 'text';
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => AlertDialog(
          title: Text(l.lzAddLesson),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              TextField(key: const Key('lessonTitle'), controller: title, decoration: InputDecoration(labelText: l.lzLessonTitle)),
              const SizedBox(height: 8),
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(value: 'text', label: Text(l.lzKindText)),
                  ButtonSegment(value: 'link', label: Text(l.lzKindLink)),
                ],
                selected: {kind},
                onSelectionChanged: (v) => set(() => kind = v.first),
              ),
              const SizedBox(height: 12),
              if (kind == 'text')
                TextField(key: const Key('lessonBody'), controller: body, maxLines: 6, decoration: InputDecoration(labelText: l.lzBody))
              else
                TextField(key: const Key('lessonUrl'), controller: url, keyboardType: TextInputType.url, decoration: InputDecoration(labelText: l.lzUrl)),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancelButton)),
            FilledButton(key: const Key('lessonSave'), onPressed: () => Navigator.pop(ctx, true), child: Text(l.saveButton)),
          ],
        ),
      ),
    );
    if (ok == true) {
      await ref.read(lessonsControllerProvider(widget.classId).notifier)
          .addLesson(moduleId, title: title.text, kind: kind, body: body.text, url: url.text);
    }
    title.dispose();
    body.dispose();
    url.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(lessonsControllerProvider(widget.classId));
    final ctl = ref.read(lessonsControllerProvider(widget.classId).notifier);
    final writer = ref.watch(classDetailControllerProvider(widget.classId)).classRoom?.canWrite ?? false;
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.go('/classes/${widget.classId}')),
        title: Text(l.lzTitle),
        actions: [
          if (writer)
            IconButton(key: const Key('addModule'), tooltip: l.lzAddModule, icon: const Icon(Icons.create_new_folder_outlined), onPressed: _addModule),
        ],
      ),
      body: s.loading && s.modules.isEmpty
          ? const SkeletonList(count: 3)
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [
                AsgErrorLine(s.error),
                if (!writer && s.progress.lessonsTotal > 0) ...[
                  Text(l.lzProgress('${s.progress.lessonsDone}', '${s.progress.lessonsTotal}'), key: const Key('lessonProgress')),
                  const SizedBox(height: 4),
                  LinearProgressIndicator(value: s.progress.lessonsDone / s.progress.lessonsTotal),
                  const SizedBox(height: 12),
                ],
                if (s.modules.isEmpty) EmptyState(icon: Icons.menu_book_outlined, title: l.lzEmpty),
                for (final m in s.modules)
                  Card(
                    key: Key('module-${m.id}'),
                    child: ExpansionTile(
                      initiallyExpanded: true,
                      title: Text(m.title),
                      trailing: writer
                          ? Row(mainAxisSize: MainAxisSize.min, children: [
                              IconButton(key: Key('addLesson-${m.id}'), tooltip: l.lzAddLesson, icon: const Icon(Icons.add), onPressed: () => _addLesson(m.id)),
                              IconButton(
                                tooltip: l.lzDeleteModule,
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () async {
                                  if (await confirmDialog(context, title: l.lzDeleteModule)) await ctl.deleteModule(m.id);
                                },
                              ),
                            ])
                          : null,
                      children: [
                        for (final les in s.lessonsOf(m.id))
                          ListTile(
                            key: Key('lesson-${les.id}'),
                            leading: writer
                                ? Icon(les.isPublished ? Icons.visibility_outlined : Icons.visibility_off_outlined)
                                : Checkbox(
                                    key: Key('done-${les.id}'),
                                    value: s.done.contains(les.id),
                                    onChanged: (_) => ctl.toggleDone(les.id),
                                  ),
                            title: Text(les.title),
                            subtitle: les.kind == 'text'
                                ? Text(les.body ?? '', maxLines: 4, overflow: TextOverflow.ellipsis)
                                : TextButton(
                                    onPressed: () => ref.read(linkOpenerProvider).open(les.url ?? ''),
                                    child: Text(l.lzOpenLink),
                                  ),
                            trailing: writer
                                ? Row(mainAxisSize: MainAxisSize.min, children: [
                                    TextButton(
                                      key: Key('publishLesson-${les.id}'),
                                      onPressed: () => ctl.publish(les.id, !les.isPublished),
                                      child: Text(les.isPublished ? l.lzUnpublish : l.lzPublish),
                                    ),
                                    IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => ctl.deleteLesson(les.id)),
                                  ])
                                : null,
                          ),
                      ],
                    ),
                  ),
              ],
            ),
    );
  }
}

/// A one-line text prompt. Null when cancelled or empty.
Future<String?> _ask(BuildContext context, String title, String label) async {
  final l = AppLocalizations.of(context);
  final c = TextEditingController();
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: TextField(key: const Key('askField'), controller: c, autofocus: true, decoration: InputDecoration(labelText: label)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancelButton)),
        FilledButton(key: const Key('askOk'), onPressed: () => Navigator.pop(ctx, true), child: Text(l.saveButton)),
      ],
    ),
  );
  final v = c.text;
  c.dispose();
  return ok == true ? v : null;
}
