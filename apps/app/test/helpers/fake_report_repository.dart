import 'package:bracu_platform/features/classroom/models/assignment_error.dart';
import 'package:bracu_platform/features/classroom/models/report_models.dart';
import 'package:bracu_platform/features/classroom/repositories/report_repository.dart';

AttendanceSession fakeSession(String id, {bool open = false, String? code, int present = 0, int total = 2}) => AttendanceSession(
  id: id,
  title: 'Week $id',
  openedAt: DateTime.now(),
  closesAt: DateTime.now().add(const Duration(minutes: 10)),
  isOpen: open,
  code: open ? (code ?? 'ABCDE') : null,
  present: present,
  total: total,
);

/// Answers from memory. [failWith] makes the next call throw once.
class FakeReportRepository implements ReportRepository {
  List<AttendanceSession> sessionList = [];
  List<RosterRow> rosterList = [];
  List<MyAttendanceRow> mine = [];
  Progress my = const Progress();
  List<Progress> students = [];
  List<StaffCount> counts = [];
  AssignmentError? failWith;
  final log = <String>[];

  void _maybeFail() {
    final f = failWith;
    if (f != null) {
      failWith = null;
      throw f;
    }
  }

  @override
  Future<OpenedSession> openAttendance(String classId, String title, int minutes) async {
    _maybeFail();
    log.add('open:$title:$minutes');
    sessionList = [fakeSession('1', open: true), ...sessionList];
    return const OpenedSession('1', 'ABCDE');
  }

  @override
  Future<void> closeAttendance(String sessionId) async {
    _maybeFail();
    log.add('close:$sessionId');
    sessionList = [for (final s in sessionList) s.id == sessionId ? fakeSession(s.id) : s];
  }

  @override
  Future<void> markAttendance(String sessionId, String code) async {
    _maybeFail();
    log.add('mark:$code');
  }

  @override
  Future<void> setAttendance(String sessionId, String studentId, String status) async {
    _maybeFail();
    log.add('set:$studentId:$status');
  }

  @override
  Future<List<AttendanceSession>> sessions(String classId) async {
    _maybeFail();
    return sessionList;
  }

  @override
  Future<List<RosterRow>> roster(String sessionId) async => rosterList;
  @override
  Future<List<MyAttendanceRow>> myAttendance(String classId) async {
    _maybeFail();
    return mine;
  }

  @override
  Future<Progress> mySummary(String classId) async {
    _maybeFail();
    return my;
  }

  @override
  Future<Progress> studentProgress(String classId, String studentId) async => my;
  @override
  Future<List<Progress>> classSummary(String classId) async {
    _maybeFail();
    return students;
  }

  @override
  Future<List<StaffCount>> staffCounts() async {
    _maybeFail();
    return counts;
  }

  @override
  Future<void> endOfTerm(String classId) async {
    _maybeFail();
    log.add('endOfTerm');
  }
}
