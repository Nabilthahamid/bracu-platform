import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/errors.dart';

part 'verification_models.freezed.dart';

enum ClaimFailure {
  invalidToken,
  differentEmail,
  notActive,
  empty,
  network,
  unknown,
}

@freezed
abstract class VerificationRecord with _$VerificationRecord {
  const factory VerificationRecord({
    required String id,
    required String method,
    required String status,
    DateTime? createdAt,
  }) = _VerificationRecord;

  static VerificationRecord fromRow(Map<String, dynamic> r) =>
      VerificationRecord(
        id: r['id'] as String,
        method: r['method'] as String,
        status: (r['status'] as String?) ?? 'pending',
        createdAt: DateTime.tryParse((r['created_at'] as String?) ?? ''),
      );
}

@freezed
abstract class VerificationState with _$VerificationState {
  const factory VerificationState({
    @Default(true) bool loading,
    @Default(false) bool claiming,
    @Default(false) bool claimed,
    @Default([]) List<VerificationRecord> records,
    ClaimFailure? claimFailure,
    DataFailure? failure,
  }) = _VerificationState;
}
