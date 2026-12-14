import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/assignment_error.dart';
import '../models/quiz_models.dart';
import '../repositories/quiz_repository.dart';
import 'assignment_controllers.dart' show GradingController;

const _unset = Object();

QuizRepository _repo(Ref ref) => ref.read(quizRepositoryProvider);

// ---------------------------------------------------------------- lessons
class LessonsState {
  const LessonsState({
    this.loading = false,
    this.modules = const [],
    this.lessons = const [],
    this.done = const {},
    this.progress = const Progress(),
    this.error,
    this.busy = false,
  });
  final bool loading;
  final List<LessonModule> modules;
  final List<Lesson> lessons;
  final Set<String> done;
  final Progress progress;
  final AssignmentError? error;
  final bool busy;

  LessonsState copyWith({
    bool? loading,
    List<LessonModule>? modules,
    List<Lesson>? lessons,
    Set<String>? done,
    Progress? progress,
    Object? error = _unset,
    bool? busy,
  }) => LessonsState(
    loading: loading ?? this.loading,
    modules: modules ?? this.modules,
    lessons: lessons ?? this.lessons,
    done: done ?? this.done,
    progress: progress ?? this.progress,
    error: identical(error, _unset) ? this.error : error as AssignmentError?,
    busy: busy ?? this.busy,
  );

  List<Lesson> lessonsOf(String moduleId) => [for (final l in lessons) if (l.moduleId == moduleId) l];
}

class LessonsController extends Notifier<LessonsState> {
  LessonsController(this.classId);
  final String classId;

  @override
  LessonsState build() => const LessonsState();

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final rF = _repo(ref).lessons(classId);
      final pF = _repo(ref).progress(classId).catchError((_) => const Progress());
      final r = await rF;
      final p = await pF;
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, modules: r.modules, lessons: r.lessons, done: r.done, progress: p);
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

  Future<bool> addModule(String title) {
    if (title.trim().isEmpty) {
      state = state.copyWith(error: const AsgInvalid('title'));
      return Future.value(false);
    }
    return _act(() => _repo(ref).createModule(classId, title.trim()));
  }

  /// Checks what it can before asking the server.
  static AsgInvalid? checkLesson({required String title, required String kind, String? body, String? url}) {
    if (title.trim().isEmpty) return const AsgInvalid('title');
    if (kind == 'text' && (body ?? '').trim().isEmpty) return const AsgInvalid('body');
    if (kind == 'link' && !RegExp(r'^https://\S+$').hasMatch((url ?? '').trim())) return const AsgInvalid('link');
    return null;
  }

  Future<bool> addLesson(String moduleId, {required String title, required String kind, String? body, String? url}) {
    final p = checkLesson(title: title, kind: kind, body: body, url: url);
    if (p != null) {
      state = state.copyWith(error: p);
      return Future.value(false);
    }
    return _act(() => _repo(ref).addLesson(moduleId, title: title.trim(), kind: kind, body: body?.trim(), url: url?.trim()));
  }

  Future<bool> publish(String lessonId, bool publish) => _act(() => _repo(ref).publishLesson(lessonId, publish));
  Future<bool> deleteLesson(String id) => _act(() => _repo(ref).deleteLesson(id));
  Future<bool> deleteModule(String id) => _act(() => _repo(ref).deleteModule(id));

  /// Ticks a lesson at once on screen, then asks the server; goes back if the server says no.
  Future<void> toggleDone(String lessonId) async {
    final was = state.done.contains(lessonId);
    state = state.copyWith(done: {...state.done}..toggle(lessonId), error: null);
    try {
      await _repo(ref).markDone(lessonId, !was);
      final p = await _repo(ref).progress(classId);
      if (ref.mounted) state = state.copyWith(progress: p);
    } on AssignmentError catch (e) {
      if (ref.mounted) state = state.copyWith(done: {...state.done}..toggle(lessonId), error: e);
    }
  }
}

extension on Set<String> {
  void toggle(String v) => contains(v) ? remove(v) : add(v);
}

final lessonsControllerProvider = NotifierProvider.family<LessonsController, LessonsState, String>(LessonsController.new);

// ---------------------------------------------------------------- question bank
class BankState {
  const BankState({this.loading = false, this.items = const [], this.error, this.busy = false});
  final bool loading;
  final List<BankQuestion> items;
  final AssignmentError? error;
  final bool busy;
}

class QuestionBankController extends Notifier<BankState> {
  QuestionBankController(this.classId);
  final String classId;

  @override
  BankState build() => const BankState();

  static AsgInvalid? check(QuestionDraft d) {
    if (d.prompt.trim().isEmpty) return const AsgInvalid('prompt');
    if (d.kind == QuestionKind.mcq) {
      final opts = d.options.map((o) => o.trim()).toList();
      if (opts.length < 2 || opts.length > 6 || opts.any((o) => o.isEmpty)) return const AsgInvalid('options');
      final i = int.tryParse(d.correct ?? '');
      if (i == null || i < 0 || i >= opts.length) return const AsgInvalid('correct');
    }
    if (d.kind == QuestionKind.trueFalse && d.correct != 'true' && d.correct != 'false') return const AsgInvalid('correct');
    return null;
  }

  Future<void> load() async {
    state = BankState(loading: true, items: state.items);
    try {
      final r = await _repo(ref).questions(classId);
      if (!ref.mounted) return;
      state = BankState(items: r);
    } on AssignmentError catch (e) {
      if (!ref.mounted) return;
      state = BankState(items: state.items, error: e);
    }
  }

  Future<bool> add(QuestionDraft d) async {
    final p = check(d);
    if (p != null) {
      state = BankState(items: state.items, error: p);
      return false;
    }
    state = BankState(items: state.items, busy: true);
    try {
      await _repo(ref).addQuestion(classId, d);
      if (!ref.mounted) return false;
      await load();
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = BankState(items: state.items, error: e);
      return false;
    }
  }

  Future<bool> delete(String id) async {
    try {
      await _repo(ref).deleteQuestion(id);
      if (!ref.mounted) return false;
      await load();
      return true;
    } on AssignmentError catch (e) {
      if (ref.mounted) state = BankState(items: state.items, error: e);
      return false;
    }
  }
}

final questionBankControllerProvider =
    NotifierProvider.family<QuestionBankController, BankState, String>(QuestionBankController.new);

// ---------------------------------------------------------------- quiz list and editor (teacher) / list (student)
class QuizListState {
  const QuizListState({this.loading = false, this.items = const [], this.error, this.busy = false});
  final bool loading;
  final List<Quiz> items;
  final AssignmentError? error;
  final bool busy;
}

class QuizListController extends Notifier<QuizListState> {
  QuizListController(this.classId);
  final String classId;

  @override
  QuizListState build() => const QuizListState();

  Future<void> load() async {
    state = QuizListState(loading: true, items: state.items);
    try {
      final r = await _repo(ref).quizzes(classId);
      if (!ref.mounted) return;
      state = QuizListState(items: r);
    } on AssignmentError catch (e) {
      if (!ref.mounted) return;
      state = QuizListState(items: state.items, error: e);
    }
  }

  Future<bool> _act(Future<void> Function() body) async {
    if (state.busy) return false;
    state = QuizListState(items: state.items, busy: true);
    try {
      await body();
      if (!ref.mounted) return false;
      await load();
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = QuizListState(items: state.items, error: e);
      return false;
    }
  }

  Future<bool> publish(String id) => _act(() => _repo(ref).publishQuiz(id));
  Future<bool> close(String id) => _act(() => _repo(ref).closeQuiz(id));
  Future<bool> delete(String id) => _act(() => _repo(ref).deleteQuiz(id));
}

final quizListControllerProvider = NotifierProvider.family<QuizListController, QuizListState, String>(QuizListController.new);

class QuizEditorState {
  const QuizEditorState({this.busy = false, this.error, this.savedId});
  final bool busy;
  final AssignmentError? error;
  final String? savedId;
}

class QuizEditorController extends Notifier<QuizEditorState> {
  @override
  QuizEditorState build() => const QuizEditorState();

  static AsgInvalid? check(QuizDraft d, {DateTime? now}) {
    if (d.title.trim().isEmpty) return const AsgInvalid('title');
    if (d.durationMinutes < 1 || d.durationMinutes > 300) return const AsgInvalid('duration');
    if (!d.closesAt.isAfter(d.opensAt)) return const AsgInvalid('window');
    if (!d.closesAt.isAfter(now ?? DateTime.now())) return const AsgInvalid('window');
    if (d.maxAttempts < 1 || d.maxAttempts > 5) return const AsgInvalid('attempts');
    if (d.items.isEmpty || d.items.any((i) => i.points <= 0)) return const AsgInvalid('items');
    return null;
  }

  Future<bool> save(String classId, QuizDraft d, {bool publish = false}) async {
    if (state.busy) return false;
    final p = check(d);
    if (p != null) {
      state = QuizEditorState(error: p);
      return false;
    }
    state = const QuizEditorState(busy: true);
    try {
      final id = await _repo(ref).createQuiz(classId, d);
      if (publish) await _repo(ref).publishQuiz(id);
      if (!ref.mounted) return false;
      state = QuizEditorState(savedId: id);
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = QuizEditorState(error: e);
      return false;
    }
  }
}

final quizEditorControllerProvider = NotifierProvider<QuizEditorController, QuizEditorState>(QuizEditorController.new);

// ---------------------------------------------------------------- one quiz (student view and teacher results)
class QuizDetailState {
  const QuizDetailState({
    this.loading = false,
    this.quiz,
    this.mine = const [],
    this.rows = const [],
    this.error,
    this.busy = false,
  });
  final bool loading;
  final Quiz? quiz;
  final List<MyAttempt> mine;
  final List<AttemptRow> rows;
  final AssignmentError? error;
  final bool busy;

  QuizDetailState copyWith({
    bool? loading,
    Quiz? quiz,
    List<MyAttempt>? mine,
    List<AttemptRow>? rows,
    Object? error = _unset,
    bool? busy,
  }) => QuizDetailState(
    loading: loading ?? this.loading,
    quiz: quiz ?? this.quiz,
    mine: mine ?? this.mine,
    rows: rows ?? this.rows,
    error: identical(error, _unset) ? this.error : error as AssignmentError?,
    busy: busy ?? this.busy,
  );

  MyAttempt? get running {
    for (final a in mine) {
      if (a.status == 'in_progress') return a;
    }
    return null;
  }

  /// The Start button. The server decides again.
  bool canStart(DateTime now) {
    final q = quiz;
    if (q == null || busy) return false;
    if (running != null) return true; // resume
    if (!q.isOpenAt(now)) return false;
    return mine.length < q.maxAttempts;
  }
}

class QuizDetailController extends Notifier<QuizDetailState> {
  QuizDetailController(this.quizId);
  final String quizId;

  @override
  QuizDetailState build() => const QuizDetailState();

  Future<void> load({required bool asTeacher}) async {
    state = state.copyWith(loading: true, error: null);
    try {
      final q = await _repo(ref).quiz(quizId);
      final mine = asTeacher ? <MyAttempt>[] : await _repo(ref).myAttempts(quizId);
      final rows = asTeacher ? await _repo(ref).attemptsOf(quizId) : <AttemptRow>[];
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, quiz: q, mine: mine, rows: rows);
    } on AssignmentError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  /// Returns the attempt to open, or null when the server refused.
  Future<AttemptStart?> start() async {
    if (state.busy) return null;
    state = state.copyWith(busy: true, error: null);
    try {
      final a = await _repo(ref).start(quizId);
      if (!ref.mounted) return null;
      state = state.copyWith(busy: false);
      return a;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return null;
      state = state.copyWith(busy: false, error: e);
      return null;
    }
  }

  Future<int?> publishResults() async {
    if (state.busy) return null;
    state = state.copyWith(busy: true, error: null);
    try {
      final n = await _repo(ref).publishResults(quizId);
      final rows = await _repo(ref).attemptsOf(quizId);
      if (!ref.mounted) return null;
      state = state.copyWith(busy: false, rows: rows);
      return n;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return null;
      state = state.copyWith(busy: false, error: e);
      return null;
    }
  }
}

final quizDetailControllerProvider =
    NotifierProvider.family<QuizDetailController, QuizDetailState, String>(QuizDetailController.new);

// ---------------------------------------------------------------- taking an attempt
class RunState {
  const RunState({
    this.loading = false,
    this.questions = const [],
    this.answers = const {},
    this.dueAt,
    this.error,
    this.busy = false,
    this.result,
    this.saveFailed = false,
  });
  final bool loading;
  final List<AttemptQuestion> questions;
  final Map<String, String> answers;
  final DateTime? dueAt;
  final AssignmentError? error;
  final bool busy;
  final AttemptResult? result;
  final bool saveFailed;

  RunState copyWith({
    bool? loading,
    List<AttemptQuestion>? questions,
    Map<String, String>? answers,
    DateTime? dueAt,
    Object? error = _unset,
    bool? busy,
    AttemptResult? result,
    bool? saveFailed,
  }) => RunState(
    loading: loading ?? this.loading,
    questions: questions ?? this.questions,
    answers: answers ?? this.answers,
    dueAt: dueAt ?? this.dueAt,
    error: identical(error, _unset) ? this.error : error as AssignmentError?,
    busy: busy ?? this.busy,
    result: result ?? this.result,
    saveFailed: saveFailed ?? this.saveFailed,
  );
}

class RunAttemptController extends Notifier<RunState> {
  RunAttemptController(this.attemptId);
  final String attemptId;

  @override
  RunState build() => const RunState();

  /// Time left, never below zero. Display only: the server refuses answers after `due_at` anyway.
  static Duration remaining(DateTime dueAt, DateTime now) {
    final d = dueAt.difference(now);
    return d.isNegative ? Duration.zero : d;
  }

  Future<void> load(DateTime dueAt) async {
    state = state.copyWith(loading: true, error: null, dueAt: dueAt);
    try {
      final q = await _repo(ref).attemptQuestions(attemptId);
      if (!ref.mounted) return;
      state = state.copyWith(
        loading: false,
        questions: q,
        answers: {for (final x in q) if (x.myAnswer != null) x.id: x.myAnswer!},
      );
    } on AssignmentError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  /// Shows the answer at once and saves it. A failed save is flagged; the answer stays on screen.
  Future<void> answer(String questionId, String value) async {
    state = state.copyWith(answers: {...state.answers, questionId: value}, saveFailed: false);
    try {
      await _repo(ref).saveAnswer(attemptId, questionId, value);
    } on AssignmentError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(saveFailed: true, error: e is AsgClosed ? e : null);
    }
  }

  Future<bool> submit() async {
    if (state.busy) return false;
    state = state.copyWith(busy: true, error: null);
    try {
      final r = await _repo(ref).submit(attemptId);
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, result: r);
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, error: e);
      return false;
    }
  }
}

final runAttemptControllerProvider =
    NotifierProvider.family<RunAttemptController, RunState, String>(RunAttemptController.new);

// ---------------------------------------------------------------- review (student) and grading short answers (teacher)
class ReviewState {
  const ReviewState({this.loading = false, this.rows = const [], this.error, this.busy = false});
  final bool loading;
  final List<ReviewRow> rows;
  final AssignmentError? error;
  final bool busy;
  double get total => rows.fold(0.0, (a, r) => a + (r.points ?? 0));
  double get max => rows.fold(0.0, (a, r) => a + r.maxPoints);
  bool get anyPending => rows.any((r) => r.needsGrading);
}

class ReviewController extends Notifier<ReviewState> {
  ReviewController(this.attemptId);
  final String attemptId;

  @override
  ReviewState build() => const ReviewState();

  Future<void> load() async {
    state = ReviewState(loading: true, rows: state.rows);
    try {
      final r = await _repo(ref).review(attemptId);
      if (!ref.mounted) return;
      state = ReviewState(rows: r);
    } on AssignmentError catch (e) {
      if (!ref.mounted) return;
      state = ReviewState(rows: state.rows, error: e);
    }
  }

  Future<bool> grade(ReviewRow row, String rawPoints, String feedback) async {
    if (state.busy) return false;
    if (GradingController.pointsProblem(rawPoints, row.maxPoints) != null) {
      state = ReviewState(rows: state.rows, error: const AsgInvalid('points'));
      return false;
    }
    state = ReviewState(rows: state.rows, busy: true);
    try {
      await _repo(ref).gradeShort(attemptId, row.questionId, double.parse(rawPoints.trim()),
          feedback.trim().isEmpty ? null : feedback.trim());
      if (!ref.mounted) return false;
      await load();
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = ReviewState(rows: state.rows, error: e);
      return false;
    }
  }
}

final reviewControllerProvider = NotifierProvider.family<ReviewController, ReviewState, String>(ReviewController.new);
