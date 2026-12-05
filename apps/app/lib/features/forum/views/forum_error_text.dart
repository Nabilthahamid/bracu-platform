import '../../../l10n/app_localizations.dart';
import '../models/forum_error.dart';

/// Turns a [ForumError] into text in the person's language.
String forumErrorText(AppLocalizations l, ForumError e) => switch (e) {
  RateLimited() => l.forumErrRateLimited,
  NotAllowed() => l.forumErrNotAllowed,
  NotFound() => l.forumErrNotFound,
  Invalid(reason: 'already_reported') => l.forumErrAlreadyReported,
  Invalid() => l.forumErrInvalid,
  NetworkProblem() => l.forumErrNetwork,
  Unknown() => l.forumErrUnknown,
};
