import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/quiz_controllers.dart';
import '../models/quiz_models.dart';
import 'asg_text.dart';
import 'question_bank_screen.dart' show questionKindLabel;

/// Create a quiz: settings, then pick questions from the bank and give each some points.
class QuizEditorScreen extends ConsumerStatefulWidget {
  const QuizEditorScreen({super.key, required this.classId});
  final String classId;

  @override
  ConsumerState<QuizEditorScreen> createState() => _State();
}

class _State extends ConsumerState<QuizEditorScreen> {
  final _title = TextEditingController();
  final _instr = TextEditingController();
  final _minutes = TextEditingController(text: '20');
  DateTime? _opens;
  DateTime? _closes;
  int _attempts = 1;
  bool _show = false;
  final _picked = <String, TextEditingController>{}; // question id -> points

  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(questionBankControllerProvider(widget.classId).notifier).load());
  }

  @override
  void dispose() {
    for (final c in [_title, _instr, _minutes, ..._picked.values]) {
      c.dispose();
    }
    super.dispose();
  }

  QuizDraft _draft() => QuizDraft(
    title: _title.text,
    instructions: _instr.text,
    durationMinutes: int.tryParse(_minutes.text.trim()) ?? 0,
    opensAt: _opens ?? DateTime.now(),
    closesAt: _closes ?? DateTime.fromMillisecondsSinceEpoch(0),
    maxAttempts: _attempts,
    showAnswers: _show,
    items: [for (final e in _picked.entries) (questionId: e.key, points: double.tryParse(e.value.text.trim()) ?? 0)],
  );

  Future<void> _save({required bool publish}) async {
    final ok = await ref.read(quizEditorControllerProvider.notifier).save(widget.classId, _draft(), publish: publish);
    if (ok && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(quizEditorControllerProvider);
    final bank = ref.watch(questionBankControllerProvider(widget.classId));
    return Scaffold(
      appBar: AppBar(title: Text(l.qzNew)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(key: const Key('qzTitle'), controller: _title, maxLength: 200, decoration: InputDecoration(labelText: l.qzFieldTitle)),
          const SizedBox(height: 12),
          TextField(key: const Key('qzInstr'), controller: _instr, maxLines: 3, decoration: InputDecoration(labelText: l.qzFieldInstr)),
          const SizedBox(height: 12),
          TextField(key: const Key('qzMinutes'), controller: _minutes, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l.qzDuration)),
          const SizedBox(height: 12),
          ListTile(
            key: const Key('qzOpens'),
            title: Text(l.qzOpens),
            subtitle: Text(_opens == null ? '-' : formatWhen(context, _opens!)),
            onTap: () async {
              final d = await pickDateTime(context, _opens ?? DateTime.now());
              if (d != null) setState(() => _opens = d);
            },
          ),
          ListTile(
            key: const Key('qzCloses'),
            title: Text(l.qzCloses),
            subtitle: Text(_closes == null ? '-' : formatWhen(context, _closes!)),
            onTap: () async {
              final d = await pickDateTime(context, _closes);
              if (d != null) setState(() => _closes = d);
            },
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<int>(
            initialValue: _attempts,
            decoration: InputDecoration(labelText: l.qzAttemptsField),
            items: [for (var i = 1; i <= 5; i++) DropdownMenuItem(value: i, child: Text('$i'))],
            onChanged: (v) => setState(() => _attempts = v ?? 1),
          ),
          const SizedBox(height: 12),
          SwitchListTile(key: const Key('qzShow'), title: Text(l.qzShowAnswers), value: _show, onChanged: (v) => setState(() => _show = v)),
          const Divider(),
          Text(l.qzPick, style: Theme.of(context).textTheme.titleMedium),
          if (bank.items.isEmpty) Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text(l.qzBankEmpty)),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              key: const Key('qzOpenBank'),
              icon: const Icon(Icons.library_add_outlined),
              label: Text(l.qzOpenBank),
              onPressed: () async {
                await context.push('/classes/${widget.classId}/questions');
                if (mounted) ref.read(questionBankControllerProvider(widget.classId).notifier).load();
              },
            ),
          ),
          for (final q in bank.items)
            ListTile(
              key: Key('pick-${q.id}'),
              leading: Checkbox(
                value: _picked.containsKey(q.id),
                onChanged: (v) => setState(() {
                  if (v == true) {
                    _picked[q.id] = TextEditingController(text: q.kind == QuestionKind.short ? '5' : '1');
                  } else {
                    _picked.remove(q.id)?.dispose();
                  }
                }),
              ),
              title: Text(q.prompt, maxLines: 2, overflow: TextOverflow.ellipsis),
              subtitle: Text(questionKindLabel(l, q.kind)),
              trailing: _picked.containsKey(q.id)
                  ? SizedBox(
                      width: 72,
                      child: TextField(
                        key: Key('points-${q.id}'),
                        controller: _picked[q.id],
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(labelText: l.qzPointsEach),
                      ),
                    )
                  : null,
            ),
          AsgErrorLine(s.error),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(child: OutlinedButton(key: const Key('qzSaveDraft'), onPressed: s.busy ? null : () => _save(publish: false), child: Text(l.qzSaveDraft))),
            const SizedBox(width: 8),
            Expanded(child: BusyButton(key: const Key('qzSavePublish'), label: l.qzSavePublish, busy: s.busy, onPressed: () => _save(publish: true))),
          ]),
        ],
      ),
    );
  }
}
