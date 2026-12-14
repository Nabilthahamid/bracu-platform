import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/section_list_controller.dart';
import '../models/profile_states.dart';
import 'section_scaffold.dart';

/// The shared screen for every list section: the items with Edit and Delete, an Add
/// button, and the saved/error messages. Each section supplies its own labels and form.
class SectionListScaffold<T> extends ConsumerStatefulWidget {
  const SectionListScaffold({
    super.key,
    required this.title,
    required this.provider,
    required this.itemTitle,
    required this.itemSubtitle,
    required this.openForm,
    this.itemBadge,
  });

  final String title;
  final NotifierProvider<SectionListController<T>, SectionListState<T>> provider;
  final String Function(T) itemTitle;
  final String? Function(T) itemSubtitle;

  /// Opens the add/edit form. [existing] is null when adding.
  final Future<void> Function(BuildContext context, T? existing) openForm;
  final Widget? Function(T)? itemBadge;

  @override
  ConsumerState<SectionListScaffold<T>> createState() =>
      _SectionListScaffoldState<T>();
}

class _SectionListScaffoldState<T> extends ConsumerState<SectionListScaffold<T>> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(widget.provider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(widget.provider);
    final c = ref.read(widget.provider.notifier);
    return SectionScaffold(
      title: widget.title,
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('addItem'),
        onPressed: () => widget.openForm(context, null),
        icon: const Icon(Icons.add),
        label: Text(l.pfAdd),
      ),
      children: [
        SectionMessages(
          saved: state.saved,
          failure: state.failure,
          fieldError: null,
        ),
        if (state.loading && state.items.isEmpty)
          const Center(child: CircularProgressIndicator())
        else if (state.items.isEmpty)
          Text(l.pfListEmpty, key: const Key('listEmpty'))
        else
          for (final item in state.items)
            Card(
              key: Key('item-${c.idOf(item)}'),
              child: ListTile(
                title: Text(widget.itemTitle(item)),
                subtitle: _subtitle(item),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      key: Key('edit-${c.idOf(item)}'),
                      tooltip: l.pfEdit,
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () => widget.openForm(context, item),
                    ),
                    IconButton(
                      key: Key('delete-${c.idOf(item)}'),
                      tooltip: l.pfDelete,
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => c.delete(c.idOf(item)!),
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }

  Widget? _subtitle(T item) {
    final sub = widget.itemSubtitle(item);
    final badge = widget.itemBadge?.call(item);
    if (sub == null && badge == null) return null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [?sub == null ? null : Text(sub), ?badge],
    );
  }
}

/// Opens a form in a dialog. The form pops the dialog itself when saving works.
Future<void> showFormDialog(BuildContext context, Widget form) =>
    showDialog<void>(
      context: context,
      builder: (_) => Dialog(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(padding: const EdgeInsets.all(16), child: form),
        ),
      ),
    );
