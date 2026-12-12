import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/assignment_error.dart';
import '../models/report_models.dart';
import '../repositories/report_repository.dart';

ReportRepository _repo(Ref ref) => ref.read(reportRepositoryProvider);

// ---------------------------------------------------------------- attendance, teacher side
class AttendanceState {
  const AttendanceState({this.loading = false, this.sessions = const [], this.error, this.busy = false, this.roster = const [], this.rosterFor});
  final bool loading;
  final List<AttendanceSession> sessions;
  final AssignmentError? error;
  final bool busy;
  final List<RosterRow> roster;
  final String? rosterFor;
  AttendanceSession? get open => sessions.where((s) => s.isOpen).firstOrNull;
}

class AttendanceController extends Notifier<AttendanceState> {
  AttendanceController(this.classId);
  final String classId;

  @override
  AttendanceState build() => const AttendanceState();

  /// Minutes 1 to 120, title 1 to 120 characters. The server checks again.
  static AsgInvalid? check(String title, int minutes) {
    final t = title.trim();
    if (t.isEmpty || t.length > 120) return const AsgInvalid('title');
    if (minutes < 1 || minutes > 120) return const AsgInvalid('minutes');
    return null;
  }

  Future<void> load() async {
    state = AttendanceState(loading: true, sessions: state.sessions, roster: state.roster, rosterFor: state.rosterFor);
    try {
      final s = await _repo(ref).sessions(classId);
      if (!ref.mounted) return;
      state = AttendanceState(sessions: s, roster: state.roster, rosterFor: state.rosterFor);
    } on AssignmentError catch (e) {
      if (ref.mounted) state = AttendanceState(sessions: state.sessions, error: e);
    }
  }

  Future<bool> open(String title, int minutes) async {
    if (state.busy) return false;
    final p = check(title, minutes);
    if (p != null) {
      state = AttendanceState(sessions: state.sessions, error: p);
      return false;
    }
    state = AttendanceState(sessions: state.sessions, busy: true);
    try {
      await _repo(ref).openAttendance(classId, title.trim(), minutes);
      if (!ref.mounted) return false;
      await load();
      return true;
    } on AssignmentError catch (e) {
      if (ref.mounted) state = AttendanceState(sessions: state.sessions, error: e);
      return false;
    }
  }

  Future<bool> close(String sessionId) async {
    try {
      await _repo(ref).closeAttendance(sessionId);
      if (!ref.mounted) return false;
      await load();
      return true;
    } on AssignmentError catch (e) {
      if (ref.mounted) state = AttendanceState(sessions: state.sessions, error: e);
      return false;
    }
  }

  Future<void> loadRoster(String sessionId) async {
    try {
      final r = await _repo(ref).roster(sessionId);
      if (ref.mounted) state = AttendanceState(sessions: state.sessions, roster: r, rosterFor: sessionId);
    } on AssignmentError catch (e) {
      if (ref.mounted) state = AttendanceState(sessions: state.sessions, error: e);
    }
  }

  Future<bool> setStatus(String sessionId, String studentId, String status) async {
    try {
      await _repo(ref).setAttendance(sessionId, studentId, status);
      if (!ref.mounted) return false;
      await loadRoster(sessionId);
      await load();
      return true;
    } on AssignmentError catch (e) {
      if (ref.mounted) state = AttendanceState(sessions: state.sessions, roster: state.roster, rosterFor: state.rosterFor, error: e);
      return false;
    }
  }
}

final attendanceControllerProvider =
    NotifierProvider.family<AttendanceController, AttendanceState, String>(AttendanceController.new);

// ---------------------------------------------------------------- attendance, student side
class MyAttendanceState {
  const MyAttendanceState({this.loading = false, this.rows = const [], this.error, this.busy = false, this.marked = false});
  final bool loading;
  final List<MyAttendanceRow> rows;
  final AssignmentError? error;
  final bool busy;
  final bool marked;
  MyAttendanceRow? get open => rows.where((r) => r.isOpen).firstOrNull;
}

class MyAttendanceController extends Notifier<MyAttendanceState> {
  MyAttendanceController(this.classId);
  final String classId;

  @override
  MyAttendanceState build() => const MyAttendanceState();

  Future<void> load() async {
    try {
      final r = await _repo(ref).myAttendance(classId);
      if (ref.mounted) state = MyAttendanceState(rows: r);
    } on AssignmentError catch (e) {
      if (ref.mounted) state = MyAttendanceState(rows: state.rows, error: e);
    }
  }

  Future<bool> mark(String sessionId, String code) async {
    if (state.busy) return false;
    if (code.trim().isEmpty) {
      state = MyAttendanceState(rows: state.rows, error: const AsgInvalid('code'));
      return false;
    }
    state = MyAttendanceState(rows: state.rows, busy: true);
    try {
      await _repo(ref).markAttendance(sessionId, code.trim());
      if (!ref.mounted) return false;
      await load();
      if (ref.mounted) state = MyAttendanceState(rows: state.rows, marked: true);
      return true;
    } on AssignmentError catch (e) {
      if (ref.mounted) state = MyAttendanceState(rows: state.rows, error: e);
      return false;
    }
  }
}

final myAttendanceControllerProvider =
    NotifierProvider.family<MyAttendanceController, MyAttendanceState, String>(MyAttendanceController.new);

// ---------------------------------------------------------------- progress
class ProgressState {
  const ProgressState({this.loading = false, this.mine, this.students = const [], this.error});
  final bool loading;
  final Progress? mine;
  final List<Progress> students;
  final AssignmentError? error;
}

class ProgressController extends Notifier<ProgressState> {
  ProgressController(this.classId);
  final String classId;

  @override
  ProgressState build() => const ProgressState();

  /// A teacher or ta reads the whole class; a student reads their own summary.
  Future<void> load({required bool writer}) async {
    state = const ProgressState(loading: true);
    try {
      if (writer) {
        final s = await _repo(ref).classSummary(classId);
        if (ref.mounted) state = ProgressState(students: s);
      } else {
        final m = await _repo(ref).mySummary(classId);
        if (ref.mounted) state = ProgressState(mine: m);
      }
    } on AssignmentError catch (e) {
      if (ref.mounted) state = ProgressState(error: e);
    }
  }
}

final progressControllerProvider = NotifierProvider.family<ProgressController, ProgressState, String>(ProgressController.new);

// ---------------------------------------------------------------- staff counts
class StaffCountsState {
  const StaffCountsState({this.loading = false, this.counts = const [], this.error});
  final bool loading;
  final List<StaffCount> counts;
  final AssignmentError? error;
}

class StaffCountsController extends Notifier<StaffCountsState> {
  @override
  StaffCountsState build() => const StaffCountsState();

  Future<void> load() async {
    state = const StaffCountsState(loading: true);
    try {
      final c = await _repo(ref).staffCounts();
      if (ref.mounted) state = StaffCountsState(counts: c);
    } on AssignmentError catch (e) {
      if (ref.mounted) state = StaffCountsState(error: e);
    }
  }
}

final staffCountsControllerProvider = NotifierProvider<StaffCountsController, StaffCountsState>(StaffCountsController.new);

// ---------------------------------------------------------------- end of term
class EndOfTermState {
  const EndOfTermState({this.busy = false, this.error, this.done = false});
  final bool busy;
  final AssignmentError? error;
  final bool done;
}

class EndOfTermController extends Notifier<EndOfTermState> {
  EndOfTermController(this.classId);
  final String classId;

  @override
  EndOfTermState build() => const EndOfTermState();

  /// Archives the class and stops its queued reminders. Nothing is deleted.
  Future<bool> run() async {
    if (state.busy) return false;
    state = const EndOfTermState(busy: true);
    try {
      await _repo(ref).endOfTerm(classId);
      if (ref.mounted) state = const EndOfTermState(done: true);
      return true;
    } on AssignmentError catch (e) {
      if (ref.mounted) state = EndOfTermState(error: e);
      return false;
    }
  }
}

final endOfTermControllerProvider = NotifierProvider.family<EndOfTermController, EndOfTermState, String>(EndOfTermController.new);
