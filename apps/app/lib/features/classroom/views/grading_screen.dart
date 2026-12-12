import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/ai_controllers.dart';
import '../controllers/assignment_controllers.dart';
import 'ai_draft_card.dart';
import 'asg_text.dart';

/// Teacher: the submission on one side, points and feedback on the other, next and previous student.
/// Nothing here is visible to the student until "Publish all grades".
class GradingScreen extends ConsumerStatefulWidget {
  const GradingScreen({super.key, required this.classId, required this.assignmentId});
  final String classId;
  final String assignmentId;

  @override
  ConsumerState<GradingScreen> createState() => _State();
}

class _State extends ConsumerState<GradingScreen> {
  final _points = TextEditingController();
  final _feedback = TextEditingController();
  final _note = TextEditingController();
  bool _penalty = false;
  String? _shownFor;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(gradingControllerProvider(widget.assignmentId).notifier).load();
      ref.read(aiSettingsControllerProvider(widget.classId).notifier).load();
    });
  }

  @override
  void dispose() {
    _points.dispose();
    _feedback.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final provider = gradingControllerProvider(widget.assignmentId);
    final s = ref.watch(provider);
    final ctl = ref.read(provider.notifier);
    final row = s.current;
    // Fill the boxes once per student.
    if (row != null && _shownFor != row.studentId) {
      _shownFor = row.studentId;
      _points.text = row.points == null ? '' : formatPoints(row.points!);
      _feedback.text = row.feedback ?? '';
      _penalty = false;
    }
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.go('/classes/${widget.classId}/assignments/${widget.assignmentId}')),
        title: Text(s.assignment?.title ?? l.asgGradingTitle),
        actions: [
          TextButton(
            key: const Key('publishGrades'),
            onPressed: s.busy
                ? null
                : () async {
                    final n = await ctl.publishAll();
                    if (n != null && context.mounted) showFeedback(context, l.asgPublishedCount(n));
                  },
            child: Text(l.asgPublishGrades),
          ),
        ],
      ),
      body: s.loading && s.rows.isEmpty
          ? const SkeletonList(count: 3)
          : row == null
              ? Center(child: AsgErrorLine(s.error))
              : LayoutBuilder(
                  builder: (context, c) {
                    final submission = _SubmissionPane(s: s, ctl: ctl);
                    final form = _form(context, l, s, ctl);
                    return c.maxWidth >= 800
                        ? Row(children: [Expanded(child: SingleChildScrollView(child: submission)), const VerticalDivider(width: 1), Expanded(child: SingleChildScrollView(child: form))])
                        : ListView(children: [submission, const Divider(), form]);
                  },
                ),
    );
  }

  Widget _form(BuildContext context, AppLocalizations l, GradingState s, GradingController ctl) {
    final row = s.current!;
    final a = s.assignment;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (row.hasSubmission) ...[
            if (row.submissionId != null && (row.body ?? '').trim().isNotEmpty)
              AiDraftCard(
                key: ValueKey('ai-${row.submissionId}'),
                submissionId: row.submissionId!,
                maxPoints: a?.maxPoints ?? 0,
                enabled: ref.watch(aiSettingsControllerProvider(widget.classId)).settings.grading,
                onAccepted: ctl.load,
              ),
            const SizedBox(height: 12),
            TextField(
              key: const Key('gradePoints'),
              controller: _points,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: '${l.asgPointsField} (0 - ${formatPoints(a?.maxPoints ?? 0)})'),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const Key('gradeFeedback'),
              controller: _feedback,
              maxLength: 3000,
              minLines: 3,
              maxLines: 8,
              decoration: InputDecoration(labelText: l.asgFeedback),
            ),
            const SizedBox(height: 12),
            if (row.status == 'late' && (a?.latePenaltyPercent ?? 0) > 0)
              SwitchListTile(
                value: _penalty,
                onChanged: (v) => setState(() => _penalty = v),
                title: Text('${l.asgApplyPenalty} (${a!.latePenaltyPercent}%)'),
              ),
            AsgErrorLine(s.error),
            Row(
              children: [
                Expanded(
                  child: BusyButton(
                    key: const Key('saveGrade'),
                    label: l.asgSaveGrade,
                    busy: s.busy,
                    onPressed: () async {
                      final ok = await ctl.saveGrade(_points.text, _feedback.text, applyPenalty: _penalty);
                      if (ok && context.mounted) showFeedback(context, l.asgSaved);
                    },
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  key: const Key('returnSubmission'),
                  onPressed: s.busy
                      ? null
                      : () async {
                          final ok = await ctl.returnCurrent(_note.text);
                          if (ok && context.mounted) showFeedback(context, l.asgSaved);
                        },
                  child: Text(l.asgReturn),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(controller: _note, maxLength: 500, decoration: InputDecoration(labelText: '${l.asgReturn}: ${l.asgFeedback}')),
          ],
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(key: const Key('prevStudent'), onPressed: s.index > 0 ? ctl.previous : null, child: Text(l.asgPrev)),
              Text('${s.index + 1} / ${s.rows.length}'),
              TextButton(
                key: const Key('nextStudent'),
                onPressed: s.index < s.rows.length - 1 ? ctl.next : null,
                child: Text(l.asgNext),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SubmissionPane extends StatelessWidget {
  const _SubmissionPane({required this.s, required this.ctl});
  final GradingState s;
  final GradingController ctl;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final row = s.current!;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(row.studentName, key: const Key('studentName'), style: Theme.of(context).textTheme.titleMedium),
          Text(statusLabel(l, row.status) + (row.isGraded ? ' · ${l.asgGraded}' : '')),
          if (row.submittedAt != null) Text(formatWhen(context, row.submittedAt!)),
          const SizedBox(height: 12),
          if (!row.hasSubmission) Text(l.asgNoSubmission),
          if (row.body != null) SelectableText(row.body!, key: const Key('submissionBody')),
          for (final f in s.files)
            ListTile(dense: true, leading: const Icon(Icons.attach_file), title: Text(f.name), onTap: () => ctl.openFile(f)),
          if (row.hasSubmission && s.files.isEmpty && row.body == null) Text(l.asgScanPending),
        ],
      ),
    );
  }
}
