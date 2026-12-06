import 'package:freezed_annotation/freezed_annotation.dart';

import 'opportunity_error.dart';

part 'scam_pattern.freezed.dart';

/// The signals a keyword can belong to. (`unverified_company` is decided from the company,
/// not from words, so it has no keywords.)
const scamKeywordSignals = [
  'upfront_fee',
  'chat_app_only',
  'sensitive_data',
  'pressure',
  'too_good',
];

/// One staff-editable keyword rule: a case-insensitive regular expression for a signal.
@freezed
abstract class ScamPattern with _$ScamPattern {
  const factory ScamPattern({
    required String id,
    required String signal,
    required String pattern,
    @Default(true) bool isActive,
  }) = _ScamPattern;

  static ScamPattern fromRow(Map<String, dynamic> r) => ScamPattern(
    id: r['id'] as String,
    signal: r['signal'] as String,
    pattern: r['pattern'] as String,
    isActive: r['is_active'] as bool? ?? true,
  );
}

@freezed
abstract class ScamKeywordState with _$ScamKeywordState {
  const factory ScamKeywordState({
    @Default(true) bool loading,
    @Default([]) List<ScamPattern> items,
    OpportunityError? error,
  }) = _ScamKeywordState;
}
