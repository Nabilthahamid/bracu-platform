import '../../../l10n/app_localizations.dart';
import '../models/opportunity.dart';
import '../models/opportunity_error.dart';

/// Turns an [OpportunityError] into text in the person's language.
String opportunityErrorText(AppLocalizations l, OpportunityError e) => switch (e) {
  NotAllowed() => l.opErrNotAllowed,
  LimitReached() => l.opErrLimit,
  NotFound() => l.opErrNotFound,
  Network() => l.opErrNetwork,
  Unknown() => l.opErrUnknown,
  Invalid(reason: 'link') => l.opErrLink,
  Invalid(reason: 'email') => l.opErrEmail,
  Invalid(reason: 'contact') => l.opIssueContact,
  Invalid(reason: 'candidate') => l.opErrCandidate,
  Invalid(reason: 'resume') => l.opErrResume,
  Invalid(reason: 'duplicate') => l.opErrDuplicate,
  Invalid(reason: 'transition') => l.opErrTransition,
  Invalid(reason: 'reason') => l.opErrReason,
  Invalid(reason: 'has_referral') => l.opErrHasReferral,
  Invalid(reason: 'pattern') => l.scamErrPattern,
  Invalid(reason: 'time') => l.mtErrTime,
  Invalid(reason: 'overlap') => l.mtErrOverlap,
  Invalid(reason: 'already_reported') => l.opErrAlreadyReported,
  Invalid() => l.opErrInvalid,
};

String opportunityTypeText(AppLocalizations l, OpportunityType t) => switch (t) {
  OpportunityType.job => l.opTypeJob,
  OpportunityType.internship => l.opTypeInternship,
  OpportunityType.scholarship => l.opTypeScholarship,
  OpportunityType.fellowship => l.opTypeFellowship,
  OpportunityType.hackathon => l.opTypeHackathon,
};

String postStatusText(AppLocalizations l, PostStatus s) => switch (s) {
  PostStatus.pending => l.opStatusPending,
  PostStatus.approved => l.opStatusApproved,
  PostStatus.rejected => l.opStatusRejected,
  PostStatus.flagged => l.opStatusFlagged,
  PostStatus.removed => l.opStatusRemoved,
  PostStatus.closed => l.opStatusClosed,
};

String scamSignalText(AppLocalizations l, String s) => switch (s) {
  'upfront_fee' => l.opSignalFee,
  'chat_app_only' => l.opSignalChat,
  'unverified_company' => l.opSignalCompany,
  'sensitive_data' => l.opSignalSensitive,
  'pressure' => l.opSignalPressure,
  'too_good' => l.opSignalTooGood,
  _ => s,
};
