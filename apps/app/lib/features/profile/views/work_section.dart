import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/profile_controller.dart';

class WorkSection extends ConsumerWidget {
  const WorkSection({super.key});

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final l = AppLocalizations.of(context);
    final title = TextEditingController();
    final company = TextEditingController();
    final desc = TextEditingController();
    var current = false;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text(l.workTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  key: const Key('workTitleField'),
                  controller: title,
                  decoration: InputDecoration(labelText: l.jobTitleLabel),
                ),
                TextField(
                  key: const Key('workCompanyField'),
                  controller: company,
                  decoration: InputDecoration(labelText: l.companyLabel),
                ),
                TextField(
                  controller: desc,
                  maxLines: 3,
                  decoration: InputDecoration(labelText: l.descriptionLabel),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: current,
                  title: Text(l.currentJobLabel),
                  onChanged: (v) => setLocal(() => current = v ?? false),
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
              key: const Key('workSave'),
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l.addButton),
            ),
          ],
        ),
      ),
    );
    if (ok == true) {
      await ref
          .read(profileControllerProvider.notifier)
          .addWork(
            title: title.text,
            companyName: company.text,
            isCurrent: current,
            description: desc.text,
          );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final items = ref.watch(profileControllerProvider.select((s) => s.work));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l.workTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            TextButton.icon(
              key: const Key('addWork'),
              onPressed: () => _add(context, ref),
              icon: const Icon(Icons.add),
              label: Text(l.addButton),
            ),
          ],
        ),
        if (items.isEmpty) Text(l.noneYet),
        for (final w in items)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(w.title ?? ''),
            subtitle: Text(w.companyName ?? ''),
            trailing: IconButton(
              tooltip: l.deleteButton,
              icon: const Icon(Icons.delete_outline),
              onPressed: () =>
                  ref.read(profileControllerProvider.notifier).deleteWork(w.id),
            ),
          ),
      ],
    );
  }
}
