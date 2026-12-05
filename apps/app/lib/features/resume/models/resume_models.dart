import 'package:freezed_annotation/freezed_annotation.dart';

part 'resume_models.freezed.dart';

enum ParseStatus {
  queued,
  running,
  ready,
  failed;

  static ParseStatus fromDb(String? v) => ParseStatus.values.firstWhere(
    (e) => e.name == v,
    orElse: () => ParseStatus.queued,
  );
}

enum ResumeFailure {
  consentMissing,
  dailyLimit,
  unsupportedType,
  tooLarge,
  noTextFound,
  unreadableFile,
  ocrUnavailable,
  modelUnavailable,
  timeout,
  network,
  unknown,
}

/// Turns the error code the AI service stored on a failed reading into a failure.
ResumeFailure failureFromCode(String? code) => switch (code) {
  'consent_missing' => ResumeFailure.consentMissing,
  'unsupported_type' => ResumeFailure.unsupportedType,
  'file_too_large' => ResumeFailure.tooLarge,
  'no_text_found' => ResumeFailure.noTextFound,
  'unreadable_file' => ResumeFailure.unreadableFile,
  'ocr_unavailable' => ResumeFailure.ocrUnavailable,
  'model_unavailable' => ResumeFailure.modelUnavailable,
  _ => ResumeFailure.unknown,
};

@freezed
abstract class SuggestedEducation with _$SuggestedEducation {
  const factory SuggestedEducation({
    required String institution,
    String? degree,
    String? field,
    int? startYear,
    int? endYear,
    String? evidence,
  }) = _SuggestedEducation;

  static SuggestedEducation fromJson(Map<String, dynamic> j) =>
      SuggestedEducation(
        institution: (j['institution'] as String?) ?? '',
        degree: j['degree'] as String?,
        field: j['field'] as String?,
        startYear: (j['start_year'] as num?)?.toInt(),
        endYear: (j['end_year'] as num?)?.toInt(),
        evidence: j['evidence'] as String?,
      );
}

@freezed
abstract class SuggestedWork with _$SuggestedWork {
  const factory SuggestedWork({
    required String title,
    String? company,
    @Default(false) bool isCurrent,
    String? description,
    String? evidence,
  }) = _SuggestedWork;

  static SuggestedWork fromJson(Map<String, dynamic> j) => SuggestedWork(
    title: (j['title'] as String?) ?? '',
    company: j['company'] as String?,
    isCurrent: j['is_current'] == true,
    description: j['description'] as String?,
    evidence: j['evidence'] as String?,
  );
}

@freezed
abstract class SuggestedSkill with _$SuggestedSkill {
  const factory SuggestedSkill({
    required String skillId,
    required String name,
  }) = _SuggestedSkill;
}

/// One reading of a resume: its progress and, when ready, the suggested fields.
@freezed
abstract class ResumeSuggestion with _$ResumeSuggestion {
  const ResumeSuggestion._();
  const factory ResumeSuggestion({
    required String id,
    @Default(ParseStatus.queued) ParseStatus status,
    String? errorCode,
    String? headline,
    String? linkedin,
    String? github,
    @Default([]) List<SuggestedEducation> education,
    @Default([]) List<SuggestedWork> work,
    @Default([]) List<SuggestedSkill> skills,
    @Default([]) List<String> unmatchedSkills,
  }) = _ResumeSuggestion;

  bool get isEmpty =>
      headline == null &&
      linkedin == null &&
      github == null &&
      education.isEmpty &&
      work.isEmpty &&
      skills.isEmpty;

  static ResumeSuggestion fromRow(Map<String, dynamic> r) {
    final s = (r['suggested'] as Map?)?.cast<String, dynamic>() ?? const {};
    final links = (s['links'] as Map?)?.cast<String, dynamic>() ?? const {};
    List<Map<String, dynamic>> list(String k) =>
        ((s[k] as List?) ?? const []).whereType<Map>().map((e) {
          return e.cast<String, dynamic>();
        }).toList();
    return ResumeSuggestion(
      id: r['id'] as String,
      status: ParseStatus.fromDb(r['parse_status'] as String?),
      errorCode: r['error_code'] as String?,
      headline: s['headline'] as String?,
      linkedin: links['linkedin'] as String?,
      github: links['github'] as String?,
      education: list('education').map(SuggestedEducation.fromJson).toList(),
      work: list('work').map(SuggestedWork.fromJson).toList(),
      skills: list('skills')
          .map(
            (e) => SuggestedSkill(
              skillId: (e['skill_id'] as String?) ?? '',
              name: (e['name'] as String?) ?? '',
            ),
          )
          .where((e) => e.skillId.isNotEmpty)
          .toList(),
      unmatchedSkills: ((s['unmatched_skills'] as List?) ?? const [])
          .whereType<String>()
          .toList(),
    );
  }
}

enum ResumePhase { idle, uploading, reading, review, applying, done, failed }

@freezed
abstract class ResumeState with _$ResumeState {
  const factory ResumeState({
    @Default(ResumePhase.idle) ResumePhase phase,
    ResumeSuggestion? suggestion,
    @Default({}) Set<String> selected,
    ResumeFailure? failure,
    @Default(0) int appliedCount,
  }) = _ResumeState;
}
