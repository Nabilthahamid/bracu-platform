import '../../../l10n/app_localizations.dart';
import '../models/meeting_models.dart';

String meetingStatusText(AppLocalizations l, MeetingStatus s) => switch (s) {
  MeetingStatus.requested => l.mtStatusRequested,
  MeetingStatus.scheduled => l.mtStatusScheduled,
  MeetingStatus.completed => l.mtStatusCompleted,
  MeetingStatus.cancelled => l.mtStatusCancelled,
  MeetingStatus.declined => l.mtStatusDeclined,
};

String meetingKindText(AppLocalizations l, MeetingKind k) => switch (k) {
  MeetingKind.officeHour => l.mtKindOfficeHour,
  MeetingKind.mockInterview => l.mtKindMock,
  MeetingKind.other => l.mtKindOther,
};

String meetingIssueText(AppLocalizations l, MeetingIssue i) => switch (i) {
  MeetingIssue.candidate => l.mtIssueCandidate,
  MeetingIssue.topic => l.mtIssueTopic,
  MeetingIssue.message => l.mtIssueMessage,
  MeetingIssue.time => l.mtIssueTime,
  MeetingIssue.tooManyTimes => l.mtIssueTooMany,
};
