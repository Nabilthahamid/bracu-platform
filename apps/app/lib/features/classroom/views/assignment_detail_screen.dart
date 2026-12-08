import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/files/file_picker_service.dart';
import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/assignment_controllers.dart';
import '../controllers/classroom_controllers.dart';
import '../models/assignment_models.dart';
import 'asg_text.dart';
import 'class_text.dart';

/// Student: instructions, countdown, submit, receipt, and the grade once published.
/// Teacher or ta: instructions and the buttons to edit, publish, close, delete and grade.
class AssignmentDetailScreen extends ConsumerStatefulWidget {
  const AssignmentDetailScreen({super.key, required this.classId, required this.assignmentId});
  final String classId;
  final String assignmentId;

  @override
  ConsumerState<AssignmentDetailScreen> createState() => _State();
}

class _State extends ConsumerState<AssignmentDetailScreen> {
  final _body = TextEditingController();
  Timer? _tick;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(classDetailControllerProvider(widget.classId).notifier).load();
      ref.read(submissionControllerProvider(widget.assignmentId).notifier).load();
    });
    // Only drives the countdown text. On time or late is decided by the server.
    _tick = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    _body.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final f = await ref.read(filePickerServiceProvider).pickDocument(extensions: const ['pdf', 'docx', 'png', 'jpg', 'jpeg']);
    if (f != null) ref.read(submissionControllerProvider(widget.assignmentId).notifier).addFile(f);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(submissionControllerProvider(widget.assignmentId));
    final ctl = ref.read(submissionControllerProvider(widget.assignmentId).notifier);
    final role = ref.watch(classDetailControllerProvider(widget.classId)).classRoom;
    final a = s.assignment;
    final writer = role?.canWrite ?? false;

    if (a == null) {
      return Scaffold(
        appBar: AppBar(leading: BackButton(onPressed: () => context.go('/classes/${widget.classId}'))),
        body: s.error != null ? Center(child: AsgErrorLine(s.error)) : const SkeletonList(count: 3),
      );
    }
    final left = a.dueAt.difference(_now);
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.go('/classes/${widget.classId}')),
        title: Text(a.title),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('${l.asgDue(formatWhen(context, a.dueAt))} · ${l.asgPointsOf(formatPoints(a.maxPoints))}'),
          if (a.isOpen && !writer)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                left.isNegative ? l.asgPastDue : l.asgTimeLeft(formatLeft(left)),
                key: const Key('countdown'),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          if (a.status == AssignmentStatus.closed) Text(l.asgClosedMsg, key: const Key('closedMsg')),
          const SizedBox(height: 12),
          Text(l.asgInstructions, style: Theme.of(context).textTheme.titleSmall),
          Text(a.instructions),
          if (s.rubric.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(l.asgRubric, style: Theme.of(context).textTheme.titleSmall),
            for (final r in s.rubric) Text('• ${r.label} (${formatPoints(r.maxPoints)})'),
          ],
          const Divider(height: 32),
          if (writer) ..._teacherButtons(context, l, a) else ..._studentPart(context, l, s, ctl, a),
        ],
      ),
    );
  }

  List<Widget> _teacherButtons(BuildContext context, AppLocalizations l, Assignment a) {
    final list = ref.read(assignmentListControllerProvider(widget.classId).notifier);
    Future<void> act(Future<bool> Function() f) async {
      final ok = await f();
      if (ok && mounted) {
        await ref.read(submissionControllerProvider(widget.assignmentId).notifier).load();
      }
    }

    return [
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          OutlinedButton(
            key: const Key('editAssignment'),
            onPressed: () => context.push('/classes/${widget.classId}/assignments/${a.id}/edit', extra: a),
            child: Text(l.asgEdit),
          ),
          if (a.status == AssignmentStatus.draft)
            FilledButton(key: const Key('publishAssignment'), onPressed: () => act(() => list.publish(a.id)), child: Text(l.asgPublish)),
          if (a.status == AssignmentStatus.published)
            OutlinedButton(key: const Key('closeAssignment'), onPressed: () => act(() => list.close(a.id)), child: Text(l.asgClose)),
          if (a.status != AssignmentStatus.draft)
            FilledButton(
              key: const Key('gradeAssignment'),
              onPressed: () => context.push('/classes/${widget.classId}/assignments/${a.id}/grade'),
              child: Text(l.asgGradingTitle),
            ),
          TextButton(
            key: const Key('deleteAssignment'),
            onPressed: () async {
              if (await confirmDialog(context, title: l.asgDelete) && await list.delete(a.id) && mounted) {
                context.go('/classes/${widget.classId}');
              }
            },
            child: Text(l.asgDelete),
          ),
        ],
      ),
      AsgErrorLine(ref.watch(assignmentListControllerProvider(widget.classId)).error),
    ];
  }

  List<Widget> _studentPart(BuildContext context, AppLocalizations l, SubmissionState s, SubmissionController ctl, Assignment a) {
    final mine = s.mine;
    final receipt = s.receipt;
    final canSubmit = s.canSubmit(_now);
    String receiptText(bool late, DateTime at, int v) =>
        late ? l.asgReceiptLate(formatWhen(context, at), v) : l.asgReceipt(formatWhen(context, at), v);
    return [
      if (mine != null) ...[
        Text(
          receipt != null
              ? receiptText(receipt.isLate, receipt.submittedAt, receipt.version)
              : receiptText(mine.status == 'late', mine.submittedAt, mine.version),
          key: const Key('receipt'),
        ),
        if (mine.status == 'returned' && mine.returnNote != null) Text(l.asgReturned(mine.returnNote!), key: const Key('returnedNote')),
        const SizedBox(height: 8),
        if (mine.gradePublished && mine.points != null) ...[
          Text(l.asgGradeLine(formatPoints(mine.points!), formatPoints(a.maxPoints)),
              key: const Key('gradeLine'), style: Theme.of(context).textTheme.titleMedium),
          if (mine.feedback != null) Text('${l.asgFeedback}: ${mine.feedback}', key: const Key('feedbackLine')),
        ] else
          Text(l.asgGradeHidden, key: const Key('gradeHidden')),
        const SizedBox(height: 12),
      ],
      if (a.kind != AssignmentKind.file)
        TextField(
          key: const Key('answerField'),
          controller: _body,
          minLines: 4,
          maxLines: 12,
          maxLength: 10000,
          enabled: canSubmit,
          decoration: InputDecoration(labelText: l.asgYourAnswer),
        ),
      if (a.kind != AssignmentKind.text) ...[
        Text(l.asgFilesHint, style: Theme.of(context).textTheme.bodySmall),
        for (var i = 0; i < s.files.length; i++)
          ListTile(
            dense: true,
            leading: const Icon(Icons.attach_file),
            title: Text(s.files[i].name),
            trailing: IconButton(icon: const Icon(Icons.close), onPressed: () => ctl.removeFile(i)),
          ),
        OutlinedButton.icon(
          key: const Key('addSubmissionFile'),
          onPressed: canSubmit ? _pickFile : null,
          icon: const Icon(Icons.upload_file),
          label: Text(l.asgAddFile),
        ),
      ],
      AsgErrorLine(s.error),
      const SizedBox(height: 8),
      BusyButton(
        key: const Key('submitButton'),
        label: l.asgSubmit,
        busy: s.busy,
        onPressed: canSubmit
            ? () async {
                final ok = await ctl.submit(_body.text);
                if (ok && mounted) showFeedback(context, l.asgSaved);
              }
            : null,
      ),
    ];
  }
}
