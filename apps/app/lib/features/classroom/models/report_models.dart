import 'package:flutter/foundation.dart';

DateTime _t(Object? v) => DateTime.parse(v as String).toLocal();
int _i(Object? v) => (v as num?)?.toInt() ?? 0;

/// One attendance session as the teacher or ta sees it. [code] is only present while it is open.
@immutable
class AttendanceSession {
  const AttendanceSession({
    required this.id,
    required this.title,
    required this.openedAt,
    required this.closesAt,
    required this.isOpen,
    this.code,
    this.present = 0,
    this.late = 0,
    this.excused = 0,
    this.absent = 0,
    this.total = 0,
  });
  final String id;
  final String title;
  final DateTime openedAt;
  final DateTime closesAt;
  final bool isOpen;
  final String? code;
  final int present, late, excused, absent, total;

  factory AttendanceSession.fromRow(Map<String, dynamic> r) => AttendanceSession(
    id: r['id'] as String,
    title: r['title'] as String,
    openedAt: _t(r['opened_at']),
    closesAt: _t(r['closes_at']),
    isOpen: r['is_open'] as bool,
    code: r['code'] as String?,
    present: _i(r['present']),
    late: _i(r['late']),
    excused: _i(r['excused']),
    absent: _i(r['absent']),
    total: _i(r['total']),
  );
}

/// What the server returned when a session was opened.
@immutable
class OpenedSession {
  const OpenedSession(this.id, this.code);
  final String id;
  final String code;
}

@immutable
class RosterRow {
  const RosterRow({required this.studentId, required this.name, required this.status});
  final String studentId;
  final String name;
  final String status; // pending | present | late | absent | excused
  factory RosterRow.fromRow(Map<String, dynamic> r) =>
      RosterRow(studentId: r['student_id'] as String, name: r['student_name'] as String, status: r['status'] as String);
}

@immutable
class MyAttendanceRow {
  const MyAttendanceRow({required this.sessionId, required this.title, required this.openedAt, required this.isOpen, required this.status});
  final String sessionId;
  final String title;
  final DateTime openedAt;
  final bool isOpen;
  final String status;
  factory MyAttendanceRow.fromRow(Map<String, dynamic> r) => MyAttendanceRow(
    sessionId: r['session_id'] as String,
    title: r['title'] as String,
    openedAt: _t(r['opened_at']),
    isOpen: r['is_open'] as bool,
    status: r['status'] as String,
  );
}

/// Progress of one student in one class. Grades count only when published.
@immutable
class Progress {
  const Progress({
    this.name,
    this.studentId,
    this.assignmentsTotal = 0,
    this.submitted = 0,
    this.avgPercent,
    this.sessionsTotal = 0,
    this.attended = 0,
    this.lessonsTotal = 0,
    this.lessonsDone = 0,
  });
  final String? name;
  final String? studentId;
  final int assignmentsTotal, submitted, sessionsTotal, attended, lessonsTotal, lessonsDone;
  final double? avgPercent;

  /// Share of closed sessions attended, 0 to 100. Null when no session has closed.
  int? get attendancePercent => sessionsTotal == 0 ? null : (attended * 100 / sessionsTotal).round();

  factory Progress.fromRow(Map<String, dynamic> r) => Progress(
    name: r['student_name'] as String?,
    studentId: r['student_id'] as String?,
    assignmentsTotal: _i(r['assignments_total']),
    submitted: _i(r['submitted']),
    avgPercent: (r['avg_percent'] as num?)?.toDouble(),
    sessionsTotal: _i(r['sessions_total']),
    attended: _i(r['attended']),
    lessonsTotal: _i(r['lessons_total']),
    lessonsDone: _i(r['lessons_done']),
  );
}

/// One staff number. [value] is null when the real count is under 5 (hidden on purpose).
@immutable
class StaffCount {
  const StaffCount(this.metric, this.value);
  final String metric;
  final int? value;
  factory StaffCount.fromRow(Map<String, dynamic> r) => StaffCount(r['metric'] as String, (r['value'] as num?)?.toInt());
}
