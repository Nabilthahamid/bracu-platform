import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/languages_controller.dart';
import '../models/language_skill.dart';
import 'form_actions.dart';
import 'profile_error_text.dart';
import 'section_list_scaffold.dart';
import 'section_scaffold.dart';

/// Section 8: languages, with read, write and speak levels.
class LanguagesEditScreen extends StatelessWidget {
  const LanguagesEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SectionListScaffold<LanguageSkill>(
      title: l.pfSecLanguages,
      provider: languagesControllerProvider,
      itemTitle: (x) => x.name ?? '',
      itemSubtitle: (x) =>
          '${l.pfLangRead}: ${languageLevelText(l, x.read)} · ${l.pfLangWrite}: ${languageLevelText(l, x.write)} · ${l.pfLangSpeak}: ${languageLevelText(l, x.speak)}',
      openForm: (context, existing) =>
          showFormDialog(context, _LanguageForm(existing: existing)),
    );
  }
}

class _LanguageForm extends ConsumerStatefulWidget {
  const _LanguageForm({this.existing});
  final LanguageSkill? existing;

  @override
  ConsumerState<_LanguageForm> createState() => _LanguageFormState();
}

class _LanguageFormState extends ConsumerState<_LanguageForm> {
  late final _name = TextEditingController(text: widget.existing?.name);
  late LanguageLevel _read = widget.existing?.read ?? LanguageLevel.good;
  late LanguageLevel _write = widget.existing?.write ?? LanguageLevel.good;
  late LanguageLevel _speak = widget.existing?.speak ?? LanguageLevel.good;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final ok = await ref
        .read(languagesControllerProvider.notifier)
        .save(
          LanguageSkill(
            id: widget.existing?.id,
            name: _name.text,
            read: _read,
            write: _write,
            speak: _speak,
          ),
        );
    if (ok && mounted) context.pop();
  }

  Widget _level(
    String keyName,
    String label,
    LanguageLevel value,
    ValueChanged<LanguageLevel> onChanged,
  ) {
    final l = AppLocalizations.of(context);
    return Row(
      children: [
        Expanded(child: Text(label)),
        DropdownButton<LanguageLevel>(
          key: Key(keyName),
          value: value,
          items: [
            for (final v in LanguageLevel.values)
              DropdownMenuItem(value: v, child: Text(languageLevelText(l, v))),
          ],
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(languagesControllerProvider);
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionMessages(fieldError: state.fieldError, failure: state.failure),
          const SizedBox(height: 12),
          TextField(
            key: const Key('langName'),
            controller: _name,
            decoration: InputDecoration(labelText: l.pfLangName),
          ),
          const SizedBox(height: 12),
          _level('langRead', l.pfLangRead, _read, (v) => setState(() => _read = v)),
          _level('langWrite', l.pfLangWrite, _write, (v) => setState(() => _write = v)),
          _level('langSpeak', l.pfLangSpeak, _speak, (v) => setState(() => _speak = v)),
          const SizedBox(height: 8),
          FormActions(onSave: _save, saving: state.saving),
        ],
      ),
    );
  }
}
