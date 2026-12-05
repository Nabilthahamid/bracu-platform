import 'package:freezed_annotation/freezed_annotation.dart';

part 'placement.freezed.dart';

/// A row of the staff placement queue: an offer waiting for a placement, or a placement
/// waiting for verification. Only verified placements are ever counted.
@freezed
abstract class Placement with _$Placement {
  const factory Placement({
    String? referralId,
    String? placementId,
    String? studentName,
    String? opportunityTitle,
    String? organization,
    String? alumniName,
    @Default(false) bool isVerified,
    DateTime? createdAt,
  }) = _Placement;

  static Placement fromRow(Map<String, dynamic> r) => Placement(
    referralId: r['referral_id'] as String?,
    placementId: r['placement_id'] as String?,
    studentName: r['student_name'] as String?,
    opportunityTitle: r['opportunity_title'] as String?,
    organization: r['organization'] as String?,
    alumniName: r['alumni_name'] as String?,
    isVerified: (r['is_verified'] as bool?) ?? false,
    createdAt: r['created_at'] == null ? null : DateTime.tryParse('${r['created_at']}'),
  );
}
