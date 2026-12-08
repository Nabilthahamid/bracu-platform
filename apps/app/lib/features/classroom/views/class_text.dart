import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../models/class_error.dart';

/// Plain-language text for a [ClassError]. One place, so every screen says the same thing.
String classErrorText(AppLocalizations l, ClassError e) => switch (e) {
  ClassInvalidCode() => l.clsErrInvalidCode,
  ClassTooManyTries() => l.clsErrTooMany,
  ClassNotAllowed() => l.clsErrNotAllowed,
  ClassNotFound() => l.clsErrNotFound,
  ClassArchivedError() => l.clsErrArchived,
  ClassNetwork() => l.clsErrNetwork,
  ClassInvalid(:final field) => switch (field) {
    'link' => l.clsErrLink,
    'file' => l.clsErrFile,
    'already_requested' => l.clsErrAlreadyRequested,
    'reason' => l.clsErrReason,
    _ => l.clsErrInvalid,
  },
  ClassUnknown() => l.clsErrUnknown,
};

String roleLabel(AppLocalizations l, String role) => switch (role) {
  'teacher' => l.clsRoleTeacher,
  'ta' => l.clsRoleTa,
  _ => l.clsRoleStudent,
};

/// Asks "are you sure?". True only when the person taps Yes.
Future<bool> confirmDialog(
  BuildContext context, {
  required String title,
  String? body,
}) async {
  final l = AppLocalizations.of(context);
  final r = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(title),
      content: body == null ? null : Text(body),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c, false),
          child: Text(l.clsCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(c, true),
          child: Text(l.clsYes),
        ),
      ],
    ),
  );
  return r ?? false;
}

class ClassErrorLine extends StatelessWidget {
  const ClassErrorLine(this.error, {super.key});
  final ClassError? error;

  @override
  Widget build(BuildContext context) {
    final e = error;
    if (e == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        classErrorText(AppLocalizations.of(context), e),
        key: const Key('classError'),
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      ),
    );
  }
}
