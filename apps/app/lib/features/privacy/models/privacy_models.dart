import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/errors.dart';

part 'privacy_models.freezed.dart';

/// The separate consents named in the privacy notice.
enum ConsentPurpose {
  aiProcessing('ai_processing'),
  aiGrading('ai_grading'),
  admissionsSharing('admissions_sharing'),
  profileVisibility('profile_visibility'),
  analytics('analytics');

  const ConsentPurpose(this.db);
  final String db;
}

enum RequestKind {
  access('access'),
  correct('correct'),
  erase('erase'),
  withdrawConsent('withdraw_consent');

  const RequestKind(this.db);
  final String db;

  static RequestKind fromDb(String v) => RequestKind.values.firstWhere(
    (e) => e.db == v,
    orElse: () => RequestKind.access,
  );
}

/// ASSUMPTION: policy text version until OCSAR and a lawyer approve the notice.
const policyVersion = 'draft-0';

@freezed
abstract class DataRequest with _$DataRequest {
  const factory DataRequest({
    required String id,
    required RequestKind kind,
    required String status,
    DateTime? requestedAt,
  }) = _DataRequest;

  static DataRequest fromRow(Map<String, dynamic> r) => DataRequest(
    id: r['id'] as String,
    kind: RequestKind.fromDb(r['kind'] as String),
    status: (r['status'] as String?) ?? 'open',
    requestedAt: DateTime.tryParse((r['requested_at'] as String?) ?? ''),
  );
}

@freezed
abstract class PrivacyState with _$PrivacyState {
  const factory PrivacyState({
    @Default(true) bool loading,
    @Default({}) Map<ConsentPurpose, bool> consents,
    @Default([]) List<DataRequest> requests,
    @Default(false) bool requestSent,
    DataFailure? failure,
  }) = _PrivacyState;
}
