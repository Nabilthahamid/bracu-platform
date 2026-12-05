import 'package:freezed_annotation/freezed_annotation.dart';

import 'referral_event.dart';
import 'referral_status.dart';

part 'referral_request.freezed.dart';

DateTime? _date(Object? v) => v == null ? null : DateTime.tryParse('$v');

List<ReferralEvent> _events(Object? v) => ((v as List?) ?? const [])
    .cast<Map<String, dynamic>>()
    .map(ReferralEvent.fromJson)
    .toList();

/// One referral request. The student's list fills [alumniName]; the alumnus's inbox fills
/// [studentName], [studentHeadline], [studentSummary] and (only while open) [resumeFileId].
@freezed
abstract class ReferralRequest with _$ReferralRequest {
  const factory ReferralRequest({
    required String id,
    required String opportunityId,
    String? opportunityTitle,
    String? organization,
    String? alumniName,
    String? studentName,
    String? studentHeadline,
    String? studentSummary,
    @Default(ReferralStatus.requested) ReferralStatus status,
    String? message,
    String? resumeFileId,
    DateTime? createdAt,
    DateTime? updatedAt,
    @Default([]) List<ReferralEvent> events,
  }) = _ReferralRequest;

  static ReferralRequest fromStudentRow(Map<String, dynamic> r) => ReferralRequest(
    id: r['id'] as String,
    opportunityId: r['opportunity_id'] as String,
    opportunityTitle: r['opportunity_title'] as String?,
    organization: r['organization'] as String?,
    alumniName: r['alumni_name'] as String?,
    status: ReferralStatus.fromDb(r['status'] as String?),
    message: r['message'] as String?,
    createdAt: _date(r['created_at']),
    updatedAt: _date(r['updated_at']),
    events: _events(r['events']),
  );

  static ReferralRequest fromInboxRow(Map<String, dynamic> r) => ReferralRequest(
    id: r['id'] as String,
    opportunityId: r['opportunity_id'] as String,
    opportunityTitle: r['opportunity_title'] as String?,
    studentName: r['student_name'] as String?,
    studentHeadline: r['student_headline'] as String?,
    studentSummary: r['student_summary'] as String?,
    status: ReferralStatus.fromDb(r['status'] as String?),
    message: r['message'] as String?,
    resumeFileId: r['resume_file_id'] as String?,
    createdAt: _date(r['created_at']),
    updatedAt: _date(r['updated_at']),
    events: _events(r['events']),
  );
}
