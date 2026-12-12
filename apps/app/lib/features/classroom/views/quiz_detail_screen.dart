import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/classroom_controllers.dart';
import '../controllers/quiz_controllers.dart';
import '../models/quiz_models.dart';
import 'asg_text.dart';
import 'class_text.dart' show confirmDialog;
import 'quizzes_screen.dart' show quizStatusLabel;

/// Student: rules, attempts, Start or Continue. Teacher or ta: publish, close, attempts and results.
class QuizDetailScreen extends ConsumerStatefulWidget {
  const QuizDetailScreen({super.key, required this.classId, required this.quizId});
  final String classId;
  final String quizId;

  @override
  ConsumerState<QuizDetailScreen> createState() => _State();
}

class _State extends ConsumerState<QuizDetailScreen> {
  Timer? _tick;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      await ref.read(classDetailControllerProvider(widget.classId).notifier).load();
      final writer = ref.read(classDetailControllerProvider(widget.classId)).classRoom?.canWrite ?? false;
      await ref.read(quizDetailControllerProvider(widget.quizId).notifier).load(asTeacher: writer);
    });
    // Only decides whether the Start button looks enabled. The server decides for real.
    _tick = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  Future<void> _reload(bool writer) => ref.read(quizDetailControllerProvider(widget.quizId).notifier).load(asTeacher: writer);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(quizDetailControllerProvider(widget.quizId));
    final ctl = ref.read(quizDetailControllerProvider(widget.quizId).notifier);
    final writer = ref.watch(classDetailControllerProvider(widget.classId)).classRoom?.canWrite ?? false;
    final q = s.quiz;
    final back = BackButton(onPressed: () => context.go('/classes/${widget.classId}/quizzes'));
    if (q == null) {
      return Scaffold(appBar: AppBar(leading: back), body: s.error != null ? Center(child: AsgErrorLine(s.error)) : const SkeletonList(count: 3));
    }
    final list = ref.read(quizListControllerProvider(widget.classId).notifier);
    return Scaffold(
      appBar: AppBar(leading: back, title: Text(q.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Wrap(spacing: 8, runSpacing: 8, children: [
            Chip(label: Text(quizStatusLabel(l, q.status)), key: const Key('quizStatus')),
            Chip(label: Text(l.qzMinutes('${q.durationMinutes}'))),
            Chip(label: Text('${l.qzAttemptsField}: ${q.maxAttempts}')),
          ]),
          const SizedBox(height: 8),
          Text('${l.qzOpensAt(formatWhen(context, q.opensAt))} · ${l.qzClosesAt(formatWhen(context, q.closesAt))}'),
          if (q.instructions.isNotEmpty) Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text(q.instructions)),
          AsgErrorLine(s.error),
          if (writer) ..._teacher(context, l, q, s, ctl, list) else ..._student(context, l, q, s, ctl),
        ],
      ),
    );
  }

  List<Widget> _student(BuildContext context, AppLocalizations l, Quiz q, QuizDetailState s, QuizDetailController ctl) {
    final resume = s.running != null;
    return [
      BusyButton(
        key: const Key('startQuiz'),
        label: resume ? l.qzResume : (q.isOpenAt(_now) ? l.qzStart : l.qzNotOpenYet),
        busy: s.busy,
        onPressed: s.canStart(_now)
            ? () async {
                final a = await ctl.start();
                if (a != null && context.mounted) {
                  await context.push('/classes/${widget.classId}/quizzes/${q.id}/attempt/${a.attemptId}');
                  if (mounted) await _reload(false);
                }
              }
            : null,
      ),
      const SizedBox(height: 16),
      Text(l.qzAttemptsList, style: Theme.of(context).textTheme.titleMedium),
      if (s.mine.isEmpty) Padding(padding: const EdgeInsets.all(8), child: Text(l.qzNoAttempts)),
      for (final a in s.mine)
        Card(
          child: ListTile(
            key: Key('attempt-${a.id}'),
            title: Text(l.qzAttemptLine('${a.no}')),
            subtitle: Text(switch (a.status) {
              'in_progress' => l.qzInProgress,
              _ => a.published ? l.qzScore(formatPoints(a.points ?? 0), formatPoints(a.max)) : l.qzPending,
            }),
            trailing: a.published ? TextButton(onPressed: () => context.push('/classes/${widget.classId}/quizzes/${q.id}/review/${a.id}'), child: Text(l.qzReview)) : null,
          ),
        ),
    ];
  }

  List<Widget> _teacher(BuildContext context, AppLocalizations l, Quiz q, QuizDetailState s, QuizDetailController ctl, QuizListController list) {
    Future<void> act(Future<bool> Function() f) async {
      if (await f() && mounted) await _reload(true);
    }

    return [
      Wrap(spacing: 8, runSpacing: 8, children: [
        if (q.status == 'draft') FilledButton(key: const Key('publishQuiz'), onPressed: () => act(() => list.publish(q.id)), child: Text(l.qzPublish)),
        if (q.status == 'published') OutlinedButton(key: const Key('closeQuiz'), onPressed: () => act(() => list.close(q.id)), child: Text(l.qzClose)),
        TextButton(
          key: const Key('deleteQuiz'),
          onPressed: () async {
            if (await confirmDialog(context, title: l.qzDelete) && await list.delete(q.id) && context.mounted) {
              context.go('/classes/${widget.classId}/quizzes');
            }
          },
          child: Text(l.qzDelete),
        ),
      ]),
      const SizedBox(height: 16),
      Row(children: [
        Expanded(child: Text(l.qzAttemptsList, style: Theme.of(context).textTheme.titleMedium)),
        FilledButton.tonal(
          key: const Key('publishResults'),
          onPressed: () async {
            final n = await ctl.publishResults();
            if (n != null && context.mounted) showFeedback(context, l.qzPublishedN('$n'));
          },
          child: Text(l.qzPublishResults),
        ),
      ]),
      if (s.rows.isEmpty) Padding(padding: const EdgeInsets.all(8), child: Text(l.qzNoAttempts)),
      for (final r in s.rows)
        Card(
          child: ListTile(
            key: Key('row-${r.id}'),
            title: Text('${r.studentName} · ${l.qzAttemptLine('${r.no}')}'),
            subtitle: Text(r.status == 'in_progress'
                ? l.qzInProgress
                : '${l.qzScore(formatPoints(r.total ?? 0), formatPoints(r.max))}${r.status == 'submitted' ? ' · ${l.qzNeedsGrading}' : ''}'),
            trailing: r.published ? const Icon(Icons.check_circle_outline) : null,
            onTap: r.status == 'in_progress' ? null : () async {
              await context.push('/classes/${widget.classId}/quizzes/${q.id}/review/${r.id}');
              if (mounted) await _reload(true);
            },
          ),
        ),
    ];
  }
}
