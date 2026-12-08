import 'package:flutter/foundation.dart';

DateTime _t(Object? v) => DateTime.parse(v as String).toLocal();
double _d(Object? v) => (v as num).toDouble();
double? _dn(Object? v) => v == null ? null : (v as num).toDouble();

enum AssignmentKind { text, file, both }

enum AssignmentStatus { draft, published, closed }

@immutable
class RubricItem {
  const RubricItem({required this.id, required this.label, required this.maxPoints});
  final String id;
  final String label;
  final double maxPoints;

  factory RubricItem.fromRow(Map<String, dynamic> r) => RubricItem(
    id: r['id'] as String,
    label: r['label'] as String,
    maxPoints: _d(r['max_points']),
  );
}

@immutable
class Assignment {
  const Assignment({
    required this.id,
    required this.classId,
    required this.title,
    required this.instructions,
    required this.dueAt,
    required this.maxPoints,
    required this.allowLate,
    required this.latePenaltyPercent,
    required this.allowResubmit,
    required this.kind,
    required this.status,
  });
  final String id;
  final String classId;
  final String title;
  final String instructions;
  final DateTime dueAt;
  final double maxPoints;
  final bool allowLate;
  final int latePenaltyPercent;
  final bool allowResubmit;
  final AssignmentKind kind;
  final AssignmentStatus status;

  /// What the phone shows. The server decides on time or late; this only drives the countdown
  /// and whether the Submit button is enabled.
  bool get isOpen => status == AssignmentStatus.published;
  bool isPastDue(DateTime now) => now.isAfter(dueAt);

  factory Assignment.fromRow(Map<String, dynamic> r) => Assignment(
    id: r['id'] as String,
    classId: r['class_id'] as String,
    title: r['title'] as String,
    instructions: (r['instructions'] as String?) ?? '',
    dueAt: _t(r['due_at']),
    maxPoints: _d(r['max_points']),
    allowLate: (r['allow_late'] as bool?) ?? false,
    latePenaltyPercent: (r['late_penalty_percent'] as num?)?.toInt() ?? 0,
    allowResubmit: (r['allow_resubmit'] as bool?) ?? false,
    kind: AssignmentKind.values.byName(r['kind'] as String),
    status: AssignmentStatus.values.byName(r['status'] as String),
  );
}

/// The teacher's form for a new or edited assignment.
@immutable
class AssignmentDraft {
  const AssignmentDraft({
    this.id,
    required this.title,
    required this.instructions,
    required this.dueAt,
    required this.maxPoints,
    this.kind = AssignmentKind.text,
    this.allowLate = false,
    this.latePenaltyPercent = 0,
    this.allowResubmit = false,
    this.rubric = const [],
  });
  final String? id;
  final String title;
  final String instructions;
  final DateTime dueAt;
  final double maxPoints;
  final AssignmentKind kind;
  final bool allowLate;
  final int latePenaltyPercent;
  final bool allowResubmit;
  final List<({String label, double maxPoints})> rubric;

  double get rubricTotal => rubric.fold(0.0, (a, b) => a + b.maxPoints);
}

/// The student's own submission, with the grade only once the teacher published it.
@immutable
class MySubmission {
  const MySubmission({
    required this.id,
    required this.status,
    required this.submittedAt,
    required this.version,
    this.body,
    this.returnNote,
    this.points,
    this.feedback,
    this.gradePublished = false,
  });
  final String id;
  final String status; // submitted | late | returned
  final DateTime submittedAt;
  final int version;
  final String? body;
  final String? returnNote;
  final double? points;
  final String? feedback;
  final bool gradePublished;

  factory MySubmission.fromRow(Map<String, dynamic> r) => MySubmission(
    id: r['submission_id'] as String,
    status: r['sub_status'] as String,
    submittedAt: _t(r['submitted_at']),
    version: (r['version'] as num).toInt(),
    body: r['body'] as String?,
    returnNote: r['return_note'] as String?,
    points: _dn(r['points']),
    feedback: r['feedback'] as String?,
    gradePublished: (r['grade_published'] as bool?) ?? false,
  );
}

/// What the server answers to a submit: the receipt.
@immutable
class SubmitReceipt {
  const SubmitReceipt({required this.status, required this.submittedAt, required this.version});
  final String status;
  final DateTime submittedAt;
  final int version;

  bool get isLate => status == 'late';

  factory SubmitReceipt.fromRow(Map<String, dynamic> r) => SubmitReceipt(
    status: r['r_status'] as String,
    submittedAt: _t(r['r_submitted_at']),
    version: (r['r_version'] as num).toInt(),
  );
}

/// One line in the teacher's grading list: a student, with or without a submission.
@immutable
class SubmissionRow {
  const SubmissionRow({
    required this.studentId,
    required this.studentName,
    required this.status,
    required this.isPublished,
    this.submissionId,
    this.submittedAt,
    this.version,
    this.body,
    this.points,
    this.feedback,
  });
  final String studentId;
  final String studentName;
  final String? submissionId;
  final String status; // missing | submitted | late | returned
  final DateTime? submittedAt;
  final int? version;
  final String? body;
  final double? points;
  final String? feedback;
  final bool isPublished;

  bool get hasSubmission => submissionId != null;
  bool get isGraded => points != null;

  factory SubmissionRow.fromRow(Map<String, dynamic> r) => SubmissionRow(
    studentId: r['student_id'] as String,
    studentName: r['student_name'] as String,
    submissionId: r['submission_id'] as String?,
    status: r['sub_status'] as String,
    submittedAt: r['submitted_at'] == null ? null : _t(r['submitted_at']),
    version: (r['version'] as num?)?.toInt(),
    body: r['body'] as String?,
    points: _dn(r['points']),
    feedback: r['feedback'] as String?,
    isPublished: (r['is_published'] as bool?) ?? false,
  );
}

@immutable
class SubmissionFile {
  const SubmissionFile({required this.id, required this.name, required this.scanStatus});
  final String id;
  final String name;
  final String scanStatus;
  factory SubmissionFile.fromRow(Map<String, dynamic> r) => SubmissionFile(
    id: r['file_id'] as String,
    name: r['file_name'] as String,
    scanStatus: r['scan_status'] as String,
  );
}

enum ExamKind { midterm, finalExam, quiz, viva }

ExamKind examKindFrom(String s) => s == 'final' ? ExamKind.finalExam : ExamKind.values.byName(s);
String examKindKey(ExamKind k) => k == ExamKind.finalExam ? 'final' : k.name;

@immutable
class Exam {
  const Exam({
    required this.id,
    required this.classId,
    required this.title,
    required this.kind,
    required this.scheduledAt,
    required this.durationMinutes,
    required this.maxPoints,
    required this.status,
    this.room,
  });
  final String id;
  final String classId;
  final String title;
  final ExamKind kind;
  final DateTime scheduledAt;
  final int durationMinutes;
  final String? room;
  final double maxPoints;
  final String status; // scheduled | held | scores_published

  factory Exam.fromRow(Map<String, dynamic> r) => Exam(
    id: r['id'] as String,
    classId: r['class_id'] as String,
    title: r['title'] as String,
    kind: examKindFrom(r['kind'] as String),
    scheduledAt: _t(r['scheduled_at']),
    durationMinutes: (r['duration_minutes'] as num).toInt(),
    room: r['room'] as String?,
    maxPoints: _d(r['max_points']),
    status: r['status'] as String,
  );
}

@immutable
class ExamDraft {
  const ExamDraft({
    this.id,
    required this.title,
    required this.kind,
    required this.scheduledAt,
    required this.durationMinutes,
    required this.maxPoints,
    this.room,
  });
  final String? id;
  final String title;
  final ExamKind kind;
  final DateTime scheduledAt;
  final int durationMinutes;
  final String? room;
  final double maxPoints;
}

/// A line of the student's own gradebook. [classAverage] is null unless 3 or more grades are published.
@immutable
class GradebookItem {
  const GradebookItem({
    required this.kind,
    required this.id,
    required this.title,
    required this.whenAt,
    required this.maxPoints,
    required this.status,
    this.points,
    this.classAverage,
  });
  final String kind; // assignment | exam
  final String id;
  final String title;
  final DateTime whenAt;
  final double maxPoints;
  final double? points;
  final String status;
  final double? classAverage;

  factory GradebookItem.fromRow(Map<String, dynamic> r) => GradebookItem(
    kind: r['item_kind'] as String,
    id: r['item_id'] as String,
    title: r['title'] as String,
    whenAt: _t(r['when_at']),
    maxPoints: _d(r['max_points']),
    points: _dn(r['points']),
    status: r['item_status'] as String,
    classAverage: _dn(r['class_average']),
  );
}

/// One cell of the teacher's table: a student on one assignment or exam.
@immutable
class GradebookRow {
  const GradebookRow({
    required this.studentId,
    required this.studentName,
    required this.itemKind,
    required this.itemId,
    required this.title,
    required this.maxPoints,
    required this.status,
    required this.isPublished,
    required this.whenAt,
    this.points,
  });
  final String studentId;
  final String studentName;
  final String itemKind;
  final String itemId;
  final String title;
  final double maxPoints;
  final double? points;
  final String status;
  final bool isPublished;
  final DateTime whenAt;

  factory GradebookRow.fromRow(Map<String, dynamic> r) => GradebookRow(
    studentId: r['student_id'] as String,
    studentName: r['student_name'] as String,
    itemKind: r['item_kind'] as String,
    itemId: r['item_id'] as String,
    title: r['title'] as String,
    maxPoints: _d(r['max_points']),
    points: _dn(r['points']),
    status: r['item_status'] as String,
    isPublished: (r['is_published'] as bool?) ?? false,
    whenAt: _t(r['when_at']),
  );
}

/// Something due or scheduled in the next 30 days.
@immutable
class UpcomingItem {
  const UpcomingItem({
    required this.kind,
    required this.id,
    required this.classId,
    required this.courseCode,
    required this.title,
    required this.whenAt,
    required this.done,
  });
  final String kind; // assignment | exam
  final String id;
  final String classId;
  final String courseCode;
  final String title;
  final DateTime whenAt;
  final bool done;

  factory UpcomingItem.fromRow(Map<String, dynamic> r) => UpcomingItem(
    kind: r['item_kind'] as String,
    id: r['item_id'] as String,
    classId: r['class_id'] as String,
    courseCode: r['course_code'] as String,
    title: r['title'] as String,
    whenAt: _t(r['when_at']),
    done: (r['done'] as bool?) ?? false,
  );
}
