import 'package:flutter/foundation.dart';

import 'quiz_models.dart';

DateTime _t(Object? v) => DateTime.parse(v as String).toLocal();

/// Which AI helps the teacher has switched on for a class. All start off.
@immutable
class AiSettings {
  const AiSettings({this.grading = false, this.quiz = false, this.study = false});
  final bool grading;
  final bool quiz;
  final bool study;
  factory AiSettings.fromRow(Map<String, dynamic> r) => AiSettings(
    grading: (r['grading_enabled'] as bool?) ?? false,
    quiz: (r['quiz_enabled'] as bool?) ?? false,
    study: (r['study_enabled'] as bool?) ?? false,
  );
  AiSettings copyWith({bool? grading, bool? quiz, bool? study}) =>
      AiSettings(grading: grading ?? this.grading, quiz: quiz ?? this.quiz, study: study ?? this.study);
}

@immutable
class AiUsage {
  const AiUsage({required this.kind, required this.used, required this.limit});
  final String kind; // grade | quiz | study
  final int used;
  final int limit;
  factory AiUsage.fromRow(Map<String, dynamic> r) =>
      AiUsage(kind: r['kind'] as String, used: (r['used'] as num).toInt(), limit: (r['daily_limit'] as num).toInt());
}

/// A draft grade. It is only a suggestion until the teacher accepts it.
@immutable
class GradeDraftInfo {
  const GradeDraftInfo({
    required this.id,
    required this.submissionId,
    required this.status,
    this.points,
    this.feedback,
    this.flags = const [],
    this.errorCode,
  });
  final String id;
  final String submissionId;
  final String status; // queued | running | ready | failed | accepted | rejected
  final double? points;
  final String? feedback;
  final List<String> flags;
  final String? errorCode;

  bool get isWaiting => status == 'queued' || status == 'running';
  bool get isReady => status == 'ready';
  bool get isFailed => status == 'failed';
  bool get possibleInjection => flags.contains('possible_injection');

  factory GradeDraftInfo.fromRow(Map<String, dynamic> r) => GradeDraftInfo(
    id: r['id'] as String,
    submissionId: r['submission_id'] as String,
    status: r['status'] as String,
    points: r['points'] == null ? null : (r['points'] as num).toDouble(),
    feedback: r['feedback'] as String?,
    flags: ((r['flags'] as List?) ?? const []).cast<String>(),
    errorCode: r['error_code'] as String?,
  );
}

@immutable
class AiQuestion {
  const AiQuestion({required this.kind, required this.prompt, this.options = const [], this.correct, this.explanation});
  final QuestionKind kind;
  final String prompt;
  final List<String> options;
  final String? correct;
  final String? explanation;
  factory AiQuestion.fromJson(Map<String, dynamic> r) => AiQuestion(
    kind: questionKindOf(r['kind'] as String),
    prompt: r['prompt'] as String,
    options: ((r['options'] as List?) ?? const []).cast<String>(),
    correct: r['correct'] as String?,
    explanation: r['explanation'] as String?,
  );
}

@immutable
class AiQuizDraft {
  const AiQuizDraft({
    required this.id,
    required this.topic,
    required this.status,
    this.questions = const [],
    this.approved = const {},
    this.errorCode,
  });
  final String id;
  final String topic;
  final String status; // queued | running | ready | failed | rejected
  final List<AiQuestion> questions;
  final Set<int> approved;
  final String? errorCode;
  bool get isWaiting => status == 'queued' || status == 'running';
  bool get isReady => status == 'ready';
  factory AiQuizDraft.fromRow(Map<String, dynamic> r) => AiQuizDraft(
    id: r['id'] as String,
    topic: r['topic'] as String,
    status: r['status'] as String,
    questions: [for (final q in (r['questions'] as List?) ?? const []) AiQuestion.fromJson((q as Map).cast<String, dynamic>())],
    approved: {for (final i in (r['approved'] as List?) ?? const []) (i as num).toInt()},
    errorCode: r['error_code'] as String?,
  );
}

@immutable
class StudyAsk {
  const StudyAsk({
    required this.id,
    required this.question,
    required this.status,
    required this.createdAt,
    this.answer,
    this.sources = const [],
    this.errorCode,
  });
  final String id;
  final String question;
  final String status; // queued | running | ready | failed
  final DateTime createdAt;
  final String? answer;
  final List<String> sources;
  final String? errorCode;
  bool get isWaiting => status == 'queued' || status == 'running';
  factory StudyAsk.fromRow(Map<String, dynamic> r) => StudyAsk(
    id: r['id'] as String,
    question: r['question'] as String,
    status: r['status'] as String,
    createdAt: _t(r['created_at']),
    answer: r['answer'] as String?,
    sources: [for (final s in (r['sources'] as List?) ?? const []) ((s as Map)['title'] ?? '').toString()],
    errorCode: r['error_code'] as String?,
  );
}
