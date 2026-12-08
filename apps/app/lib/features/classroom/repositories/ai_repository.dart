import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../models/ai_models.dart';
import '../models/assignment_error.dart';
import 'assignment_repository.dart';

/// AI help for teachers and students. Every request goes through a SQL function that checks the class
/// role, the class setting, consent and the daily limit; the AI service does the work afterwards.
abstract class AiRepository {
  Future<AiSettings> settings(String classId);
  Future<void> saveSettings(String classId, AiSettings s);
  Future<List<AiUsage>> usage(String classId);
  // grade drafts
  Future<String> requestGrade(String submissionId);
  Future<GradeDraftInfo?> latestGradeDraft(String submissionId);
  Future<void> acceptGrade(String draftId, {double? points, String? feedback});
  Future<void> rejectGrade(String draftId);
  // quiz drafts
  Future<String> requestQuiz(String classId, {required String topic, required int count, required String kind});
  Future<AiQuizDraft> quizDraft(String draftId);
  Future<void> approveQuestion(String draftId, int index);
  Future<void> rejectQuiz(String draftId);
  // study help
  Future<String> ask(String classId, String question);
  Future<StudyAsk> studyAsk(String id);
  Future<List<StudyAsk>> myAsks(String classId);
}

class SupabaseAiRepository implements AiRepository {
  SupabaseAiRepository(this._c);
  final SupabaseClient _c;

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } catch (e) {
      throw mapAssignmentError(e);
    }
  }

  static const _gCols = 'id, submission_id, status, points, feedback, flags, error_code';

  @override
  Future<AiSettings> settings(String classId) => _guard(() async {
    final r = await _c.from('class_ai_settings').select().eq('class_id', classId).maybeSingle();
    return r == null ? const AiSettings() : AiSettings.fromRow(r);
  });

  @override
  Future<void> saveSettings(String classId, AiSettings s) => _guard(
    () => _c.rpc('set_class_ai_settings', params: {'p_class': classId, 'p_grading': s.grading, 'p_quiz': s.quiz, 'p_study': s.study}),
  );

  @override
  Future<List<AiUsage>> usage(String classId) => _guard(() async {
    final r = await _c.rpc('my_ai_usage', params: {'p_class': classId}) as List;
    return r.cast<Map<String, dynamic>>().map(AiUsage.fromRow).toList();
  });

  @override
  Future<String> requestGrade(String submissionId) =>
      _guard(() async => await _c.rpc('request_ai_grade', params: {'p_submission': submissionId}) as String);

  @override
  Future<GradeDraftInfo?> latestGradeDraft(String submissionId) => _guard(() async {
    final r = await _c.from('ai_grade_drafts').select(_gCols).eq('submission_id', submissionId).order('created_at', ascending: false).limit(1);
    return r.isEmpty ? null : GradeDraftInfo.fromRow(r.first);
  });

  @override
  Future<void> acceptGrade(String draftId, {double? points, String? feedback}) =>
      _guard(() => _c.rpc('accept_ai_grade', params: {'p_draft': draftId, 'p_points': points, 'p_feedback': feedback}));

  @override
  Future<void> rejectGrade(String draftId) => _guard(() => _c.rpc('reject_ai_grade', params: {'p_draft': draftId}));

  @override
  Future<String> requestQuiz(String classId, {required String topic, required int count, required String kind}) => _guard(
    () async => await _c.rpc('request_ai_quiz', params: {'p_class': classId, 'p_topic': topic, 'p_count': count, 'p_kind': kind}) as String,
  );

  @override
  Future<AiQuizDraft> quizDraft(String draftId) => _guard(() async {
    final r = await _c
        .from('ai_quiz_drafts')
        .select('id, topic, status, questions, approved, error_code')
        .eq('id', draftId)
        .maybeSingle();
    if (r == null) throw const AsgNotFound();
    return AiQuizDraft.fromRow(r);
  });

  @override
  Future<void> approveQuestion(String draftId, int index) =>
      _guard(() => _c.rpc('approve_ai_question', params: {'p_draft': draftId, 'p_index': index}));

  @override
  Future<void> rejectQuiz(String draftId) => _guard(() => _c.rpc('reject_ai_quiz', params: {'p_draft': draftId}));

  @override
  Future<String> ask(String classId, String question) =>
      _guard(() async => await _c.rpc('ask_class_ai', params: {'p_class': classId, 'p_question': question}) as String);

  static const _sCols = 'id, question, status, answer, sources, error_code, created_at';

  @override
  Future<StudyAsk> studyAsk(String id) => _guard(() async {
    final r = await _c.from('ai_study_asks').select(_sCols).eq('id', id).maybeSingle();
    if (r == null) throw const AsgNotFound();
    return StudyAsk.fromRow(r);
  });

  @override
  Future<List<StudyAsk>> myAsks(String classId) => _guard(() async {
    final r = await _c.from('ai_study_asks').select(_sCols).eq('class_id', classId).order('created_at', ascending: false).limit(20);
    return r.map(StudyAsk.fromRow).toList();
  });
}

final aiRepositoryProvider = Provider<AiRepository>((ref) => SupabaseAiRepository(ref.watch(supabaseClientProvider)));
