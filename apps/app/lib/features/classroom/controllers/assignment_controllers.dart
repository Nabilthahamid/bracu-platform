import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/files/file_picker_service.dart';
import '../../../core/links/link_opener.dart';
import '../../../core/share/share_service.dart';
import '../models/assignment_error.dart';
import '../models/assignment_models.dart';
import '../repositories/assignment_repository.dart';

const _unset = Object();

// ---------------------------------------------------------------- list of assignments (one class)
class AssignmentListState {
  const AssignmentListState({this.loading = false, this.items = const [], this.error, this.busy = false});
  final bool loading;
  final List<Assignment> items;
  final AssignmentError? error;
  final bool busy;

  AssignmentListState copyWith({bool? loading, List<Assignment>? items, Object? error = _unset, bool? busy}) =>
      AssignmentListState(
        loading: loading ?? this.loading,
        items: items ?? this.items,
        error: identical(error, _unset) ? this.error : error as AssignmentError?,
        busy: busy ?? this.busy,
      );
}

class AssignmentListController extends Notifier<AssignmentListState> {
  AssignmentListController(this.classId);
  final String classId;

  @override
  AssignmentListState build() => const AssignmentListState();

  AssignmentRepository get _repo => ref.read(assignmentRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final items = await _repo.assignments(classId);
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, items: items);
    } on AssignmentError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<bool> _act(Future<void> Function() body) async {
    if (state.busy) return false;
    state = state.copyWith(busy: true, error: null);
    try {
      await body();
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false);
      await load();
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, error: e);
      return false;
    }
  }

  Future<bool> publish(String id) => _act(() => _repo.publish(id));
  Future<bool> close(String id) => _act(() => _repo.close(id));
  Future<bool> delete(String id) => _act(() => _repo.delete(id));
}

final assignmentListControllerProvider =
    NotifierProvider.family<AssignmentListController, AssignmentListState, String>(AssignmentListController.new);

// ---------------------------------------------------------------- editor (teacher)
class EditorState {
  const EditorState({this.busy = false, this.error, this.savedId});
  final bool busy;
  final AssignmentError? error;
  final String? savedId;
}

class AssignmentEditorController extends Notifier<EditorState> {
  @override
  EditorState build() => const EditorState();

  AssignmentRepository get _repo => ref.read(assignmentRepositoryProvider);

  /// Checks what it can before asking the server (which checks everything again).
  static AsgInvalid? check(AssignmentDraft d, {required bool isNew, DateTime? now}) {
    if (d.title.trim().isEmpty || d.title.trim().length > 200) return const AsgInvalid('title');
    if (d.instructions.length > 6000) return const AsgInvalid('instructions');
    if (d.maxPoints <= 0 || d.maxPoints > 9999) return const AsgInvalid('max_points');
    if (d.latePenaltyPercent < 0 || d.latePenaltyPercent > 100) return const AsgInvalid('penalty');
    if (isNew && !d.dueAt.isAfter(now ?? DateTime.now())) return const AsgInvalid('due');
    if (d.rubric.isNotEmpty) {
      if (d.rubric.any((r) => r.label.trim().isEmpty || r.maxPoints <= 0)) return const AsgInvalid('rubric');
      if ((d.rubricTotal - d.maxPoints).abs() > 0.001) return const AsgInvalid('rubric');
    }
    return null;
  }

  Future<bool> save(String classId, AssignmentDraft d) async {
    if (state.busy) return false;
    final problem = check(d, isNew: d.id == null);
    if (problem != null) {
      state = EditorState(error: problem);
      return false;
    }
    state = const EditorState(busy: true);
    try {
      String id;
      if (d.id == null) {
        id = await _repo.create(classId, d);
      } else {
        await _repo.update(d);
        id = d.id!;
      }
      if (!ref.mounted) return false;
      state = EditorState(savedId: id);
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = EditorState(error: e);
      return false;
    }
  }
}

final assignmentEditorControllerProvider =
    NotifierProvider<AssignmentEditorController, EditorState>(AssignmentEditorController.new);

// ---------------------------------------------------------------- student: one assignment
class SubmissionState {
  const SubmissionState({
    this.loading = false,
    this.assignment,
    this.rubric = const [],
    this.mine,
    this.error,
    this.busy = false,
    this.receipt,
    this.files = const [],
  });
  final bool loading;
  final Assignment? assignment;
  final List<RubricItem> rubric;
  final MySubmission? mine;
  final AssignmentError? error;
  final bool busy;
  final SubmitReceipt? receipt;
  final List<PickedFile> files;

  SubmissionState copyWith({
    bool? loading,
    Assignment? assignment,
    List<RubricItem>? rubric,
    Object? mine = _unset,
    Object? error = _unset,
    bool? busy,
    SubmitReceipt? receipt,
    List<PickedFile>? files,
  }) => SubmissionState(
    loading: loading ?? this.loading,
    assignment: assignment ?? this.assignment,
    rubric: rubric ?? this.rubric,
    mine: identical(mine, _unset) ? this.mine : mine as MySubmission?,
    error: identical(error, _unset) ? this.error : error as AssignmentError?,
    busy: busy ?? this.busy,
    receipt: receipt ?? this.receipt,
    files: files ?? this.files,
  );

  /// The Submit button. The server decides again; this only stops pointless taps.
  bool canSubmit(DateTime now) {
    final a = assignment;
    if (a == null || !a.isOpen || busy) return false;
    if (a.isPastDue(now) && !a.allowLate && mine?.status != 'returned') return false;
    final m = mine;
    if (m != null && !(a.allowResubmit || m.status == 'returned')) return false;
    return true;
  }
}

class SubmissionController extends Notifier<SubmissionState> {
  SubmissionController(this.assignmentId);
  final String assignmentId;

  @override
  SubmissionState build() => const SubmissionState();

  AssignmentRepository get _repo => ref.read(assignmentRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      // Ask for everything at once: each request is a round trip to the server.
      final aF = _repo.assignment(assignmentId);
      final rubricF = _repo.rubric(assignmentId)..ignore();
      final mineF = _repo.mySubmission(assignmentId)..ignore();
      final a = await aF;
      final rubric = await rubricF;
      final mine = await mineF;
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, assignment: a, rubric: rubric, mine: mine);
    } on AssignmentError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  static const maxFiles = 5;

  void addFile(PickedFile f) {
    if (state.files.length >= maxFiles) {
      state = state.copyWith(error: const AsgFileRejected());
      return;
    }
    state = state.copyWith(files: [...state.files, f], error: null);
  }

  void removeFile(int i) => state = state.copyWith(files: [...state.files]..removeAt(i));

  Future<bool> submit(String body) async {
    final a = state.assignment;
    if (a == null || state.busy) return false;
    final text = body.trim();
    final nfiles = state.files.length;
    final ok = switch (a.kind) {
      AssignmentKind.text => text.isNotEmpty && nfiles == 0,
      AssignmentKind.file => text.isEmpty && nfiles > 0,
      AssignmentKind.both => text.isNotEmpty || nfiles > 0,
    };
    if (!ok) {
      state = state.copyWith(error: const AsgInvalid('submission'));
      return false;
    }
    state = state.copyWith(busy: true, error: null);
    try {
      final ids = nfiles == 0 ? <String>[] : await _repo.uploadSubmissionFiles(state.files);
      final receipt = await _repo.submit(assignmentId, body: text.isEmpty ? null : text, fileIds: ids);
      if (!ref.mounted) return false;
      final mine = await _repo.mySubmission(assignmentId);
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, receipt: receipt, mine: mine, files: const []);
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, error: e);
      return false;
    }
  }
}

final submissionControllerProvider =
    NotifierProvider.family<SubmissionController, SubmissionState, String>(SubmissionController.new);

// ---------------------------------------------------------------- teacher: grading
class GradingState {
  const GradingState({
    this.loading = false,
    this.assignment,
    this.rows = const [],
    this.index = 0,
    this.files = const [],
    this.error,
    this.busy = false,
    this.saved = false,
  });
  final bool loading;
  final Assignment? assignment;
  final List<SubmissionRow> rows;
  final int index;
  final List<SubmissionFile> files;
  final AssignmentError? error;
  final bool busy;
  final bool saved;

  SubmissionRow? get current => rows.isEmpty ? null : rows[index.clamp(0, rows.length - 1)];

  GradingState copyWith({
    bool? loading,
    Assignment? assignment,
    List<SubmissionRow>? rows,
    int? index,
    List<SubmissionFile>? files,
    Object? error = _unset,
    bool? busy,
    bool? saved,
  }) => GradingState(
    loading: loading ?? this.loading,
    assignment: assignment ?? this.assignment,
    rows: rows ?? this.rows,
    index: index ?? this.index,
    files: files ?? this.files,
    error: identical(error, _unset) ? this.error : error as AssignmentError?,
    busy: busy ?? this.busy,
    saved: saved ?? this.saved,
  );
}

class GradingController extends Notifier<GradingState> {
  GradingController(this.assignmentId);
  final String assignmentId;

  @override
  GradingState build() => const GradingState();

  AssignmentRepository get _repo => ref.read(assignmentRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final aF = _repo.assignment(assignmentId);
      final rowsF = _repo.submissionRows(assignmentId)..ignore();
      final a = await aF;
      final rows = await rowsF;
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, assignment: a, rows: rows, index: state.index.clamp(0, rows.isEmpty ? 0 : rows.length - 1));
      await _loadFiles();
    } on AssignmentError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<void> _loadFiles() async {
    final id = state.current?.submissionId;
    if (id == null) {
      state = state.copyWith(files: const []);
      return;
    }
    try {
      final f = await _repo.submissionFiles(id);
      if (ref.mounted) state = state.copyWith(files: f);
    } on AssignmentError {
      if (ref.mounted) state = state.copyWith(files: const []);
    }
  }

  Future<void> select(int i) async {
    if (i < 0 || i >= state.rows.length) return;
    state = state.copyWith(index: i, saved: false, error: null);
    await _loadFiles();
  }

  Future<void> next() => select(state.index + 1);
  Future<void> previous() => select(state.index - 1);

  /// Points must be a number from 0 to the assignment's maximum. The server checks again.
  static String? pointsProblem(String raw, double max) {
    final v = double.tryParse(raw.trim());
    if (v == null) return 'points';
    if (v < 0 || v > max) return 'points';
    return null;
  }

  Future<bool> saveGrade(String rawPoints, String feedback, {bool applyPenalty = false}) async {
    final row = state.current;
    final a = state.assignment;
    if (row == null || a == null || row.submissionId == null || state.busy) return false;
    if (pointsProblem(rawPoints, a.maxPoints) != null) {
      state = state.copyWith(error: const AsgInvalid('points'));
      return false;
    }
    state = state.copyWith(busy: true, error: null, saved: false);
    try {
      await _repo.grade(row.submissionId!, double.parse(rawPoints.trim()),
          feedback: feedback.trim().isEmpty ? null : feedback.trim(), applyPenalty: applyPenalty);
      final rows = await _repo.submissionRows(assignmentId);
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, rows: rows, saved: true);
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, error: e);
      return false;
    }
  }

  Future<bool> returnCurrent(String note) async {
    final row = state.current;
    if (row?.submissionId == null || state.busy) return false;
    state = state.copyWith(busy: true, error: null);
    try {
      await _repo.returnSubmission(row!.submissionId!, note.trim().isEmpty ? null : note.trim());
      final rows = await _repo.submissionRows(assignmentId);
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, rows: rows);
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, error: e);
      return false;
    }
  }

  /// Publishes every graded grade of this assignment. Returns how many students were told.
  Future<int?> publishAll() async {
    if (state.busy) return null;
    state = state.copyWith(busy: true, error: null);
    try {
      final n = await _repo.publishGrades(assignmentId);
      final rows = await _repo.submissionRows(assignmentId);
      if (!ref.mounted) return null;
      state = state.copyWith(busy: false, rows: rows);
      return n;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return null;
      state = state.copyWith(busy: false, error: e);
      return null;
    }
  }

  Future<bool> openFile(SubmissionFile f) async {
    final id = state.current?.submissionId;
    if (id == null) return false;
    try {
      final url = await _repo.submissionFileLink(id, f.id);
      return await ref.read(linkOpenerProvider).open(url);
    } on AssignmentError catch (e) {
      if (ref.mounted) state = state.copyWith(error: e);
      return false;
    }
  }
}

final gradingControllerProvider =
    NotifierProvider.family<GradingController, GradingState, String>(GradingController.new);

// ---------------------------------------------------------------- exams
class ExamState {
  const ExamState({this.loading = false, this.items = const [], this.error, this.busy = false, this.scores = const {}});
  final bool loading;
  final List<Exam> items;
  final AssignmentError? error;
  final bool busy;
  final Map<String, double> scores;

  ExamState copyWith({bool? loading, List<Exam>? items, Object? error = _unset, bool? busy, Map<String, double>? scores}) =>
      ExamState(
        loading: loading ?? this.loading,
        items: items ?? this.items,
        error: identical(error, _unset) ? this.error : error as AssignmentError?,
        busy: busy ?? this.busy,
        scores: scores ?? this.scores,
      );
}

class ExamController extends Notifier<ExamState> {
  ExamController(this.classId);
  final String classId;

  @override
  ExamState build() => const ExamState();

  ExamRepository get _repo => ref.read(examRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final items = await _repo.exams(classId);
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, items: items);
    } on AssignmentError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  static AsgInvalid? check(ExamDraft d, {required bool isNew, DateTime? now}) {
    if (d.title.trim().isEmpty) return const AsgInvalid('title');
    if (d.durationMinutes < 5 || d.durationMinutes > 600) return const AsgInvalid('duration');
    if (d.maxPoints <= 0) return const AsgInvalid('max_points');
    if (isNew && !d.scheduledAt.isAfter(now ?? DateTime.now())) return const AsgInvalid('date');
    return null;
  }

  Future<bool> save(ExamDraft d) async {
    if (state.busy) return false;
    final p = check(d, isNew: d.id == null);
    if (p != null) {
      state = state.copyWith(error: p);
      return false;
    }
    state = state.copyWith(busy: true, error: null);
    try {
      if (d.id == null) {
        await _repo.createExam(classId, d);
      } else {
        await _repo.updateExam(d);
      }
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false);
      await load();
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, error: e);
      return false;
    }
  }

  Future<void> loadScores(String examId) async {
    try {
      final s = await _repo.scores(examId);
      if (ref.mounted) state = state.copyWith(scores: s);
    } on AssignmentError catch (e) {
      if (ref.mounted) state = state.copyWith(error: e);
    }
  }

  /// [raw] maps a student id to the text typed in the table. Blank cells are skipped.
  Future<bool> saveScores(Exam exam, Map<String, String> raw) async {
    if (state.busy) return false;
    final rows = <({String studentId, double points, String? remarks})>[];
    for (final e in raw.entries) {
      final t = e.value.trim();
      if (t.isEmpty) continue;
      final v = double.tryParse(t);
      if (v == null || v < 0 || v > exam.maxPoints) {
        state = state.copyWith(error: const AsgInvalid('points'));
        return false;
      }
      rows.add((studentId: e.key, points: v, remarks: null));
    }
    state = state.copyWith(busy: true, error: null);
    try {
      await _repo.recordScores(exam.id, rows);
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false);
      await load();
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, error: e);
      return false;
    }
  }

  Future<bool> publish(String examId) async {
    if (state.busy) return false;
    state = state.copyWith(busy: true, error: null);
    try {
      await _repo.publishScores(examId);
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false);
      await load();
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, error: e);
      return false;
    }
  }
}

final examControllerProvider = NotifierProvider.family<ExamController, ExamState, String>(ExamController.new);

// ---------------------------------------------------------------- gradebook
class GradebookState {
  const GradebookState({this.loading = false, this.mine = const [], this.table = const [], this.error, this.exported = false});
  final bool loading;
  final List<GradebookItem> mine;
  final List<GradebookRow> table;
  final AssignmentError? error;
  final bool exported;

  /// Teacher view: distinct columns in date order, and one row per student.
  List<GradebookRow> get columns {
    final seen = <String>{};
    final cols = [for (final r in table) if (seen.add(r.itemId)) r];
    cols.sort((a, b) => a.whenAt.compareTo(b.whenAt));
    return cols;
  }

  List<({String id, String name})> get students {
    final seen = <String>{};
    final list = [for (final r in table) if (seen.add(r.studentId)) (id: r.studentId, name: r.studentName)];
    list.sort((a, b) => a.name.compareTo(b.name));
    return list;
  }

  double? cell(String studentId, String itemId) {
    for (final r in table) {
      if (r.studentId == studentId && r.itemId == itemId) return r.points;
    }
    return null;
  }
}

class GradebookController extends Notifier<GradebookState> {
  GradebookController(this.classId);
  final String classId;

  @override
  GradebookState build() => const GradebookState();

  GradebookRepository get _repo => ref.read(gradebookRepositoryProvider);

  /// A teacher loads the whole table; a student loads only their own lines.
  Future<void> load({required bool asTeacher}) async {
    state = GradebookState(loading: true, mine: state.mine, table: state.table);
    try {
      if (asTeacher) {
        final t = await _repo.classTable(classId);
        if (!ref.mounted) return;
        state = GradebookState(table: t);
      } else {
        final m = await _repo.myGradebook(classId);
        if (!ref.mounted) return;
        state = GradebookState(mine: m);
      }
    } on AssignmentError catch (e) {
      if (!ref.mounted) return;
      state = GradebookState(error: e);
    }
  }

  /// Teacher only (the server refuses anyone else). The file goes to the share sheet.
  Future<bool> export() async {
    try {
      final csv = await _repo.exportCsv(classId);
      await ref.read(shareServiceProvider).share(text: csv, subject: 'Gradebook');
      if (!ref.mounted) return false;
      state = GradebookState(mine: state.mine, table: state.table, exported: true);
      return true;
    } on AssignmentError catch (e) {
      if (ref.mounted) state = GradebookState(mine: state.mine, table: state.table, error: e);
      return false;
    }
  }
}

final gradebookControllerProvider =
    NotifierProvider.family<GradebookController, GradebookState, String>(GradebookController.new);

// ---------------------------------------------------------------- upcoming
class UpcomingState {
  const UpcomingState({this.loading = false, this.items = const [], this.error});
  final bool loading;
  final List<UpcomingItem> items;
  final AssignmentError? error;
}

class UpcomingController extends Notifier<UpcomingState> {
  @override
  UpcomingState build() => const UpcomingState();

  Future<void> load() async {
    state = const UpcomingState(loading: true);
    try {
      final items = await ref.read(gradebookRepositoryProvider).upcoming();
      if (!ref.mounted) return;
      state = UpcomingState(items: items);
    } on AssignmentError catch (e) {
      if (!ref.mounted) return;
      state = UpcomingState(error: e);
    }
  }
}

final upcomingControllerProvider = NotifierProvider<UpcomingController, UpcomingState>(UpcomingController.new);
