import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile.freezed.dart';

/// Who can see the whole profile. Per-field settings (see FieldVisibility) are on top of it.
enum ProfileVisibility {
  public('public'),
  bracuOnly('bracu_only'),
  private('private');

  const ProfileVisibility(this.db);
  final String db;

  static ProfileVisibility fromDb(String? v) => ProfileVisibility.values
      .firstWhere((e) => e.db == v, orElse: () => ProfileVisibility.bracuOnly);
}

/// The values for "open to" (the database allows exactly these four).
const openToOptions = ['mentoring', 'referrals', 'hiring', 'internships'];

DateTime? _date(Object? v) => v == null ? null : DateTime.tryParse('$v');

/// One row of `profiles` (plus the person's name from `users`). Used for the owner's own
/// profile and, with hidden fields already removed by the server, for another member's.
@freezed
abstract class Profile with _$Profile {
  const factory Profile({
    required String userId,
    String? fullName,
    String? headline,
    String? bio,
    int? batchYear,
    String? currentCity,
    String? currentCountry,
    String? linkedinUrl,
    String? githubUrl,
    String? portfolioUrl,
    String? contactEmail,
    String? phone,
    DateTime? dateOfBirth,
    String? gender,
    String? nationality,
    String? religion,
    String? bloodGroup,
    String? objective,
    @Default([]) List<String> openTo,
    String? avatarFileId,
    String? cvFileId,
    @Default(ProfileVisibility.bracuOnly) ProfileVisibility visibility,
    @Default(false) bool isAlumni,
  }) = _Profile;

  static Profile fromRow(Map<String, dynamic> r, {String? fullName}) => Profile(
    userId: r['user_id'] as String,
    fullName: fullName ?? r['full_name'] as String?,
    headline: r['headline'] as String?,
    bio: r['bio'] as String?,
    batchYear: (r['batch_year'] as num?)?.toInt(),
    currentCity: r['current_city'] as String?,
    currentCountry: r['current_country'] as String?,
    linkedinUrl: r['linkedin_url'] as String?,
    githubUrl: r['github_url'] as String?,
    portfolioUrl: r['portfolio_url'] as String?,
    contactEmail: r['contact_email'] as String?,
    phone: r['phone'] as String?,
    dateOfBirth: _date(r['date_of_birth']),
    gender: r['gender'] as String?,
    nationality: r['nationality'] as String?,
    religion: r['religion'] as String?,
    bloodGroup: r['blood_group'] as String?,
    objective: r['objective'] as String?,
    openTo: ((r['open_to'] as List?) ?? const []).whereType<String>().toList(),
    avatarFileId: r['avatar_file_id'] as String?,
    cvFileId: r['cv_file_id'] as String?,
    visibility: ProfileVisibility.fromDb(r['visibility'] as String?),
    isAlumni: (r['is_alumni'] as bool?) ?? false,
  );
}
