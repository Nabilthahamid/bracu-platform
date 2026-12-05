import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import '../locale/locale_controller.dart';

class LanguageSwitch extends ConsumerWidget {
  const LanguageSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final current = ref.watch(localeProvider).languageCode;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l10n.languageLabel),
        const SizedBox(width: 8),
        SegmentedButton<String>(
          segments: [
            ButtonSegment(value: 'en', label: Text(l10n.languageEnglish)),
            ButtonSegment(value: 'bn', label: Text(l10n.languageBangla)),
          ],
          selected: {current},
          onSelectionChanged: (s) =>
              ref.read(localeProvider.notifier).setLanguage(s.first),
        ),
      ],
    );
  }
}
