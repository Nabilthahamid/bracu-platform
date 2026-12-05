import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../models/field_visibility.dart';
import 'profile_error_text.dart';

/// "Who can see this field": public, members only, or hidden.
class VisibilityPicker extends StatelessWidget {
  const VisibilityPicker({
    super.key,
    required this.field,
    required this.value,
    required this.onChanged,
  });

  final String field;
  final FieldLevel value;
  final ValueChanged<FieldLevel> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return DropdownButton<FieldLevel>(
      key: Key('visibility-$field'),
      value: value,
      isDense: true,
      underline: const SizedBox.shrink(),
      onChanged: (v) {
        if (v != null) onChanged(v);
      },
      items: [
        for (final v in FieldLevel.values)
          DropdownMenuItem(value: v, child: Text(fieldLevelText(l, v))),
      ],
    );
  }
}
