import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/assignment_controllers.dart';
import '../models/assignment_models.dart';
import 'asg_text.dart';

/// Create or edit an assignment, with an optional rubric. The server checks everything again.
class AssignmentEditorScreen extends ConsumerStatefulWidget {
  const AssignmentEditorScreen({super.key, required this.classId, this.editing});
  final String classId;
  final Assignment? editing;

  @override
  ConsumerState<AssignmentEditorScreen> createState() => _State();
}

class _RubricRow {
  final label = TextEditingController();
  final points = TextEditingController();
}

class _State extends ConsumerState<AssignmentEditorScreen> {
  late final TextEditingController _title = TextEditingController(text: widget.editing?.title ?? '');
  late final TextEditingController _instr = TextEditingController(text: widget.editing?.instructions ?? '');
  late final TextEditingController _max =
      TextEditingController(text: widget.editing == null ? '' : formatPoints(widget.editing!.maxPoints));
  late final TextEditingController _penalty = TextEditingController(text: '${widget.editing?.latePenaltyPercent ?? 0}');
  late DateTime? _due = widget.editing?.dueAt;
  late bool _late = widget.editing?.allowLate ?? false;
  late bool _resubmit = widget.editing?.allowResubmit ?? false;
  late AssignmentKind _kind = widget.editing?.kind ?? AssignmentKind.text;
  final _rubric = <_RubricRow>[];

  @override
  void dispose() {
    for (final c in [_title, _instr, _max, _penalty]) {
      c.dispose();
    }
    for (final r in _rubric) {
      r.label.dispose();
      r.points.dispose();
    }
    super.dispose();
  }

  AssignmentDraft _draft() => AssignmentDraft(
    id: widget.editing?.id,
    title: _title.text,
    instructions: _instr.text,
    dueAt: _due ?? DateTime.fromMillisecondsSinceEpoch(0),
    maxPoints: double.tryParse(_max.text.trim()) ?? 0,
    kind: _kind,
    allowLate: _late,
    latePenaltyPercent: int.tryParse(_penalty.text.trim()) ?? 0,
    allowResubmit: _resubmit,
    rubric: [for (final r in _rubric) (label: r.label.text, maxPoints: double.tryParse(r.points.text.trim()) ?? 0)],
  );

  Future<void> _save() async {
    final ok = await ref.read(assignmentEditorControllerProvider.notifier).save(widget.classId, _draft());
    if (ok && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(assignmentEditorControllerProvider);
    final d = _draft();
    return Scaffold(
      appBar: AppBar(title: Text(widget.editing == null ? l.asgNew : l.asgEdit)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(key: const Key('asgTitle'), controller: _title, maxLength: 200, decoration: InputDecoration(labelText: l.asgFieldTitle)),
          const SizedBox(height: 12),
          TextField(
            key: const Key('asgInstr'),
            controller: _instr,
            maxLength: 6000,
            minLines: 3,
            maxLines: 8,
            decoration: InputDecoration(labelText: l.asgFieldInstr),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('asgMax'),
            controller: _max,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(labelText: l.asgFieldMax),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            key: const Key('asgDue'),
            onPressed: () async {
              final t = await pickDateTime(context, _due);
              if (t != null) setState(() => _due = t);
            },
            icon: const Icon(Icons.event),
            label: Text(_due == null ? l.asgPickDate : formatWhen(context, _due!)),
          ),
          const SizedBox(height: 8),
          SegmentedButton<AssignmentKind>(
            segments: [
              ButtonSegment(value: AssignmentKind.text, label: Text(l.asgKindText)),
              ButtonSegment(value: AssignmentKind.file, label: Text(l.asgKindFile)),
              ButtonSegment(value: AssignmentKind.both, label: Text(l.asgKindBoth)),
            ],
            selected: {_kind},
            onSelectionChanged: (v) => setState(() => _kind = v.first),
          ),
          const SizedBox(height: 12),
          SwitchListTile(value: _late, onChanged: (v) => setState(() => _late = v), title: Text(l.asgAllowLate)),
          const SizedBox(height: 12),
          if (_late)
            TextField(
              key: const Key('asgPenalty'),
              controller: _penalty,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: l.asgPenalty),
            ),
          const SizedBox(height: 12),
          SwitchListTile(value: _resubmit, onChanged: (v) => setState(() => _resubmit = v), title: Text(l.asgResubmit)),
          const Divider(),
          Text(l.asgRubric, style: Theme.of(context).textTheme.titleSmall),
          for (var i = 0; i < _rubric.length; i++)
            Row(
              children: [
                Expanded(flex: 3, child: TextField(controller: _rubric[i].label, decoration: InputDecoration(labelText: l.asgRubricLabel))),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _rubric[i].points,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(labelText: l.asgRubricPoints),
                  ),
                ),
                IconButton(icon: const Icon(Icons.close), onPressed: () => setState(() => _rubric.removeAt(i))),
              ],
            ),
          TextButton.icon(
            key: const Key('addRubric'),
            onPressed: () => setState(() => _rubric.add(_RubricRow())),
            icon: const Icon(Icons.add),
            label: Text(l.asgAddRubric),
          ),
          if (_rubric.isNotEmpty) Text(l.asgRubricTotal(formatPoints(d.rubricTotal), formatPoints(d.maxPoints)), key: const Key('rubricTotal')),
          AsgErrorLine(s.error),
          const SizedBox(height: 12),
          BusyButton(key: const Key('asgSave'), label: l.asgSave, busy: s.busy, onPressed: _save),
        ],
      ),
    );
  }
}
