import 'package:flutter/foundation.dart';

DateTime _t(Object? v) => DateTime.parse(v as String).toLocal();
double _d(Object? v) => (v as num).toDouble();

// ---------------------------------------------------------------- lessons
@immutable
class LessonModule {
  const LessonModule({required this.id, required this.title});
  final String id;
  final String title;
  factory LessonModule.fromRow(Map<String, dynamic> r) => LessonModule(id: r['id'] as String, title: r['title'] as String);
}

@immutable
class Lesson {
  const Lesson({
    required this.id,
    required this.moduleId,
    required this.title,
    required this.kind,
    required this.isPublished,
    this.body,
    this.url,
  });
  final String id;
  final String moduleId;
  final String title;
  final String kind; // text | link
  final bool isPublished;
  final String? body;
  final String? url;
  factory Lesson.fromRow(Map<String, dynamic> r) => Lesson(
    id: r['id'] as String,
    moduleId: r['module_id'] as String,
    title: r['title'] as String,
    kind: r['kind'] as String,
    isPublished: (r['is_published'] as bool?) ?? false,
    body: r['body'] as String?,
    url: r['url'] as String?,
  );
}

@immutable
class Progress {
  const Progress({this.lessonsTotal = 0, this.lessonsDone = 0, this.quizzesTotal = 0, this.quizzesDone = 0});
  final int lessonsTotal;
  final int lessonsDone;
  final int quizzesTotal;
  final int quizzesDone;
  factory Progress.fromRow(Map<String, dynamic> r) => Progress(
    lessonsTotal: (r['lessons_total'] as num).toInt(),
    lessonsDone: (r['lessons_done'] as num).toInt(),
    quizzesTotal: (r['quizzes_total'] as num).toInt(),
    quizzesDone: (r['quizzes_done'] as num).toInt(),
  );
}

// ---------------------------------------------------------------- question bank
enum QuestionKind { mcq, trueFalse, short }

String questionKindKey(QuestionKind k) => k == QuestionKind.trueFalse ? 'true_false' : k.name;
QuestionKind questionKindOf(String s) => s == 'true_false' ? QuestionKind.trueFalse : QuestionKind.values.byName(s);

@immutable
class BankQuestion {
  const BankQuestion({required this.id, required this.kind, required this.prompt, this.options = const [], this.correct, this.explanation});
  final String id;
  final QuestionKind kind;
  final String prompt;
  final List<String> options;
  final String? correct;
  final String? explanation;
  factory BankQuestion.fromRow(Map<String, dynamic> r) => BankQuestion(
    id: r['id'] as String,
    kind: questionKindOf(r['kind'] as String),
    prompt: r['prompt'] as String,
    options: ((r['options'] as List?) ?? const []).cast<String>(),
    correct: r['correct'] as String?,
    explanation: r['explanation'] as String?,
  );
}

@immutable
class QuestionDraft {
  const QuestionDraft({required this.kind, required this.prompt, this.options = const [], this.correct, this.explanation});
  final QuestionKind kind;
  final String prompt;
  final List<String> options;
  final String? correct;
  final String? explanation;
}

// ---------------------------------------------------------------- quizzes
@immutable
class Quiz {
  const Quiz({
    required this.id,
    required this.classId,
    required this.title,
    required this.instructions,
    required this.durationMinutes,
    required this.opensAt,
    required this.closesAt,
    required this.maxAttempts,
    required this.showAnswers,
    required this.status,
  });
  final String id;
  final String classId;
  final String title;
  final String instructions;
  final int durationMinutes;
  final DateTime opensAt;
  final DateTime closesAt;
  final int maxAttempts;
  final bool showAnswers;
  final String status; // draft | published | closed

  bool isOpenAt(DateTime now) => status == 'published' && !now.isBefore(opensAt) && now.isBefore(closesAt);

  factory Quiz.fromRow(Map<String, dynamic> r) => Quiz(
    id: r['id'] as String,
    classId: r['class_id'] as String,
    title: r['title'] as String,
    instructions: (r['instructions'] as String?) ?? '',
    durationMinutes: (r['duration_minutes'] as num).toInt(),
    opensAt: _t(r['opens_at']),
    closesAt: _t(r['closes_at']),
    maxAttempts: (r['max_attempts'] as num).toInt(),
    showAnswers: (r['show_answers'] as bool?) ?? false,
    status: r['status'] as String,
  );
}

@immutable
class QuizDraft {
  const QuizDraft({
    required this.title,
    required this.instructions,
    required this.durationMinutes,
    required this.opensAt,
    required this.closesAt,
    this.maxAttempts = 1,
    this.showAnswers = false,
    this.items = const [],
  });
  final String title;
  final String instructions;
  final int durationMinutes;
  final DateTime opensAt;
  final DateTime closesAt;
  final int maxAttempts;
  final bool showAnswers;
  final List<({String questionId, double points})> items;
}

// ---------------------------------------------------------------- attempts
@immutable
class AttemptStart {
  const AttemptStart({required this.attemptId, required this.dueAt});
  final String attemptId;
  final DateTime dueAt;
}

@immutable
class AttemptQuestion {
  const AttemptQuestion({
    required this.id,
    required this.kind,
    required this.prompt,
    required this.options,
    required this.points,
    this.myAnswer,
  });
  final String id;
  final QuestionKind kind;
  final String prompt;
  final List<String> options;
  final double points;
  final String? myAnswer;
  factory AttemptQuestion.fromRow(Map<String, dynamic> r) => AttemptQuestion(
    id: r['question_id'] as String,
    kind: questionKindOf(r['kind'] as String),
    prompt: r['prompt'] as String,
    options: ((r['options'] as List?) ?? const []).cast<String>(),
    points: _d(r['points']),
    myAnswer: r['my_answer'] as String?,
  );
}

@immutable
class AttemptResult {
  const AttemptResult({required this.status, required this.published, required this.max, this.points});
  final String status; // submitted | graded
  final bool published;
  final double? points;
  final double max;
  factory AttemptResult.fromRow(Map<String, dynamic> r) => AttemptResult(
    status: r['r_status'] as String,
    published: (r['r_published'] as bool?) ?? false,
    points: r['r_points'] == null ? null : _d(r['r_points']),
    max: _d(r['r_max']),
  );
}

@immutable
class MyAttempt {
  const MyAttempt({
    required this.id,
    required this.no,
    required this.status,
    required this.dueAt,
    required this.published,
    required this.max,
    this.points,
  });
  final String id;
  final int no;
  final String status; // in_progress | submitted | graded
  final DateTime dueAt;
  final bool published;
  final double max;
  final double? points;
  factory MyAttempt.fromRow(Map<String, dynamic> r) => MyAttempt(
    id: r['attempt_id'] as String,
    no: (r['attempt_no'] as num).toInt(),
    status: r['status'] as String,
    dueAt: _t(r['due_at']),
    published: (r['is_published'] as bool?) ?? false,
    max: _d(r['max_points']),
    points: r['points'] == null ? null : _d(r['points']),
  );
}

@immutable
class ReviewRow {
  const ReviewRow({
    required this.questionId,
    required this.kind,
    required this.prompt,
    required this.options,
    required this.maxPoints,
    required this.needsGrading,
    this.myAnswer,
    this.correct,
    this.explanation,
    this.points,
    this.feedback,
  });
  final String questionId;
  final QuestionKind kind;
  final String prompt;
  final List<String> options;
  final String? myAnswer;
  final String? correct;
  final String? explanation;
  final double? points;
  final double maxPoints;
  final String? feedback;
  final bool needsGrading;
  factory ReviewRow.fromRow(Map<String, dynamic> r) => ReviewRow(
    questionId: r['question_id'] as String,
    kind: questionKindOf(r['kind'] as String),
    prompt: r['prompt'] as String,
    options: ((r['options'] as List?) ?? const []).cast<String>(),
    myAnswer: r['my_answer'] as String?,
    correct: r['correct'] as String?,
    explanation: r['explanation'] as String?,
    points: r['points'] == null ? null : _d(r['points']),
    maxPoints: _d(r['max_points']),
    feedback: r['feedback'] as String?,
    needsGrading: (r['needs_grading'] as bool?) ?? false,
  );
}

@immutable
class AttemptRow {
  const AttemptRow({
    required this.id,
    required this.studentName,
    required this.no,
    required this.status,
    required this.max,
    required this.published,
    this.auto,
    this.manual,
  });
  final String id;
  final String studentName;
  final int no;
  final String status;
  final double max;
  final bool published;
  final double? auto;
  final double? manual;
  double? get total => status == 'in_progress' ? null : (auto ?? 0) + (manual ?? 0);
  factory AttemptRow.fromRow(Map<String, dynamic> r) => AttemptRow(
    id: r['attempt_id'] as String,
    studentName: r['student_name'] as String,
    no: (r['attempt_no'] as num).toInt(),
    status: r['status'] as String,
    max: _d(r['max_points']),
    published: (r['is_published'] as bool?) ?? false,
    auto: r['auto_points'] == null ? null : _d(r['auto_points']),
    manual: r['manual_points'] == null ? null : _d(r['manual_points']),
  );
}
