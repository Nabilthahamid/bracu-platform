import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/profile_controller.dart';

class EducationSection extends ConsumerWidget {
  const EducationSection({super.key});

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final l = AppLocalizations.of(context);
    final inst = TextEditingController();
    final degree = TextEditingController();
    final field = TextEditingController();
    final start = TextEditingController();
    final end = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.educationTitle),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                key: const Key('eduInstitution'),
                controller: inst,
                decoration: InputDecoration(labelText: l.institutionLabel),
              ),
              TextField(
                controller: degree,
                decoration: InputDecoration(labelText: l.degreeLabel),
              ),
              TextField(
                controller: field,
                decoration: InputDecoration(labelText: l.fieldLabel),
              ),
              TextField(
                key: const Key('eduStart'),
                controller: start,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: l.startYearLabel),
              ),
              TextField(
                key: const Key('eduEnd'),
                controller: end,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: l.endYearLabel),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancelButton),
          ),
          FilledButton(
            key: const Key('eduSave'),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.addButton),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref
          .read(profileControllerProvider.notifier)
          .addEducation(
            institution: inst.text,
            degree: degree.text,
            field: field.text,
            startYear: int.tryParse(start.text.trim()),
            endYear: int.tryParse(end.text.trim()),
          );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final items = ref.watch(
      profileControllerProvider.select((s) => s.education),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l.educationTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            TextButton.icon(
              key: const Key('addEducation'),
              onPressed: () => _add(context, ref),
              icon: const Icon(Icons.add),
              label: Text(l.addButton),
            ),
          ],
        ),
        if (items.isEmpty) Text(l.noneYet),
        for (final e in items)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(e.institution ?? ''),
            subtitle: Text(
              [
                e.degree,
                e.field,
                if (e.startYear != null) '${e.startYear}–${e.endYear ?? ''}',
              ].where((x) => x != null && x.isNotEmpty).join(' · '),
            ),
            trailing: IconButton(
              tooltip: l.deleteButton,
              icon: const Icon(Icons.delete_outline),
              onPressed: () => ref
                  .read(profileControllerProvider.notifier)
                  .deleteEducation(e.id),
            ),
          ),
      ],
    );
  }
}
