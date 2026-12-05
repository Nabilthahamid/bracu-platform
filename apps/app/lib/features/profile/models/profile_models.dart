import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/errors.dart';

part 'profile_models.freezed.dart';

enum ProfileVisibility {
  public('public'),
  bracuOnly('bracu_only'),
  private('private');

  const ProfileVisibility(this.db);
  final String db;

  static ProfileVisibility fromDb(String? v) => ProfileVisibility.values
      .firstWhere((e) => e.db == v, orElse: () => ProfileVisibility.bracuOnly);
}

@freezed
abstract class Profile with _$Profile {
  const factory Profile({
    required String userId,
    String? headline,
    String? bio,
    int? batchYear,
    String? currentCity,
    String? currentCountry,
    String? linkedinUrl,
    String? githubUrl,
    @Default(ProfileVisibility.bracuOnly) ProfileVisibility visibility,
    @Default(false) bool isAlumni,
  }) = _Profile;

  static Profile fromRow(Map<String, dynamic> r) => Profile(
    userId: r['user_id'] as String,
    headline: r['headline'] as String?,
    bio: r['bio'] as String?,
    batchYear: r['batch_year'] as int?,
    currentCity: r['current_city'] as String?,
    currentCountry: r['current_country'] as String?,
    linkedinUrl: r['linkedin_url'] as String?,
    githubUrl: r['github_url'] as String?,
    visibility: ProfileVisibility.fromDb(r['visibility'] as String?),
    isAlumni: (r['is_alumni'] as bool?) ?? false,
  );
}

@freezed
abstract class EducationEntry with _$EducationEntry {
  const factory EducationEntry({
    required String id,
    String? institution,
    String? degree,
    String? field,
    int? startYear,
    int? endYear,
  }) = _EducationEntry;

  static EducationEntry fromRow(Map<String, dynamic> r) => EducationEntry(
    id: r['id'] as String,
    institution: r['institution'] as String?,
    degree: r['degree'] as String?,
    field: r['field'] as String?,
    startYear: r['start_year'] as int?,
    endYear: r['end_year'] as int?,
  );
}

@freezed
abstract class WorkEntry with _$WorkEntry {
  const factory WorkEntry({
    required String id,
    String? title,
    String? companyName,
    @Default(false) bool isCurrent,
    String? description,
  }) = _WorkEntry;

  static WorkEntry fromRow(Map<String, dynamic> r) => WorkEntry(
    id: r['id'] as String,
    title: r['title'] as String?,
    companyName: (r['companies'] as Map<String, dynamic>?)?['name'] as String?,
    isCurrent: (r['is_current'] as bool?) ?? false,
    description: r['description'] as String?,
  );
}

@freezed
abstract class Skill with _$Skill {
  const factory Skill({required String id, required String name}) = _Skill;
  static Skill fromRow(Map<String, dynamic> r) =>
      Skill(id: r['id'] as String, name: r['name'] as String);
}

@freezed
abstract class UserSkill with _$UserSkill {
  const factory UserSkill({required Skill skill, int? level}) = _UserSkill;
}

/// Why a profile form value was refused before sending.
enum ProfileFieldError {
  headlineTooLong,
  bioTooLong,
  urlInvalid,
  yearInvalid,
  yearOrder,
  required,
}

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(true) bool loading,
    @Default(false) bool saving,
    @Default(false) bool saved,
    Profile? profile,
    @Default([]) List<EducationEntry> education,
    @Default([]) List<WorkEntry> work,
    @Default([]) List<UserSkill> skills,
    @Default([]) List<Skill> catalog,
    DataFailure? failure,
    ProfileFieldError? fieldError,
  }) = _ProfileState;
}
