import 'package:freezed_annotation/freezed_annotation.dart';

import '../../opportunities/models/opportunity_error.dart';

part 'offer_settings.freezed.dart';

/// What an alumnus is willing to be asked for. One row per person in `alumni_open_to`.
@freezed
abstract class OfferSettings with _$OfferSettings {
  const factory OfferSettings({
    @Default(false) bool mentoring,
    @Default(false) bool referrals,
    @Default(false) bool talks,
    @Default(false) bool officeHours,
    @Default(false) bool resumeReview,
    @Default(3) int maxMentees,
  }) = _OfferSettings;

  /// Parses the row; no row yet means everything is off.
  static OfferSettings fromRow(Map<String, dynamic>? r) => r == null
      ? const OfferSettings()
      : OfferSettings(
          mentoring: r['mentoring'] as bool? ?? false,
          referrals: r['referrals'] as bool? ?? false,
          talks: r['talks'] as bool? ?? false,
          officeHours: r['office_hours'] as bool? ?? false,
          resumeReview: r['resume_review'] as bool? ?? false,
          maxMentees: (r['max_mentees'] as num?)?.toInt() ?? 3,
        );

  static Map<String, dynamic> toRow(OfferSettings s) => {
    'mentoring': s.mentoring,
    'referrals': s.referrals,
    'talks': s.talks,
    'office_hours': s.officeHours,
    'resume_review': s.resumeReview,
    'max_mentees': s.maxMentees,
  };
}

@freezed
abstract class OfferState with _$OfferState {
  const factory OfferState({
    @Default(true) bool loading,
    @Default(false) bool saving,
    @Default(false) bool saved,
    @Default(OfferSettings()) OfferSettings settings,
    OpportunityError? error,
  }) = _OfferState;
}
