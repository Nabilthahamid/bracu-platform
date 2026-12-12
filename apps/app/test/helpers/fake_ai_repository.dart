import 'package:bracu_platform/features/classroom/models/ai_models.dart';
import 'package:bracu_platform/features/classroom/models/assignment_error.dart';
import 'package:bracu_platform/features/classroom/repositories/ai_repository.dart';

/// Answers from memory. [failWith] makes the next call throw once.
class FakeAiRepository implements AiRepository {
  AiSettings settingsValue = const AiSettings();
  List<AiUsage> usageList = const [];
  GradeDraftInfo? gradeDraft;
  AiQuizDraft? quiz;
  List<StudyAsk> asks = [];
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
  Future<AiSettings> settings(String classId) async => settingsValue;
  @override
  Future<void> saveSettings(String classId, AiSettings s) async {
    _maybeFail();
    settingsValue = s;
    log.add('settings');
  }

  @override
  Future<List<AiUsage>> usage(String classId) async => usageList;

  @override
  Future<String> requestGrade(String submissionId) async {
    _maybeFail();
    log.add('requestGrade');
    gradeDraft ??= GradeDraftInfo(id: 'd1', submissionId: submissionId, status: 'queued');
    return 'd1';
  }

  @override
  Future<GradeDraftInfo?> latestGradeDraft(String submissionId) async => gradeDraft;
  @override
  Future<void> acceptGrade(String draftId, {double? points, String? feedback}) async {
    _maybeFail();
    log.add('accept:$points');
    gradeDraft = null;
  }

  @override
  Future<void> rejectGrade(String draftId) async {
    _maybeFail();
    log.add('reject');
    gradeDraft = null;
  }

  @override
  Future<String> requestQuiz(String classId, {required String topic, required int count, required String kind}) async {
    _maybeFail();
    log.add('requestQuiz');
    return 'qd1';
  }

  @override
  Future<AiQuizDraft> quizDraft(String draftId) async => quiz ?? (throw const AsgNotFound());
  @override
  Future<void> approveQuestion(String draftId, int index) async {
    _maybeFail();
    log.add('approve:$index');
    final q = quiz!;
    quiz = AiQuizDraft(id: q.id, topic: q.topic, status: q.status, questions: q.questions, approved: {...q.approved, index});
  }

  @override
  Future<void> rejectQuiz(String draftId) async {
    _maybeFail();
    log.add('rejectQuiz');
  }

  @override
  Future<String> ask(String classId, String question) async {
    _maybeFail();
    log.add('ask');
    return 'a1';
  }

  @override
  Future<StudyAsk> studyAsk(String id) async => asks.firstWhere((a) => a.id == id);
  @override
  Future<List<StudyAsk>> myAsks(String classId) async => asks;
}
