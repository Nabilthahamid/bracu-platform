import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/quiz_controllers.dart';
import '../models/quiz_models.dart';
import 'asg_text.dart';
import 'class_text.dart' show confirmDialog;

/// Taking one attempt. Answers are saved as you go. The clock here is for display; the server refuses
/// answers after the due time and the expiry job submits an attempt that ran out.
class AttemptScreen extends ConsumerStatefulWidget {
  const AttemptScreen({super.key, required this.classId, required this.quizId, required this.attemptId});
  final String classId;
  final String quizId;
  final String attemptId;

  @override
  ConsumerState<AttemptScreen> createState() => _State();
}

class _State extends ConsumerState<AttemptScreen> {
  Timer? _tick;
  DateTime _now = DateTime.now();
  bool _autoSubmitted = false;
  final _text = <String, TextEditingController>{};
  final _debounce = <String, Timer>{};

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      await ref.read(quizDetailControllerProvider(widget.quizId).notifier).load(asTeacher: false);
      final mine = ref.read(quizDetailControllerProvider(widget.quizId)).mine;
      final a = mine.where((x) => x.id == widget.attemptId);
      await ref.read(runAttemptControllerProvider(widget.attemptId).notifier).load(a.isEmpty ? DateTime.now() : a.first.dueAt);
    });
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() => _now = DateTime.now());
      final s = ref.read(runAttemptControllerProvider(widget.attemptId));
      final due = s.dueAt;
      if (due != null && s.questions.isNotEmpty && s.result == null && !_autoSubmitted && !_now.isBefore(due)) {
        _autoSubmitted = true;
        _submit();
      }
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    for (final t in _debounce.values) {
      t.cancel();
    }
    for (final c in _text.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _flush() async {
    final ctl = ref.read(runAttemptControllerProvider(widget.attemptId).notifier);
    final pending = _debounce.keys.toList();
    for (final id in pending) {
      _debounce.remove(id)?.cancel();
      await ctl.answer(id, _text[id]?.text ?? '');
    }
  }

  Future<void> _submit() async {
    await _flush();
    await ref.read(runAttemptControllerProvider(widget.attemptId).notifier).submit();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(runAttemptControllerProvider(widget.attemptId));
    final ctl = ref.read(runAttemptControllerProvider(widget.attemptId).notifier);
    final back = '/classes/${widget.classId}/quizzes/${widget.quizId}';
    final r = s.result;
    if (r != null) {
      return Scaffold(
        appBar: AppBar(leading: BackButton(onPressed: () => context.go(back)), title: Text(l.qzSubmitted)),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Icon(Icons.check_circle_outline, size: 56),
            const SizedBox(height: 12),
            if (_autoSubmitted) Text(l.qzTimeUp, key: const Key('timeUp')),
            const SizedBox(height: 8),
            Text(
              r.published ? l.qzScore(formatPoints(r.points ?? 0), formatPoints(r.max)) : l.qzResultHidden,
              key: const Key('attemptResult'),
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton(key: const Key('backToQuiz'), onPressed: () => context.go(back), child: Text(l.qzTitle)),
          ]),
        ),
      );
    }
    final left = s.dueAt == null ? Duration.zero : RunAttemptController.remaining(s.dueAt!, _now);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(l.qzTimeLeft(_fmt(left)), key: const Key('timeLeft')),
      ),
      body: s.loading && s.questions.isEmpty
          ? const SkeletonList(count: 3)
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                AsgErrorLine(s.error),
                if (s.saveFailed) Text(l.qzSaveFailed, key: const Key('saveFailed'), style: TextStyle(color: Theme.of(context).colorScheme.error)),
                for (var i = 0; i < s.questions.length; i++) _question(context, l, ctl, s, i, s.questions[i]),
                const SizedBox(height: 12),
                BusyButton(
                  key: const Key('submitAttempt'),
                  label: l.qzSubmit,
                  busy: s.busy,
                  onPressed: () async {
                    if (await confirmDialog(context, title: l.qzSubmit, body: l.qzSubmitConfirm)) await _submit();
                  },
                ),
              ],
            ),
    );
  }

  static String _fmt(Duration d) {
    final m = d.inMinutes;
    final sec = d.inSeconds % 60;
    return '$m:${sec.toString().padLeft(2, '0')}';
  }

  Widget _question(BuildContext context, AppLocalizations l, RunAttemptController ctl, RunState s, int i, AttemptQuestion q) {
    final mine = s.answers[q.id];
    final Widget input = switch (q.kind) {
      QuestionKind.mcq => RadioGroup<String>(
        groupValue: mine,
        onChanged: (v) => ctl.answer(q.id, v ?? ''),
        child: Column(children: [
          for (var o = 0; o < q.options.length; o++) RadioListTile<String>(key: Key('opt-${q.id}-$o'), value: '$o', title: Text(q.options[o])),
        ]),
      ),
      QuestionKind.trueFalse => RadioGroup<String>(
        groupValue: mine,
        onChanged: (v) => ctl.answer(q.id, v ?? ''),
        child: Column(children: [
          RadioListTile<String>(key: Key('opt-${q.id}-true'), value: 'true', title: Text(l.qzTrue)),
          RadioListTile<String>(key: Key('opt-${q.id}-false'), value: 'false', title: Text(l.qzFalse)),
        ]),
      ),
      QuestionKind.short => TextField(
        key: Key('short-${q.id}'),
        controller: _text.putIfAbsent(q.id, () => TextEditingController(text: mine ?? '')),
        maxLines: 4,
        maxLength: 4000,
        decoration: InputDecoration(labelText: l.qzYourAnswer),
        onChanged: (_) {
          _debounce[q.id]?.cancel();
          _debounce[q.id] = Timer(const Duration(milliseconds: 700), () {
            _debounce.remove(q.id);
            ctl.answer(q.id, _text[q.id]?.text ?? '');
          });
        },
      ),
    };
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('${i + 1}. ${q.prompt}', style: Theme.of(context).textTheme.titleSmall),
          Text('${l.qzPoints}: ${formatPoints(q.points)}'),
          input,
        ]),
      ),
    );
  }
}
