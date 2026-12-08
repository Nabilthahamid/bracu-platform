import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/files/file_picker_service.dart';
import '../../../core/supabase/supabase_provider.dart';
import '../models/assignment_error.dart';
import '../models/assignment_models.dart';

/// Turns a server error into an [AssignmentError]. Pure, so it can be unit tested.
AssignmentError mapAssignmentError(Object error) {
  if (error is AssignmentError) return error;
  if (error is PostgrestException) {
    final m = error.message;
    if (m == 'not_allowed' || error.code == '42501') return const AsgNotAllowed();
    if (m == 'not_found' || error.code == 'P0002') return const AsgNotFound();
    if (m == 'closed') return const AsgClosed();
    if (m == 'late_not_allowed') return const AsgLateNotAllowed();
    if (m == 'already_submitted' || m == 'already_graded') return const AsgAlreadySubmitted();
    if (m == 'class_archived') return const AsgArchived();
    if (m == 'not_open') return const AsgNotOpen();
    if (m == 'attempts_used') return const AsgAttemptsUsed();
    if (m == 'in_use' || m == 'has_attempts') return const AsgInUse();
    if (m == 'not_published') return const AsgNotPublished();
    if (m == 'wrong_code') return const AsgWrongCode();
    if (m == 'already_open') return const AsgAlreadyOpen();
    if (m == 'ai_disabled') return const AsgAiDisabled();
    if (m == 'consent_required') return const AsgConsentRequired();
    if (m == 'rate_limited' || error.code == 'P0001') return const AsgRateLimited();
    if (m == 'already_requested') return const AsgAlreadyRequested();
    if (m == 'invalid_file') return const AsgFileRejected();
    if (m.startsWith('invalid_')) return AsgInvalid(m.substring(8));
    if (error.code == '22023' || error.code == '23514') return const AsgInvalid();
    return AsgUnknown(m);
  }
  if (error is AuthRetryableFetchException) return const AsgNetwork();
  final text = error.toString();
  if (text.contains('SocketException') || text.contains('ClientException')) return const AsgNetwork();
  return AsgUnknown(text);
}

abstract class AssignmentRepository {
  Future<List<Assignment>> assignments(String classId);
  Future<Assignment> assignment(String id);
  Future<List<RubricItem>> rubric(String assignmentId);
  Future<String> create(String classId, AssignmentDraft d);
  Future<void> update(AssignmentDraft d);
  Future<void> publish(String id);
  Future<void> close(String id);
  Future<void> delete(String id);

  Future<MySubmission?> mySubmission(String assignmentId);
  Future<List<String>> uploadSubmissionFiles(List<PickedFile> files);
  Future<SubmitReceipt> submit(String assignmentId, {String? body, List<String> fileIds});

  Future<List<SubmissionRow>> submissionRows(String assignmentId);
  Future<List<SubmissionFile>> submissionFiles(String submissionId);
  Future<String> submissionFileLink(String submissionId, String fileId);
  Future<void> grade(String submissionId, double points, {String? feedback, bool applyPenalty});
  Future<int> publishGrades(String assignmentId);
  Future<void> returnSubmission(String submissionId, String? note);
}

abstract class ExamRepository {
  Future<List<Exam>> exams(String classId);
  Future<String> createExam(String classId, ExamDraft d);
  Future<void> updateExam(ExamDraft d);
  Future<void> recordScores(String examId, List<({String studentId, double points, String? remarks})> rows);
  Future<int> publishScores(String examId);
  Future<Map<String, double>> scores(String examId);
}

abstract class GradebookRepository {
  Future<List<GradebookItem>> myGradebook(String classId);
  Future<List<GradebookRow>> classTable(String classId);
  Future<String> exportCsv(String classId);
  Future<List<UpcomingItem>> upcoming();
}

class SupabaseAssignmentRepository implements AssignmentRepository, ExamRepository, GradebookRepository {
  SupabaseAssignmentRepository(this._c);
  final SupabaseClient _c;
  static const _bucket = 'class-files';

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } catch (e) {
      throw mapAssignmentError(e);
    }
  }

  List<Map<String, dynamic>> _rows(Object? d) => (d as List).cast<Map<String, dynamic>>();

  static const _aCols = 'id, class_id, title, instructions, due_at, max_points, allow_late, late_penalty_percent, allow_resubmit, kind, status';

  @override
  Future<List<Assignment>> assignments(String classId) => _guard(() async {
    final rows = await _c.from('assignments').select(_aCols).eq('class_id', classId).isFilter('deleted_at', null).order('due_at');
    return rows.map(Assignment.fromRow).toList();
  });

  @override
  Future<Assignment> assignment(String id) => _guard(() async {
    final row = await _c.from('assignments').select(_aCols).eq('id', id).maybeSingle();
    if (row == null) throw const AsgNotFound();
    return Assignment.fromRow(row);
  });

  @override
  Future<List<RubricItem>> rubric(String assignmentId) => _guard(() async {
    final rows = await _c.from('assignment_rubric_items').select('id, label, max_points').eq('assignment_id', assignmentId).order('sort_order');
    return rows.map(RubricItem.fromRow).toList();
  });

  Map<String, dynamic> _fields(AssignmentDraft d) => {
    'p_title': d.title,
    'p_instructions': d.instructions,
    'p_due_at': d.dueAt.toUtc().toIso8601String(),
    'p_max_points': d.maxPoints,
    'p_kind': d.kind.name,
    'p_allow_late': d.allowLate,
    'p_late_penalty': d.latePenaltyPercent,
    'p_allow_resubmit': d.allowResubmit,
    'p_rubric': d.rubric.isEmpty ? null : [for (final r in d.rubric) {'label': r.label, 'max_points': r.maxPoints}],
  };

  @override
  Future<String> create(String classId, AssignmentDraft d) => _guard(() async {
    final id = await _c.rpc('create_assignment', params: {'p_class': classId, ..._fields(d)});
    return id as String;
  });

  @override
  Future<void> update(AssignmentDraft d) => _guard(() => _c.rpc('update_assignment', params: {'p_id': d.id, ..._fields(d)}));

  @override
  Future<void> publish(String id) => _guard(() => _c.rpc('publish_assignment', params: {'p_id': id}));
  @override
  Future<void> close(String id) => _guard(() => _c.rpc('close_assignment', params: {'p_id': id}));
  @override
  Future<void> delete(String id) => _guard(() => _c.rpc('delete_assignment', params: {'p_id': id}));

  @override
  Future<MySubmission?> mySubmission(String assignmentId) => _guard(() async {
    final rows = _rows(await _c.rpc('my_submission', params: {'p_assignment': assignmentId}));
    return rows.isEmpty ? null : MySubmission.fromRow(rows.first);
  });

  String _randomId() {
    final r = Random.secure();
    return List.generate(12, (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0')).join();
  }

  @override
  Future<List<String>> uploadSubmissionFiles(List<PickedFile> files) => _guard(() async {
    final uid = _c.auth.currentUser?.id;
    if (uid == null) throw const AsgNotAllowed();
    final ids = <String>[];
    for (final f in files) {
      final dot = f.name.lastIndexOf('.');
      final ext = dot < 0 ? 'bin' : f.name.substring(dot + 1).toLowerCase();
      final key = '$uid/sub-${_randomId()}.$ext';
      await _c.storage.from(_bucket).uploadBinary(key, f.bytes, fileOptions: FileOptions(contentType: f.mime));
      ids.add(await _c.rpc('register_submission_file', params: {'p_key': key}) as String);
    }
    return ids;
  });

  @override
  Future<SubmitReceipt> submit(String assignmentId, {String? body, List<String> fileIds = const []}) => _guard(() async {
    final rows = _rows(await _c.rpc('submit_assignment', params: {'p_assignment': assignmentId, 'p_body': body, 'p_file_ids': fileIds}));
    return SubmitReceipt.fromRow(rows.first);
  });

  @override
  Future<List<SubmissionRow>> submissionRows(String assignmentId) => _guard(() async {
    final data = await _c.rpc('assignment_submissions', params: {'p_assignment': assignmentId});
    return _rows(data).map(SubmissionRow.fromRow).toList();
  });

  @override
  Future<List<SubmissionFile>> submissionFiles(String submissionId) => _guard(() async {
    final data = await _c.rpc('submission_files_of', params: {'p_submission': submissionId});
    return _rows(data).map(SubmissionFile.fromRow).toList();
  });

  /// A signed link that works for one minute. Never stored.
  @override
  Future<String> submissionFileLink(String submissionId, String fileId) => _guard(() async {
    final key = await _c.rpc('submission_file_key', params: {'p_submission': submissionId, 'p_file': fileId});
    return _c.storage.from(_bucket).createSignedUrl(key as String, 60);
  });

  @override
  Future<void> grade(String submissionId, double points, {String? feedback, bool applyPenalty = false}) => _guard(
    () => _c.rpc('grade_submission', params: {
      'p_submission': submissionId,
      'p_points': points,
      'p_feedback': feedback,
      'p_rubric_scores': null,
      'p_apply_penalty': applyPenalty,
    }),
  );

  @override
  Future<int> publishGrades(String assignmentId) => _guard(() async =>
      (await _c.rpc('publish_grades', params: {'p_assignment': assignmentId}) as num).toInt());

  @override
  Future<void> returnSubmission(String submissionId, String? note) =>
      _guard(() => _c.rpc('return_submission', params: {'p_submission': submissionId, 'p_note': note}));

  // ---------------------------------------------------------------- exams
  @override
  Future<List<Exam>> exams(String classId) => _guard(() async {
    final rows = await _c.from('exams')
        .select('id, class_id, title, kind, scheduled_at, duration_minutes, room, max_points, status')
        .eq('class_id', classId).order('scheduled_at');
    return rows.map(Exam.fromRow).toList();
  });

  Map<String, dynamic> _examFields(ExamDraft d) => {
    'p_title': d.title,
    'p_kind': examKindKey(d.kind),
    'p_scheduled_at': d.scheduledAt.toUtc().toIso8601String(),
    'p_duration_minutes': d.durationMinutes,
    'p_room': d.room,
    'p_max_points': d.maxPoints,
  };

  @override
  Future<String> createExam(String classId, ExamDraft d) => _guard(() async {
    final id = await _c.rpc('create_exam', params: {'p_class': classId, ..._examFields(d)});
    return id as String;
  });

  @override
  Future<void> updateExam(ExamDraft d) => _guard(() => _c.rpc('update_exam', params: {'p_id': d.id, ..._examFields(d)}));

  @override
  Future<void> recordScores(String examId, List<({String studentId, double points, String? remarks})> rows) => _guard(
    () => _c.rpc('record_exam_scores', params: {
      'p_exam': examId,
      'p_rows': [for (final r in rows) {'student_id': r.studentId, 'points': r.points, 'remarks': r.remarks}],
    }),
  );

  @override
  Future<int> publishScores(String examId) => _guard(() async =>
      (await _c.rpc('publish_exam_scores', params: {'p_exam': examId}) as num).toInt());

  @override
  Future<Map<String, double>> scores(String examId) => _guard(() async {
    final rows = await _c.from('exam_scores').select('student_id, points').eq('exam_id', examId);
    return {for (final r in rows) r['student_id'] as String: (r['points'] as num).toDouble()};
  });

  // ---------------------------------------------------------------- gradebook
  @override
  Future<List<GradebookItem>> myGradebook(String classId) => _guard(() async {
    final data = await _c.rpc('my_gradebook', params: {'p_class': classId});
    return _rows(data).map(GradebookItem.fromRow).toList();
  });

  @override
  Future<List<GradebookRow>> classTable(String classId) => _guard(() async {
    final data = await _c.rpc('class_gradebook', params: {'p_class': classId});
    return _rows(data).map(GradebookRow.fromRow).toList();
  });

  @override
  Future<String> exportCsv(String classId) => _guard(() async =>
      await _c.rpc('export_gradebook_csv', params: {'p_class': classId}) as String);

  @override
  Future<List<UpcomingItem>> upcoming() => _guard(() async {
    final data = await _c.rpc('my_upcoming');
    return _rows(data).map(UpcomingItem.fromRow).toList();
  });
}

final _impl = Provider<SupabaseAssignmentRepository>(
  (ref) => SupabaseAssignmentRepository(ref.watch(supabaseClientProvider)),
);
final assignmentRepositoryProvider = Provider<AssignmentRepository>((ref) => ref.watch(_impl));
final examRepositoryProvider = Provider<ExamRepository>((ref) => ref.watch(_impl));
final gradebookRepositoryProvider = Provider<GradebookRepository>((ref) => ref.watch(_impl));
