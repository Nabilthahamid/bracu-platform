import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/business_controllers.dart';
import '../models/business_models.dart';
import 'business_card.dart';
import 'business_text.dart';
import '../../../core/widgets/interactive_widgets.dart';

/// The owner's listings: status, reject reason, edit, hide or show, delete.
class MyBusinessesScreen extends ConsumerStatefulWidget {
  const MyBusinessesScreen({super.key});

  @override
  ConsumerState<MyBusinessesScreen> createState() => _MyBusinessesScreenState();
}

class _MyBusinessesScreenState extends ConsumerState<MyBusinessesScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(myBusinessesControllerProvider.notifier).load(),
    );
  }

  Future<void> _confirmDelete(BusinessListing b) async {
    final l = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.bizDeleteConfirm),
        content: Text(b.name),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.bizCancel),
          ),
          FilledButton(
            key: const Key('bizDeleteConfirm'),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l.bizDelete),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(myBusinessesControllerProvider.notifier).delete(b.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(myBusinessesControllerProvider);
    final c = ref.read(myBusinessesControllerProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.bizMine),
        leading: BackButton(onPressed: () => context.go('/business')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('bizAdd'),
        onPressed: () => context.go('/business/new'),
        icon: const Icon(Icons.add_business_outlined),
        label: Text(l.bizAdd),
      ),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 96),
              child: PageBody(
                maxWidth: 760,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 8),
                    if (state.error != null)
                      Text(
                        businessErrorText(l, state.error!),
                        key: const Key('bizError'),
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    if (state.items.isEmpty)
                      EmptyState(key: const Key('bizEmpty'), icon: Icons.inbox_outlined, title: l.bizMineEmpty),
                    for (final b in state.items)
                      Card(
                        key: Key('bizMine-${b.id}'),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  BusinessLogo(
                                    name: b.name,
                                    logoKey: b.logoKey,
                                    size: 48,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          b.name,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w700,
                                              ),
                                        ),
                                        Text(b.categoryName),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 6, runSpacing: 6,
                                children: [
                                  Chip(
                                    key: Key('bizStatus-${b.id}'),
                                    label: Text(
                                      businessStatusText(l, b.status),
                                    ),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  if (b.isHidden)
                                    Chip(
                                      key: Key('bizHidden-${b.id}'),
                                      label: Text(l.bizStatusHidden),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                  Chip(
                                    label: Text(l.bizVisits(b.clickCount)),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                ],
                              ),
                              if ((b.rejectReason ?? '').isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Text(
                                    l.bizRejectedWhy(b.rejectReason!),
                                    key: Key('bizReason-${b.id}'),
                                  ),
                                ),
                              const SizedBox(height: 4),
                              Wrap(
                                spacing: 4, runSpacing: 4,
                                children: [
                                  TextButton.icon(
                                    key: Key('bizEditBtn-${b.id}'),
                                    icon: const Icon(Icons.edit_outlined),
                                    label: Text(l.bizEdit),
                                    onPressed: () =>
                                        context.go('/business/edit', extra: b),
                                  ),
                                  const SizedBox(height: 12),
                                  TextButton.icon(
                                    key: Key('bizHideBtn-${b.id}'),
                                    icon: Icon(
                                      b.isHidden
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                    ),
                                    label: Text(
                                      b.isHidden ? l.bizUnhide : l.bizHide,
                                    ),
                                    onPressed: state.busyId == b.id
                                        ? null
                                        : () => c.setHidden(b.id, !b.isHidden),
                                  ),
                                  const SizedBox(height: 12),
                                  TextButton.icon(
                                    key: Key('bizDeleteBtn-${b.id}'),
                                    icon: const Icon(Icons.delete_outline),
                                    label: Text(l.bizDelete),
                                    onPressed: state.busyId == b.id
                                        ? null
                                        : () => _confirmDelete(b),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
    );
  }
}
