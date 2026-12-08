import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../models/report_models.dart';
import 'assignment_repository.dart';

/// Attendance, progress summaries, staff counts and end of term. Rules live in SQL functions.
abstract class ReportRepository {
  Future<OpenedSession> openAttendance(String classId, String title, int minutes);
  Future<void> closeAttendance(String sessionId);
  Future<void> markAttendance(String sessionId, String code);
  Future<void> setAttendance(String sessionId, String studentId, String status);
  Future<List<AttendanceSession>> sessions(String classId);
  Future<List<RosterRow>> roster(String sessionId);
  Future<List<MyAttendanceRow>> myAttendance(String classId);
  Future<Progress> mySummary(String classId);
  Future<Progress> studentProgress(String classId, String studentId);
  Future<List<Progress>> classSummary(String classId);
  Future<List<StaffCount>> staffCounts();
  Future<void> endOfTerm(String classId);
}

class SupabaseReportRepository implements ReportRepository {
  SupabaseReportRepository(this._c);
  final SupabaseClient _c;

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } catch (e) {
      throw mapAssignmentError(e);
    }
  }

  List<Map<String, dynamic>> _rows(Object? d) => (d as List).cast<Map<String, dynamic>>();

  @override
  Future<OpenedSession> openAttendance(String classId, String title, int minutes) => _guard(() async {
    final r = _rows(await _c.rpc('open_attendance', params: {'p_class': classId, 'p_title': title, 'p_minutes': minutes}));
    return OpenedSession(r.first['id'] as String, r.first['code'] as String);
  });

  @override
  Future<void> closeAttendance(String sessionId) => _guard(() => _c.rpc('close_attendance', params: {'p_session': sessionId}));

  @override
  Future<void> markAttendance(String sessionId, String code) =>
      _guard(() => _c.rpc('mark_attendance', params: {'p_session': sessionId, 'p_code': code}));

  @override
  Future<void> setAttendance(String sessionId, String studentId, String status) =>
      _guard(() => _c.rpc('set_attendance', params: {'p_session': sessionId, 'p_student': studentId, 'p_status': status}));

  @override
  Future<List<AttendanceSession>> sessions(String classId) => _guard(
    () async => _rows(await _c.rpc('attendance_sessions_of', params: {'p_class': classId})).map(AttendanceSession.fromRow).toList(),
  );

  @override
  Future<List<RosterRow>> roster(String sessionId) => _guard(
    () async => _rows(await _c.rpc('attendance_roster', params: {'p_session': sessionId})).map(RosterRow.fromRow).toList(),
  );

  @override
  Future<List<MyAttendanceRow>> myAttendance(String classId) => _guard(
    () async => _rows(await _c.rpc('my_attendance', params: {'p_class': classId})).map(MyAttendanceRow.fromRow).toList(),
  );

  @override
  Future<Progress> mySummary(String classId) =>
      _guard(() async => Progress.fromRow(_rows(await _c.rpc('my_summary', params: {'p_class': classId})).first));

  @override
  Future<Progress> studentProgress(String classId, String studentId) => _guard(
    () async => Progress.fromRow(_rows(await _c.rpc('student_progress', params: {'p_class': classId, 'p_student': studentId})).first),
  );

  @override
  Future<List<Progress>> classSummary(String classId) =>
      _guard(() async => _rows(await _c.rpc('class_summary', params: {'p_class': classId})).map(Progress.fromRow).toList());

  @override
  Future<List<StaffCount>> staffCounts() =>
      _guard(() async => _rows(await _c.rpc('staff_counts')).map(StaffCount.fromRow).toList());

  @override
  Future<void> endOfTerm(String classId) => _guard(() => _c.rpc('end_of_term', params: {'p_class': classId}));
}

final reportRepositoryProvider = Provider<ReportRepository>((ref) => SupabaseReportRepository(ref.watch(supabaseClientProvider)));
