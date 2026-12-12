import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/ai_controllers.dart';
import '../models/quiz_models.dart';
import 'asg_text.dart';
import 'question_bank_screen.dart' show questionKindLabel;

/// Asks for question drafts: topic, how many, which kind. Returns the draft id, or null.
Future<String?> showAiQuizRequest(BuildContext context, WidgetRef ref, String classId) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _RequestSheet(classId: classId),
  );
}

class _RequestSheet extends ConsumerStatefulWidget {
  const _RequestSheet({required this.classId});
  final String classId;
  @override
  ConsumerState<_RequestSheet> createState() => _RequestState();
}

class _RequestState extends ConsumerState<_RequestSheet> {
  final _topic = TextEditingController();
  final _count = TextEditingController(text: '5');
  String _kind = 'mixed';

  @override
  void dispose() {
    _topic.dispose();
    _count.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(quizRequestControllerProvider(widget.classId));
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(l.aiDraftWithAi, style: Theme.of(context).textTheme.titleMedium),
          Text(l.aiDraftsNote),
          const SizedBox(height: 12),
          TextField(key: const Key('aiTopic'), controller: _topic, maxLength: 300, decoration: InputDecoration(labelText: l.aiTopic)),
          const SizedBox(height: 12),
          TextField(key: const Key('aiCount'), controller: _count, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l.aiCount)),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _kind,
            items: [
              DropdownMenuItem(value: 'mixed', child: Text(l.aiKindMixed)),
              DropdownMenuItem(value: 'mcq', child: Text(questionKindLabel(l, QuestionKind.mcq))),
              DropdownMenuItem(value: 'true_false', child: Text(questionKindLabel(l, QuestionKind.trueFalse))),
              DropdownMenuItem(value: 'short', child: Text(questionKindLabel(l, QuestionKind.short))),
            ],
            onChanged: (v) => setState(() => _kind = v ?? 'mixed'),
          ),
          const SizedBox(height: 12),
          AsgErrorLine(s.error),
          const SizedBox(height: 8),
          BusyButton(
            key: const Key('aiQuizRequest'),
            label: l.aiRequest,
            busy: s.busy,
            onPressed: () async {
              final id = await ref
                  .read(quizRequestControllerProvider(widget.classId).notifier)
                  .request(_topic.text, int.tryParse(_count.text.trim()) ?? 0, _kind);
              if (id != null && context.mounted) Navigator.pop(context, id);
            },
          ),
        ]),
      ),
    );
  }
}

/// The drafted questions. Each one is added to the question bank only when the teacher approves it.
class AiQuizDraftScreen extends ConsumerStatefulWidget {
  const AiQuizDraftScreen({super.key, required this.classId, required this.draftId});
  final String classId;
  final String draftId;

  @override
  ConsumerState<AiQuizDraftScreen> createState() => _State();
}

class _State extends ConsumerState<AiQuizDraftScreen> {
  Timer? _poll;
  int _ticks = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(quizDraftControllerProvider(widget.draftId).notifier).load());
    _poll = Timer.periodic(const Duration(seconds: 3), (_) {
      final d = ref.read(quizDraftControllerProvider(widget.draftId)).draft;
      if ((d == null || d.isWaiting) && _ticks++ < 40) ref.read(quizDraftControllerProvider(widget.draftId).notifier).load();
    });
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  String _correctText(AppLocalizations l, dynamic q) {
    final c = q.correct as String?;
    if (c == null || c.isEmpty) return '-';
    return switch (q.kind as QuestionKind) {
      QuestionKind.mcq => (int.tryParse(c) != null && int.parse(c) < (q.options as List).length) ? (q.options as List)[int.parse(c)] as String : c,
      QuestionKind.trueFalse => c == 'true' ? l.qzTrue : l.qzFalse,
      QuestionKind.short => c,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(quizDraftControllerProvider(widget.draftId));
    final ctl = ref.read(quizDraftControllerProvider(widget.draftId).notifier);
    final d = s.draft;
    return Scaffold(
      appBar: AppBar(leading: BackButton(onPressed: () => context.go('/classes/${widget.classId}/questions')), title: Text(l.aiQuizDraftTitle)),
      body: d == null
          ? (s.error != null ? Center(child: AsgErrorLine(s.error)) : const SkeletonList(count: 3))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(l.aiDraftBanner, key: const Key('aiBanner')),
                Text(d.topic, style: Theme.of(context).textTheme.titleMedium),
                AsgErrorLine(s.error),
                if (d.isWaiting) ...[
                  const SizedBox(height: 12),
                  Text(l.aiWaiting, key: const Key('aiWaiting')),
                  TextButton(onPressed: ctl.load, child: Text(l.aiRefresh)),
                ] else if (d.status == 'failed')
                  Text(l.aiFailed, key: const Key('aiFailed'))
                else ...[
                  Text(l.aiDraftsNote),
                  for (var i = 0; i < d.questions.length; i++)
                    Card(
                      key: Key('draftQ-$i'),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('${i + 1}. ${d.questions[i].prompt}', style: Theme.of(context).textTheme.titleSmall),
                          Text(questionKindLabel(l, d.questions[i].kind)),
                          for (final o in d.questions[i].options) Text('• $o'),
                          Text('${l.qzCorrectAnswer}: ${_correctText(l, d.questions[i])}'),
                          if (d.questions[i].explanation != null) Text(d.questions[i].explanation!),
                          Align(
                            alignment: Alignment.centerRight,
                            child: d.approved.contains(i)
                                ? Chip(label: Text(l.aiApproved), key: Key('approved-$i'))
                                : FilledButton.tonal(key: Key('approve-$i'), onPressed: s.busy ? null : () => ctl.approve(i), child: Text(l.aiApprove)),
                          ),
                        ]),
                      ),
                    ),
                  if (d.isReady) TextButton(key: const Key('discardAll'), onPressed: ctl.rejectAll, child: Text(l.aiDiscardAll)),
                ],
              ],
            ),
    );
  }
}
