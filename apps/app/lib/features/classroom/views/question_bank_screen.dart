import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/ai_controllers.dart';
import '../controllers/quiz_controllers.dart';
import '../models/quiz_models.dart';
import 'ai_quiz_draft_screen.dart';
import 'asg_text.dart';

String questionKindLabel(AppLocalizations l, QuestionKind k) => switch (k) {
  QuestionKind.mcq => l.qzKindMcq,
  QuestionKind.trueFalse => l.qzKindTf,
  QuestionKind.short => l.qzKindShort,
};

/// The teacher's question bank. Correct answers are visible here and nowhere a student can reach.
class QuestionBankScreen extends ConsumerStatefulWidget {
  const QuestionBankScreen({super.key, required this.classId});
  final String classId;

  @override
  ConsumerState<QuestionBankScreen> createState() => _State();
}

class _State extends ConsumerState<QuestionBankScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(questionBankControllerProvider(widget.classId).notifier).load();
      ref.read(aiSettingsControllerProvider(widget.classId).notifier).load();
    });
  }

  Future<void> _add() async {
    final d = await showModalBottomSheet<QuestionDraft>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _QuestionForm(),
    );
    if (d != null) await ref.read(questionBankControllerProvider(widget.classId).notifier).add(d);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(questionBankControllerProvider(widget.classId));
    return Scaffold(
      appBar: AppBar(leading: BackButton(onPressed: () => context.canPop() ? context.pop() : context.go('/classes/${widget.classId}/quizzes')), title: Text(l.clsQuestionBank),
        actions: [
          if (ref.watch(aiSettingsControllerProvider(widget.classId)).settings.quiz)
            IconButton(
              key: const Key('aiDraftQuestions'),
              tooltip: l.aiDraftWithAi,
              icon: const Icon(Icons.auto_awesome_outlined),
              onPressed: () async {
                final id = await showAiQuizRequest(context, ref, widget.classId);
                if (id != null && context.mounted) context.push('/classes/${widget.classId}/ai/quiz/$id');
              },
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('addQuestion'),
        onPressed: _add,
        icon: const Icon(Icons.add),
        label: Text(l.qzAddQuestion),
      ),
      body: s.loading && s.items.isEmpty
          ? const SkeletonList(count: 3)
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [
                AsgErrorLine(s.error),
                if (s.items.isEmpty) EmptyState(icon: Icons.quiz_outlined, title: l.qzBankEmpty),
                for (final q in s.items)
                  Card(
                    child: ListTile(
                      key: Key('question-${q.id}'),
                      title: Text(q.prompt),
                      subtitle: Text(questionKindLabel(l, q.kind)),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => ref.read(questionBankControllerProvider(widget.classId).notifier).delete(q.id),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}

class _QuestionForm extends StatefulWidget {
  const _QuestionForm();
  @override
  State<_QuestionForm> createState() => _FormState();
}

class _FormState extends State<_QuestionForm> {
  final _prompt = TextEditingController();
  final _expl = TextEditingController();
  final _model = TextEditingController();
  final _opts = [TextEditingController(), TextEditingController()];
  QuestionKind _kind = QuestionKind.mcq;
  int _correct = 0;
  bool _tf = true;

  @override
  void dispose() {
    for (final c in [_prompt, _expl, _model, ..._opts]) {
      c.dispose();
    }
    super.dispose();
  }

  QuestionDraft _draft() => QuestionDraft(
    kind: _kind,
    prompt: _prompt.text,
    options: _kind == QuestionKind.mcq ? [for (final o in _opts) o.text] : const [],
    correct: switch (_kind) {
      QuestionKind.mcq => '$_correct',
      QuestionKind.trueFalse => '$_tf',
      QuestionKind.short => _model.text,
    },
    explanation: _expl.text,
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          SegmentedButton<QuestionKind>(
            segments: [
              for (final k in QuestionKind.values) ButtonSegment(value: k, label: Text(questionKindLabel(l, k), overflow: TextOverflow.ellipsis)),
            ],
            selected: {_kind},
            onSelectionChanged: (v) => setState(() => _kind = v.first),
          ),
          const SizedBox(height: 8),
          TextField(key: const Key('qPrompt'), controller: _prompt, maxLines: 3, decoration: InputDecoration(labelText: l.qzPrompt)),
          if (_kind == QuestionKind.mcq) ...[
            RadioGroup<int>(
              groupValue: _correct,
              onChanged: (v) => setState(() => _correct = v ?? 0),
              child: Column(children: [
            for (var i = 0; i < _opts.length; i++)
              Row(children: [
                Radio<int>(value: i),
                Expanded(child: TextField(key: Key('qOption$i'), controller: _opts[i], decoration: InputDecoration(labelText: l.qzOption('${i + 1}')))),
              ]),
            ])),
            if (_opts.length < 6)
              TextButton.icon(
                key: const Key('qAddOption'),
                onPressed: () => setState(() => _opts.add(TextEditingController())),
                icon: const Icon(Icons.add),
                label: Text(l.qzAddOption),
              ),
          ],
          if (_kind == QuestionKind.trueFalse)
            SegmentedButton<bool>(
              segments: [ButtonSegment(value: true, label: Text(l.qzTrue)), ButtonSegment(value: false, label: Text(l.qzFalse))],
              selected: {_tf},
              onSelectionChanged: (v) => setState(() => _tf = v.first),
            ),
          const SizedBox(height: 12),
          if (_kind == QuestionKind.short)
            TextField(key: const Key('qModel'), controller: _model, maxLines: 2, decoration: InputDecoration(labelText: l.qzModelAnswer)),
          const SizedBox(height: 12),
          TextField(key: const Key('qExplanation'), controller: _expl, decoration: InputDecoration(labelText: l.qzExplanation)),
          const SizedBox(height: 12),
          FilledButton(key: const Key('qSave'), onPressed: () => Navigator.pop(context, _draft()), child: Text(l.saveButton)),
        ]),
      ),
    );
  }
}
