import 'package:freezed_annotation/freezed_annotation.dart';

import 'education.dart';
import 'employment.dart';
import 'field_visibility.dart';
import 'language_skill.dart';
import 'profile.dart';
import 'project.dart';
import 'reference.dart';
import 'skill.dart';
import 'training.dart';

part 'profile_bundle.freezed.dart';

List<Map<String, dynamic>> _list(Object? v) =>
    ((v as List?) ?? const []).cast<Map<String, dynamic>>();

/// Everything on the profile screen, from one database call.
@freezed
abstract class ProfileBundle with _$ProfileBundle {
  const factory ProfileBundle({
    Profile? profile,
    @Default({}) Map<String, FieldLevel> visibility,
    @Default([]) List<Education> education,
    @Default([]) List<Employment> employment,
    @Default([]) List<Training> trainings,
    @Default([]) List<UserSkill> skills,
    @Default([]) List<LanguageSkill> languages,
    @Default([]) List<Project> projects,
    @Default([]) List<Reference> references,
    @Default(0) int score,
    @Default([]) List<String> missing,
  }) = _ProfileBundle;

  /// Parses the result of `get_my_profile_bundle()`.
  static ProfileBundle fromJson(Map<String, dynamic> j) {
    final p = j['profile'] as Map<String, dynamic>?;
    final c = (j['completeness'] as Map<String, dynamic>?) ?? const {};
    return ProfileBundle(
      profile: p == null
          ? null
          : Profile.fromRow(p, fullName: j['full_name'] as String?),
      visibility: {
        for (final e in ((j['visibility'] as Map?) ?? const {}).entries)
          e.key as String: FieldLevel.fromDb(e.value as String?),
      },
      education: _list(j['education']).map(Education.fromRow).toList(),
      employment: _list(j['employment']).map(Employment.fromRow).toList(),
      trainings: _list(j['trainings']).map(Training.fromRow).toList(),
      skills: _list(j['skills'])
          .map((r) => UserSkill(skill: Skill.fromRow(r), level: (r['level'] as num?)?.toInt()))
          .toList(),
      languages: _list(j['languages']).map(LanguageSkill.fromRow).toList(),
      projects: _list(j['projects']).map(Project.fromRow).toList(),
      references: _list(j['references']).map(Reference.fromRow).toList(),
      score: (c['score'] as num?)?.toInt() ?? 0,
      missing: ((c['missing'] as List?) ?? const []).whereType<String>().toList(),
    );
  }

  /// Parses `get_member_profile()` (another member: no references, hidden fields null).
  static ProfileBundle fromMemberJson(Map<String, dynamic> j) {
    final p = j['profile'] as Map<String, dynamic>?;
    return fromJson({...j, 'profile': p, 'full_name': p?['full_name']});
  }
}
