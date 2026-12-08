import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../models/assignment_error.dart';

/// Plain-language text for an [AssignmentError]. One place, so every screen says the same thing.
String asgErrorText(AppLocalizations l, AssignmentError e) => switch (e) {
  AsgClosed() => l.asgErrClosed,
  AsgLateNotAllowed() => l.asgErrLate,
  AsgFileRejected() => l.asgErrFile,
  AsgAlreadySubmitted() => l.asgErrAlready,
  AsgNotAllowed() => l.clsErrNotAllowed,
  AsgNotFound() => l.clsErrNotFound,
  AsgArchived() => l.clsErrArchived,
  AsgNotOpen() => l.qzErrNotOpen,
  AsgAttemptsUsed() => l.qzErrAttempts,
  AsgInUse() => l.qzErrInUse,
  AsgNotPublished() => l.qzErrNotPublished,
  AsgWrongCode() => l.attErrCode,
  AsgAlreadyOpen() => l.attErrOpen,
  AsgAiDisabled() => l.aiErrDisabled,
  AsgConsentRequired() => l.aiErrConsent,
  AsgRateLimited() => l.aiErrLimit,
  AsgAlreadyRequested() => l.aiErrAlready,
  AsgNetwork() => l.clsErrNetwork,
  AsgUnknown() => l.clsErrUnknown,
  AsgInvalid(:final field) => switch (field) {
    'submission' => l.asgErrSubmission,
    'points' => l.asgErrPoints,
    'rubric' => l.asgErrRubric,
    'due' => l.asgErrDue,
    'title' => l.asgErrTitle,
    'max_points' => l.asgErrMax,
    'date' => l.asgErrDate,
    'duration' => l.asgErrDuration,
    'options' => l.qzErrOptions,
    'correct' => l.qzErrCorrect,
    'prompt' => l.qzErrPrompt,
    'window' => l.qzErrWindow,
    'items' => l.qzErrItems,
    'link' => l.qzErrLink,
    'minutes' => l.attErrMinutes,
    'code' => l.attErrCode,
    'topic' => l.aiErrTopic,
    'count' => l.aiErrCount,
    'question' => l.aiErrQuestion,
    _ => l.asgErrGeneric,
  },
};

class AsgErrorLine extends StatelessWidget {
  const AsgErrorLine(this.error, {super.key});
  final AssignmentError? error;

  @override
  Widget build(BuildContext context) {
    final e = error;
    if (e == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        asgErrorText(AppLocalizations.of(context), e),
        key: const Key('asgError'),
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      ),
    );
  }
}

String formatWhen(BuildContext context, DateTime t) =>
    DateFormat.yMMMd(Localizations.localeOf(context).toString()).add_jm().format(t);

String formatPoints(double v) => v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(2);

/// "2d 3h", "4h 10m", "9m". Negative durations are "0m".
String formatLeft(Duration d) {
  if (d.isNegative) return '0m';
  if (d.inDays > 0) return '${d.inDays}d ${d.inHours % 24}h';
  if (d.inHours > 0) return '${d.inHours}h ${d.inMinutes % 60}m';
  return '${d.inMinutes}m';
}

String statusLabel(AppLocalizations l, String s) => switch (s) {
  'missing' => l.asgStatusMissing,
  'late' => l.asgStatusLate,
  'returned' => l.asgStatusReturned,
  _ => l.asgStatusSubmitted,
};

/// Picks a date and then a time. Null when cancelled.
Future<DateTime?> pickDateTime(BuildContext context, DateTime? initial) async {
  final base = initial ?? DateTime.now().add(const Duration(days: 1));
  final d = await showDatePicker(
    context: context,
    initialDate: base,
    firstDate: DateTime.now().subtract(const Duration(days: 1)),
    lastDate: DateTime.now().add(const Duration(days: 730)),
  );
  if (d == null || !context.mounted) return null;
  final t = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(base));
  if (t == null) return null;
  return DateTime(d.year, d.month, d.day, t.hour, t.minute);
}
