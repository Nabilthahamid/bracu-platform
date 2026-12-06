import '../../../l10n/app_localizations.dart';
import '../models/business_error.dart';
import '../models/business_models.dart';

String businessErrorText(AppLocalizations l, BusinessError e) => switch (e) {
  BusinessNotAllowed() => l.bizErrNotAllowed,
  BusinessNotFound() => l.bizErrNotFound,
  BusinessLimitReached() => l.bizErrLimit,
  BusinessNetwork() => l.bizErrNetwork,
  BusinessUnknown() => l.bizErrUnknown,
  BusinessInvalid(:final field) => switch (field) {
    'link' => l.bizIssueLink,
    'logo' => l.bizErrLogo,
    'name' => l.bizIssueName,
    'short_description' => l.bizIssueShort,
    'details' => l.bizIssueDetails,
    'city' => l.bizIssueCity,
    'email' => l.bizIssueEmail,
    'phone' => l.bizIssuePhone,
    'contact' => l.bizIssueContact,
    'category' => l.bizIssueCategory,
    'duplicate' => l.bizErrDuplicate,
    'in_use' => l.bizErrInUse,
    'reason' => l.bizErrReason,
    _ => l.bizErrInvalid,
  },
};

String businessIssueText(AppLocalizations l, BusinessIssue i) => switch (i) {
  BusinessIssue.category => l.bizIssueCategory,
  BusinessIssue.name => l.bizIssueName,
  BusinessIssue.shortDescription => l.bizIssueShort,
  BusinessIssue.details => l.bizIssueDetails,
  BusinessIssue.link => l.bizIssueLink,
  BusinessIssue.city => l.bizIssueCity,
  BusinessIssue.email => l.bizIssueEmail,
  BusinessIssue.phone => l.bizIssuePhone,
  BusinessIssue.contact => l.bizIssueContact,
};

String businessStatusText(AppLocalizations l, BusinessStatus s) => switch (s) {
  BusinessStatus.pending => l.bizStatusPending,
  BusinessStatus.approved => l.bizStatusApproved,
  BusinessStatus.rejected => l.bizStatusRejected,
  BusinessStatus.flagged => l.bizStatusFlagged,
};

String businessReasonText(AppLocalizations l, BusinessReportReason r) =>
    switch (r) {
      BusinessReportReason.scam => l.bizReasonScam,
      BusinessReportReason.offensive => l.bizReasonOffensive,
      BusinessReportReason.wrongLink => l.bizReasonWrongLink,
      BusinessReportReason.notABusiness => l.bizReasonNotBusiness,
      BusinessReportReason.other => l.bizReasonOther,
    };

/// Report reasons arrive from the queue as the server's words.
String businessReasonDbText(AppLocalizations l, String db) {
  for (final r in BusinessReportReason.values) {
    if (r.db == db) return businessReasonText(l, r);
  }
  return db;
}
