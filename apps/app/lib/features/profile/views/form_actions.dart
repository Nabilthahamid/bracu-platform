import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';

/// Cancel and Save at the bottom of a form.
class FormActions extends StatelessWidget {
  const FormActions({super.key, required this.onSave, this.saving = false});

  final VoidCallback onSave;
  final bool saving;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          key: const Key('formCancel'),
          onPressed: () => Navigator.maybePop(context),
          child: Text(l.cancelButton),
        ),
        const SizedBox(width: 8),
        FilledButton(
          key: const Key('formSave'),
          onPressed: saving ? null : onSave,
          child: Text(l.saveButton),
        ),
      ],
    );
  }
}

/// Parses a whole number from a text field; null when empty or not a number.
int? parseInt(String text) => int.tryParse(text.trim());
