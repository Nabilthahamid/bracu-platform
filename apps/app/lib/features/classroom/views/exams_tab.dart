import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/assignment_controllers.dart';
import '../models/assignment_models.dart';
import '../models/classroom_models.dart';
import 'asg_text.dart';

String examKindLabel(AppLocalizations l, ExamKind k) => switch (k) {
  ExamKind.midterm => l.examKindMidterm,
  ExamKind.finalExam => l.examKindFinal,
  ExamKind.quiz => l.examKindQuiz,
  ExamKind.viva => l.examKindViva,
};

/// The Exams tab: date, room and duration. The teacher can edit, enter scores and publish them.
class ExamsTab extends ConsumerStatefulWidget {
  const ExamsTab({super.key, required this.classRoom});
  final ClassRoom classRoom;

  @override
  ConsumerState<ExamsTab> createState() => _State();
}

class _State extends ConsumerState<ExamsTab> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(examControllerProvider(widget.classRoom.id).notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = widget.classRoom;
    final s = ref.watch(examControllerProvider(c.id));
    final ctl = ref.read(examControllerProvider(c.id).notifier);
    return Scaffold(
      floatingActionButton: c.canWrite
          ? FloatingActionButton.extended(
              key: const Key('newExam'),
              heroTag: 'newExam',
              onPressed: () async {
                await context.push('/classes/${c.id}/exam/new');
                if (mounted) await ctl.load();
              },
              icon: const Icon(Icons.add),
              label: Text(l.examNew),
            )
          : null,
      body: s.loading && s.items.isEmpty
          ? const SkeletonList(count: 3)
          : s.items.isEmpty
              ? EmptyState(icon: Icons.event_note_outlined, title: l.examEmpty)
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: s.items.length,
                  itemBuilder: (_, i) {
                    final e = s.items[i];
                    return Card(
                      child: ListTile(
                        key: Key('exam-${e.id}'),
                        leading: const Icon(Icons.event_note_outlined),
                        title: Text('${e.title} · ${examKindLabel(l, e.kind)}'),
                        subtitle: Text([
                          formatWhen(context, e.scheduledAt),
                          '${e.durationMinutes} min',
                          if (e.room != null) '${l.examRoom} ${e.room}',
                          if (e.status == 'scores_published') l.examScoresPublished,
                        ].join(' · ')),
                        trailing: c.canWrite
                            ? PopupMenuButton<String>(
                                onSelected: (v) async {
                                  if (v == 'edit') {
                                    await context.push('/classes/${c.id}/exam/new', extra: e);
                                  } else if (v == 'scores') {
                                    await context.push('/classes/${c.id}/exams/${e.id}/scores', extra: e);
                                  } else if (v == 'publish') {
                                    await ctl.publish(e.id);
                                  }
                                  if (mounted) await ctl.load();
                                },
                                itemBuilder: (_) => [
                                  if (e.status == 'scheduled') PopupMenuItem(value: 'edit', child: Text(l.asgEdit)),
                                  PopupMenuItem(value: 'scores', child: Text(l.examScores)),
                                  if (c.isTeacher) PopupMenuItem(value: 'publish', child: Text(l.examPublish)),
                                ],
                              )
                            : null,
                      ),
                    );
                  },
                ),
    );
  }
}

/// Create or edit an exam.
class ExamEditorScreen extends ConsumerStatefulWidget {
  const ExamEditorScreen({super.key, required this.classId, this.editing});
  final String classId;
  final Exam? editing;

  @override
  ConsumerState<ExamEditorScreen> createState() => _EditorState();
}

class _EditorState extends ConsumerState<ExamEditorScreen> {
  late final _title = TextEditingController(text: widget.editing?.title ?? '');
  late final _room = TextEditingController(text: widget.editing?.room ?? '');
  late final _duration = TextEditingController(text: '${widget.editing?.durationMinutes ?? 60}');
  late final _max = TextEditingController(text: widget.editing == null ? '' : formatPoints(widget.editing!.maxPoints));
  late DateTime? _at = widget.editing?.scheduledAt;
  late ExamKind _kind = widget.editing?.kind ?? ExamKind.midterm;

  @override
  void dispose() {
    for (final c in [_title, _room, _duration, _max]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(examControllerProvider(widget.classId));
    return Scaffold(
      appBar: AppBar(title: Text(widget.editing == null ? l.examNew : l.examEdit)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(key: const Key('examTitle'), controller: _title, maxLength: 200, decoration: InputDecoration(labelText: l.asgFieldTitle)),
          const SizedBox(height: 12),
          SegmentedButton<ExamKind>(
            segments: [for (final k in ExamKind.values) ButtonSegment(value: k, label: Text(examKindLabel(l, k)))],
            selected: {_kind},
            onSelectionChanged: (v) => setState(() => _kind = v.first),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            key: const Key('examWhen'),
            onPressed: () async {
              final t = await pickDateTime(context, _at);
              if (t != null) setState(() => _at = t);
            },
            icon: const Icon(Icons.event),
            label: Text(_at == null ? l.asgPickDate : formatWhen(context, _at!)),
          ),
          const SizedBox(height: 12),
          TextField(key: const Key('examDuration'), controller: _duration, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l.examDuration)),
          const SizedBox(height: 12),
          TextField(key: const Key('examRoom'), controller: _room, maxLength: 100, decoration: InputDecoration(labelText: l.examRoom)),
          const SizedBox(height: 12),
          TextField(
            key: const Key('examMax'),
            controller: _max,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l.asgFieldMax),
          ),
          const SizedBox(height: 12),
          AsgErrorLine(s.error),
          const SizedBox(height: 12),
          BusyButton(
            key: const Key('examSave'),
            label: l.asgSave,
            busy: s.busy,
            onPressed: () async {
              final ok = await ref.read(examControllerProvider(widget.classId).notifier).save(
                ExamDraft(
                  id: widget.editing?.id,
                  title: _title.text,
                  kind: _kind,
                  scheduledAt: _at ?? DateTime.fromMillisecondsSinceEpoch(0),
                  durationMinutes: int.tryParse(_duration.text.trim()) ?? 0,
                  room: _room.text.trim().isEmpty ? null : _room.text.trim(),
                  maxPoints: double.tryParse(_max.text.trim()) ?? 0,
                ),
              );
              if (ok && context.mounted) context.pop();
            },
          ),
        ],
      ),
    );
  }
}
