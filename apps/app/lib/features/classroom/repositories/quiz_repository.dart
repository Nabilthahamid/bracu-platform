import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../models/assignment_error.dart';
import '../models/quiz_models.dart';
import 'assignment_repository.dart';

/// Lessons, the question bank, quizzes and attempts. Errors come out as [AssignmentError]s.
abstract class QuizRepository {
  // lessons
  Future<({List<LessonModule> modules, List<Lesson> lessons, Set<String> done})> lessons(String classId);
  Future<Progress> progress(String classId);
  Future<void> createModule(String classId, String title);
  Future<void> deleteModule(String id);
  Future<void> addLesson(String moduleId, {required String title, required String kind, String? body, String? url});
  Future<void> publishLesson(String id, bool publish);
  Future<void> deleteLesson(String id);
  Future<void> markDone(String lessonId, bool done);
  // bank
  Future<List<BankQuestion>> questions(String classId);
  Future<void> addQuestion(String classId, QuestionDraft d);
  Future<void> deleteQuestion(String id);
  // quizzes (teacher)
  Future<List<Quiz>> quizzes(String classId);
  Future<Quiz> quiz(String id);
  Future<String> createQuiz(String classId, QuizDraft d);
  Future<void> publishQuiz(String id);
  Future<void> closeQuiz(String id);
  Future<void> deleteQuiz(String id);
  Future<List<AttemptRow>> attemptsOf(String quizId);
  Future<int> publishResults(String quizId);
  Future<void> gradeShort(String attemptId, String questionId, double points, String? feedback);
  // attempts (student)
  Future<List<MyAttempt>> myAttempts(String quizId);
  Future<AttemptStart> start(String quizId);
  Future<List<AttemptQuestion>> attemptQuestions(String attemptId);
  Future<void> saveAnswer(String attemptId, String questionId, String answer);
  Future<AttemptResult> submit(String attemptId);
  Future<List<ReviewRow>> review(String attemptId);
}

class SupabaseQuizRepository implements QuizRepository {
  SupabaseQuizRepository(this._c);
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
  Future<({List<LessonModule> modules, List<Lesson> lessons, Set<String> done})> lessons(String classId) => _guard(() async {
    final m = await _c.from('lesson_modules').select('id, title').eq('class_id', classId).isFilter('deleted_at', null).order('sort_order');
    final l = await _c
        .from('lessons')
        .select('id, module_id, title, kind, body, url, is_published')
        .eq('class_id', classId)
        .isFilter('deleted_at', null)
        .order('sort_order');
    final me = _c.auth.currentUser?.id;
    final d = me == null ? <Map<String, dynamic>>[] : await _c.from('lesson_progress').select('lesson_id').eq('student_id', me);
    return (
      modules: m.map(LessonModule.fromRow).toList(),
      lessons: l.map(Lesson.fromRow).toList(),
      done: {for (final r in d) r['lesson_id'] as String},
    );
  });

  @override
  Future<Progress> progress(String classId) => _guard(() async {
    final r = _rows(await _c.rpc('my_progress', params: {'p_class': classId}));
    return r.isEmpty ? const Progress() : Progress.fromRow(r.first);
  });

  @override
  Future<void> createModule(String classId, String title) =>
      _guard(() => _c.rpc('create_module', params: {'p_class': classId, 'p_title': title}));
  @override
  Future<void> deleteModule(String id) => _guard(() => _c.rpc('delete_module', params: {'p_id': id}));
  @override
  Future<void> addLesson(String moduleId, {required String title, required String kind, String? body, String? url}) => _guard(
    () => _c.rpc('add_lesson', params: {'p_module': moduleId, 'p_title': title, 'p_kind': kind, 'p_body': body, 'p_url': url}),
  );
  @override
  Future<void> publishLesson(String id, bool publish) => _guard(() => _c.rpc('publish_lesson', params: {'p_id': id, 'p_publish': publish}));
  @override
  Future<void> deleteLesson(String id) => _guard(() => _c.rpc('delete_lesson', params: {'p_id': id}));
  @override
  Future<void> markDone(String lessonId, bool done) => _guard(() => _c.rpc('mark_lesson_done', params: {'p_lesson': lessonId, 'p_done': done}));

  @override
  Future<List<BankQuestion>> questions(String classId) => _guard(() async {
    final r = await _c
        .from('quiz_questions')
        .select('id, kind, prompt, options, correct, explanation')
        .eq('class_id', classId)
        .isFilter('deleted_at', null)
        .order('created_at', ascending: false);
    return r.map(BankQuestion.fromRow).toList();
  });

  @override
  Future<void> addQuestion(String classId, QuestionDraft d) => _guard(() => _c.rpc('add_question', params: {
    'p_class': classId,
    'p_kind': questionKindKey(d.kind),
    'p_prompt': d.prompt,
    'p_options': d.kind == QuestionKind.mcq ? d.options : null,
    'p_correct': d.correct,
    'p_explanation': d.explanation,
  }));
  @override
  Future<void> deleteQuestion(String id) => _guard(() => _c.rpc('delete_question', params: {'p_id': id}));

  static const _qCols = 'id, class_id, title, instructions, duration_minutes, opens_at, closes_at, max_attempts, show_answers, status';

  @override
  Future<List<Quiz>> quizzes(String classId) => _guard(() async {
    final r = await _c.from('quizzes').select(_qCols).eq('class_id', classId).isFilter('deleted_at', null).order('opens_at', ascending: false);
    return r.map(Quiz.fromRow).toList();
  });

  @override
  Future<Quiz> quiz(String id) => _guard(() async {
    final r = await _c.from('quizzes').select(_qCols).eq('id', id).maybeSingle();
    if (r == null) throw const AsgNotFound();
    return Quiz.fromRow(r);
  });

  @override
  Future<String> createQuiz(String classId, QuizDraft d) => _guard(() async {
    final id = await _c.rpc('create_quiz', params: {
      'p_class': classId,
      'p_title': d.title,
      'p_instructions': d.instructions,
      'p_duration': d.durationMinutes,
      'p_opens_at': d.opensAt.toUtc().toIso8601String(),
      'p_closes_at': d.closesAt.toUtc().toIso8601String(),
      'p_max_attempts': d.maxAttempts,
      'p_show_answers': d.showAnswers,
    }) as String;
    await _c.rpc('set_quiz_items', params: {
      'p_quiz': id,
      'p_items': [for (final i in d.items) {'question_id': i.questionId, 'points': i.points}],
    });
    return id;
  });

  @override
  Future<void> publishQuiz(String id) => _guard(() => _c.rpc('publish_quiz', params: {'p_id': id}));
  @override
  Future<void> closeQuiz(String id) => _guard(() => _c.rpc('close_quiz', params: {'p_id': id}));
  @override
  Future<void> deleteQuiz(String id) => _guard(() => _c.rpc('delete_quiz', params: {'p_id': id}));

  @override
  Future<List<AttemptRow>> attemptsOf(String quizId) =>
      _guard(() async => _rows(await _c.rpc('quiz_attempts_of', params: {'p_quiz': quizId})).map(AttemptRow.fromRow).toList());

  @override
  Future<int> publishResults(String quizId) =>
      _guard(() async => (await _c.rpc('publish_quiz_results', params: {'p_quiz': quizId}) as num).toInt());

  @override
  Future<void> gradeShort(String attemptId, String questionId, double points, String? feedback) => _guard(
    () => _c.rpc('grade_short_answer', params: {'p_attempt': attemptId, 'p_question': questionId, 'p_points': points, 'p_feedback': feedback}),
  );

  @override
  Future<List<MyAttempt>> myAttempts(String quizId) =>
      _guard(() async => _rows(await _c.rpc('my_attempts', params: {'p_quiz': quizId})).map(MyAttempt.fromRow).toList());

  @override
  Future<AttemptStart> start(String quizId) => _guard(() async {
    final r = _rows(await _c.rpc('start_attempt', params: {'p_quiz': quizId})).first;
    return AttemptStart(attemptId: r['attempt_id'] as String, dueAt: DateTime.parse(r['due_at'] as String).toLocal());
  });

  @override
  Future<List<AttemptQuestion>> attemptQuestions(String attemptId) => _guard(
    () async => _rows(await _c.rpc('attempt_questions', params: {'p_attempt': attemptId})).map(AttemptQuestion.fromRow).toList(),
  );

  @override
  Future<void> saveAnswer(String attemptId, String questionId, String answer) =>
      _guard(() => _c.rpc('save_answer', params: {'p_attempt': attemptId, 'p_question': questionId, 'p_answer': answer}));

  @override
  Future<AttemptResult> submit(String attemptId) =>
      _guard(() async => AttemptResult.fromRow(_rows(await _c.rpc('submit_attempt', params: {'p_attempt': attemptId})).first));

  @override
  Future<List<ReviewRow>> review(String attemptId) =>
      _guard(() async => _rows(await _c.rpc('review_attempt', params: {'p_attempt': attemptId})).map(ReviewRow.fromRow).toList());
}

final quizRepositoryProvider = Provider<QuizRepository>(
  (ref) => SupabaseQuizRepository(ref.watch(supabaseClientProvider)),
);
