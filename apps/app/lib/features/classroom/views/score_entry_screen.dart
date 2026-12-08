import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/assignment_controllers.dart';
import '../controllers/classroom_controllers.dart';
import '../models/assignment_models.dart';
import 'asg_text.dart';

/// A table: one row per student, one box for the score. Blank rows are skipped.
class ScoreEntryScreen extends ConsumerStatefulWidget {
  const ScoreEntryScreen({super.key, required this.classId, required this.exam});
  final String classId;
  final Exam exam;

  @override
  ConsumerState<ScoreEntryScreen> createState() => _State();
}

class _State extends ConsumerState<ScoreEntryScreen> {
  final _boxes = <String, TextEditingController>{};

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      await ref.read(classDetailControllerProvider(widget.classId).notifier).load();
      await ref.read(examControllerProvider(widget.classId).notifier).loadScores(widget.exam.id);
    });
  }

  @override
  void dispose() {
    for (final c in _boxes.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final people = ref.watch(classDetailControllerProvider(widget.classId)).people.where((p) => p.role == 'student').toList();
    final ex = ref.watch(examControllerProvider(widget.classId));
    for (final p in people) {
      _boxes.putIfAbsent(p.userId, () => TextEditingController(text: ex.scores[p.userId] == null ? '' : formatPoints(ex.scores[p.userId]!)));
    }
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: Text('${widget.exam.title} · ${l.examScores}'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          for (final p in people)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Expanded(child: Text(p.fullName)),
                  SizedBox(
                    width: 140,
                    child: TextField(
                      key: Key('score-${p.userId}'),
                      controller: _boxes[p.userId],
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(labelText: l.examScoreOf(formatPoints(widget.exam.maxPoints))),
                    ),
                  ),
                ],
              ),
            ),
          AsgErrorLine(ex.error),
          const SizedBox(height: 8),
          BusyButton(
            key: const Key('saveScores'),
            label: l.asgSave,
            busy: ex.busy,
            onPressed: () async {
              final ok = await ref.read(examControllerProvider(widget.classId).notifier).saveScores(
                widget.exam,
                {for (final e in _boxes.entries) e.key: e.value.text},
              );
              if (ok && context.mounted) showFeedback(context, l.asgSaved);
            },
          ),
        ],
      ),
    );
  }
}
