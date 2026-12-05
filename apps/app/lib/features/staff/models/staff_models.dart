import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/errors.dart';

part 'staff_models.freezed.dart';

@freezed
abstract class PendingVerification with _$PendingVerification {
  const factory PendingVerification({
    required String id,
    required String method,
    String? personName,
    String? personEmail,
    String? note,
    DateTime? createdAt,
  }) = _PendingVerification;

  static PendingVerification fromRow(Map<String, dynamic> r) {
    final u = r['users'] as Map<String, dynamic>?;
    return PendingVerification(
      id: r['id'] as String,
      method: r['method'] as String,
      personName: u?['full_name'] as String?,
      personEmail: u?['email'] as String?,
      note: r['note'] as String?,
      createdAt: DateTime.tryParse((r['created_at'] as String?) ?? ''),
    );
  }
}

@freezed
abstract class StaffState with _$StaffState {
  const factory StaffState({
    @Default(true) bool loading,
    @Default([]) List<PendingVerification> pending,
    @Default(false) bool reviewed,
    DataFailure? failure,
  }) = _StaffState;
}

bool hasStaffRole(Set<String> roles) =>
    roles.contains('ocsar_staff') || roles.contains('admin');
