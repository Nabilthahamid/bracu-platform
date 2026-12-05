import '../../../l10n/app_localizations.dart';
import '../models/referral_status.dart';

String referralStatusText(AppLocalizations l, ReferralStatus s) => switch (s) {
  ReferralStatus.requested => l.rfStatusRequested,
  ReferralStatus.referred => l.rfStatusReferred,
  ReferralStatus.interview => l.rfStatusInterview,
  ReferralStatus.outcomeOffer => l.rfStatusOffer,
  ReferralStatus.outcomeRejected => l.rfStatusRejected,
  ReferralStatus.withdrawn => l.rfStatusWithdrawn,
  ReferralStatus.declined => l.rfStatusDeclined,
};

/// The button label for moving a request to [s] (alumnus side).
String referralMoveText(AppLocalizations l, ReferralStatus s) => switch (s) {
  ReferralStatus.referred => l.rfMoveReferred,
  ReferralStatus.declined => l.rfMoveDeclined,
  ReferralStatus.interview => l.rfMoveInterview,
  ReferralStatus.outcomeOffer => l.rfMoveOffer,
  ReferralStatus.outcomeRejected => l.rfMoveRejected,
  ReferralStatus.withdrawn => l.rfWithdraw,
  ReferralStatus.requested => l.rfStatusRequested,
};
