import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/classroom_controllers.dart';
import '../controllers/quiz_controllers.dart';
import '../models/quiz_models.dart';
import 'asg_text.dart';

/// One attempt, question by question. A student sees it only after the result is published; a teacher or
/// ta sees everything and can grade the short answers here.
class ReviewScreen extends ConsumerStatefulWidget {
  const ReviewScreen({super.key, required this.classId, required this.quizId, required this.attemptId});
  final String classId;
  final String quizId;
  final String attemptId;

  @override
  ConsumerState<ReviewScreen> createState() => _State();
}

class _State extends ConsumerState<ReviewScreen> {
  final _points = <String, TextEditingController>{};
  final _feedback = <String, TextEditingController>{};

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(classDetailControllerProvider(widget.classId).notifier).load();
      ref.read(reviewControllerProvider(widget.attemptId).notifier).load();
    });
  }

  @override
  void dispose() {
    for (final c in [..._points.values, ..._feedback.values]) {
      c.dispose();
    }
    super.dispose();
  }

  String _answerText(AppLocalizations l, ReviewRow r, String? v) {
    if (v == null || v.isEmpty) return '-';
    return switch (r.kind) {
      QuestionKind.mcq => (int.tryParse(v) != null && int.parse(v) < r.options.length) ? r.options[int.parse(v)] : v,
      QuestionKind.trueFalse => v == 'true' ? l.qzTrue : l.qzFalse,
      QuestionKind.short => v,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(reviewControllerProvider(widget.attemptId));
    final ctl = ref.read(reviewControllerProvider(widget.attemptId).notifier);
    final writer = ref.watch(classDetailControllerProvider(widget.classId)).classRoom?.canWrite ?? false;
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.go('/classes/${widget.classId}/quizzes/${widget.quizId}')),
        title: Text(l.qzReview),
      ),
      body: s.loading && s.rows.isEmpty
          ? const SkeletonList(count: 3)
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                AsgErrorLine(s.error),
                if (s.rows.isNotEmpty)
                  Text(l.qzScore(formatPoints(s.total), formatPoints(s.max)), key: const Key('reviewTotal'), style: Theme.of(context).textTheme.titleLarge),
                for (var i = 0; i < s.rows.length; i++)
                  Card(
                    key: Key('review-${s.rows[i].questionId}'),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('${i + 1}. ${s.rows[i].prompt}', style: Theme.of(context).textTheme.titleSmall),
                        const SizedBox(height: 4),
                        Text('${l.qzYourAnswer}: ${_answerText(l, s.rows[i], s.rows[i].myAnswer)}'),
                        if (s.rows[i].correct != null && s.rows[i].correct!.isNotEmpty)
                          Text('${l.qzCorrectAnswer}: ${_answerText(l, s.rows[i], s.rows[i].correct)}', key: Key('correct-${s.rows[i].questionId}')),
                        if (s.rows[i].explanation != null) Text(s.rows[i].explanation!),
                        Text(s.rows[i].needsGrading
                            ? l.qzNeedsGrading
                            : l.qzScore(formatPoints(s.rows[i].points ?? 0), formatPoints(s.rows[i].maxPoints))),
                        if (s.rows[i].feedback != null) Text('${l.qzFeedback}: ${s.rows[i].feedback}'),
                        if (writer && s.rows[i].kind == QuestionKind.short) ...[
                          const SizedBox(height: 8),
                          Row(children: [
                            SizedBox(
                              width: 96,
                              child: TextField(
                                key: Key('gradePoints-${s.rows[i].questionId}'),
                                controller: _points.putIfAbsent(s.rows[i].questionId, () => TextEditingController(text: s.rows[i].points == null ? '' : formatPoints(s.rows[i].points!))),
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(labelText: l.qzPoints),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: _feedback.putIfAbsent(s.rows[i].questionId, () => TextEditingController(text: s.rows[i].feedback ?? '')),
                                decoration: InputDecoration(labelText: l.qzFeedback),
                              ),
                            ),
                          ]),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              key: Key('gradeSave-${s.rows[i].questionId}'),
                              onPressed: () => ctl.grade(s.rows[i], _points[s.rows[i].questionId]!.text, _feedback[s.rows[i].questionId]!.text),
                              child: Text(l.qzSavePoints),
                            ),
                          ),
                        ],
                      ]),
                    ),
                  ),
              ],
            ),
    );
  }
}
