import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../opportunities/views/staff_gate.dart';
import '../controllers/business_controllers.dart';
import '../models/business_models.dart';
import 'business_text.dart';
import '../../../core/widgets/interactive_widgets.dart';

/// Staff: add, rename, reorder, disable or enable business categories. A category that has
/// listings can only be disabled (the server refuses a delete).
class CategoryAdminScreen extends ConsumerWidget {
  const CategoryAdminScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    return StaffGate(
      title: l.bizCatTitle,
      onStaff: (ref) =>
          ref.read(categoryAdminControllerProvider.notifier).load(),
      child: const _Body(),
    );
  }
}

class _Body extends ConsumerStatefulWidget {
  const _Body();

  @override
  ConsumerState<_Body> createState() => _BodyState();
}

class _BodyState extends ConsumerState<_Body> {
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _rename(BusinessCategory cat) async {
    final l = AppLocalizations.of(context);
    final field = TextEditingController(text: cat.name);
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.bizCatRename),
        content: TextField(
          key: const Key('bizCatRenameField'),
          controller: field,
          decoration: InputDecoration(labelText: l.bizCatName),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.bizCancel),
          ),
          FilledButton(
            key: const Key('bizCatRenameOk'),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l.bizCatRename),
          ),
        ],
      ),
    );
    final text = field.text;
    if (ok == true) {
      await ref
          .read(categoryAdminControllerProvider.notifier)
          .rename(cat.id, text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(categoryAdminControllerProvider);
    final c = ref.read(categoryAdminControllerProvider.notifier);
    if (state.loading && state.categories.isEmpty) {
      return const SkeletonList();
    }
    final cats = [...state.categories]
      ..sort((a, b) {
        final x = a.sortOrder.compareTo(b.sortOrder);
        return x != 0 ? x : a.name.compareTo(b.name);
      });
    return SingleChildScrollView(
      child: PageBody(
        maxWidth: 640,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const Key('bizCatNew'),
                    controller: _name,
                    decoration: InputDecoration(labelText: l.bizCatName),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  key: const Key('bizCatAddBtn'),
                  onPressed: () async {
                    final ok = await c.create(_name.text);
                    if (ok) _name.clear();
                  },
                  child: Text(l.bizCatAdd),
                ),
              ],
            ),
            if (state.error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  businessErrorText(l, state.error!),
                  key: const Key('bizError'),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            const SizedBox(height: 8),
            for (final cat in cats)
              Card(
                key: Key('bizCatRow-${cat.id}'),
                child: ListTile(
                  title: Text(cat.name),
                  subtitle: cat.isActive ? null : Text(l.bizCatDisabled),
                  trailing: Wrap(
                    children: [
                      IconButton(
                        key: Key('bizCatUp-${cat.id}'),
                        tooltip: l.bizCatUp,
                        icon: const Icon(Icons.arrow_upward),
                        onPressed: () => c.move(cat.id, -1),
                      ),
                      IconButton(
                        key: Key('bizCatDown-${cat.id}'),
                        tooltip: l.bizCatDown,
                        icon: const Icon(Icons.arrow_downward),
                        onPressed: () => c.move(cat.id, 1),
                      ),
                      IconButton(
                        key: Key('bizCatEdit-${cat.id}'),
                        tooltip: l.bizCatRename,
                        icon: const Icon(Icons.edit_outlined),
                        onPressed: () => _rename(cat),
                      ),
                      Switch(
                        key: Key('bizCatActive-${cat.id}'),
                        value: cat.isActive,
                        onChanged: (v) => c.setActive(cat.id, v),
                      ),
                      IconButton(
                        key: Key('bizCatDelete-${cat.id}'),
                        tooltip: l.bizCatDelete,
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => c.delete(cat.id),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
