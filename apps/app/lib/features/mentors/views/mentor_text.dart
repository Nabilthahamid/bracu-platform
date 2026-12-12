import '../../../l10n/app_localizations.dart';
import '../../opportunities/models/opportunity_error.dart';
import '../../opportunities/views/opportunity_text.dart';
import '../models/mentor_models.dart';

/// Turns a server error into a sentence, with mentor-specific wording where it differs.
String mentorErrorText(AppLocalizations l, OpportunityError e) => switch (e) {
  LimitReached() => l.mnErrLimit,
  Invalid(reason: 'mentor_full') => l.mnErrFull,
  Invalid(reason: 'duplicate') => l.mnErrDuplicate,
  Invalid(reason: 'candidate') => l.mnErrCandidate,
  Invalid(reason: 'text') => l.mnErrGoalText,
  Invalid(reason: 'date') => l.mnErrGoalDate,
  _ => opportunityErrorText(l, e),
};

String goalTypeText(AppLocalizations l, GoalType t) => switch (t) {
  GoalType.msAbroad => l.mnTypeMsAbroad,
  GoalType.softwareJob => l.mnTypeSoftwareJob,
  GoalType.research => l.mnTypeResearch,
  GoalType.fintech => l.mnTypeFintech,
  GoalType.startup => l.mnTypeStartup,
  GoalType.other => l.mnTypeOther,
};

String matchStatusText(AppLocalizations l, MatchStatus s) => switch (s) {
  MatchStatus.requested => l.mnStatusRequested,
  MatchStatus.accepted => l.mnStatusAccepted,
  MatchStatus.declined => l.mnStatusDeclined,
  MatchStatus.cancelled => l.mnStatusCancelled,
  MatchStatus.ended => l.mnStatusEnded,
};
