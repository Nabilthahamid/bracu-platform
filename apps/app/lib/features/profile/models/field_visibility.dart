import 'package:freezed_annotation/freezed_annotation.dart';

part 'field_visibility.freezed.dart';

/// public: any signed-in member; members: active members; hidden: only you and staff.
/// (There is no page for people who are not signed in, so public and members look the
/// same today.)
enum FieldLevel {
  public('public'),
  members('members'),
  hidden('hidden');

  const FieldLevel(this.db);
  final String db;

  static FieldLevel fromDb(String? v) => FieldLevel.values.firstWhere(
    (e) => e.db == v,
    orElse: () => FieldLevel.members,
  );
}

/// The fields that have their own visibility setting.
const visibilityFields = [
  'date_of_birth',
  'gender',
  'nationality',
  'religion',
  'blood_group',
  'contact_email',
  'phone',
  'city',
  'country',
  'linkedin_url',
  'github_url',
  'portfolio_url',
];

@freezed
abstract class FieldVisibility with _$FieldVisibility {
  const factory FieldVisibility({
    required String field,
    @Default(FieldLevel.members) FieldLevel level,
  }) = _FieldVisibility;
}
