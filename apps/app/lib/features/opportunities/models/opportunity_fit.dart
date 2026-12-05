import 'package:freezed_annotation/freezed_annotation.dart';

part 'opportunity_fit.freezed.dart';

/// How well the signed-in student fits one opportunity. Rules only: skills, CGPA, degree.
@freezed
abstract class OpportunityFit with _$OpportunityFit {
  const factory OpportunityFit({
    @Default([]) List<String> haveSkills,
    @Default([]) List<String> missingSkills,
    /// null when the profile has no value to compare.
    bool? eligibilityOk,
    @Default(0) int score,
    @Default('') String reason,
  }) = _OpportunityFit;

  static OpportunityFit fromRow(Map<String, dynamic> r) => OpportunityFit(
    haveSkills: ((r['have_skills'] as List?) ?? const []).whereType<String>().toList(),
    missingSkills: ((r['missing_skills'] as List?) ?? const []).whereType<String>().toList(),
    eligibilityOk: r['eligibility_ok'] as bool?,
    score: (r['score'] as num?)?.toInt() ?? 0,
    reason: r['reason'] as String? ?? '',
  );
}
