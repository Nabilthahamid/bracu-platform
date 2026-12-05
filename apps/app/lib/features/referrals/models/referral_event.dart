import 'package:freezed_annotation/freezed_annotation.dart';

import 'referral_status.dart';

part 'referral_event.freezed.dart';

/// One row of referral_status_history, for the timeline.
@freezed
abstract class ReferralEvent with _$ReferralEvent {
  const factory ReferralEvent({
    ReferralStatus? from,
    required ReferralStatus to,
    DateTime? at,
    String? note,
    @Default(false) bool byMe,
  }) = _ReferralEvent;

  static ReferralEvent fromJson(Map<String, dynamic> j) => ReferralEvent(
    from: j['from'] == null ? null : ReferralStatus.fromDb(j['from'] as String?),
    to: ReferralStatus.fromDb(j['to'] as String?),
    at: j['at'] == null ? null : DateTime.tryParse('${j['at']}'),
    note: j['note'] as String?,
    byMe: (j['by_me'] as bool?) ?? false,
  );
}
