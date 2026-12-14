import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/business_controllers.dart';
import 'business_card.dart';
import 'business_text.dart';
import '../../../core/widgets/interactive_widgets.dart';

/// Cards for one category (or `all`), with search and a city filter.
class BusinessCategoryScreen extends ConsumerStatefulWidget {
  const BusinessCategoryScreen({super.key, required this.categoryId});
  final String categoryId;

  @override
  ConsumerState<BusinessCategoryScreen> createState() =>
      _BusinessCategoryScreenState();
}

class _BusinessCategoryScreenState
    extends ConsumerState<BusinessCategoryScreen> {
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(categoryListControllerProvider.notifier).load();
      ref
          .read(businessListControllerProvider(widget.categoryId).notifier)
          .load();
    });
  }

  @override
  void didUpdateWidget(BusinessCategoryScreen old) {
    super.didUpdateWidget(old);
    if (old.categoryId != widget.categoryId) {
      Future.microtask(
        () => ref
            .read(businessListControllerProvider(widget.categoryId).notifier)
            .load(),
      );
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _later(void Function() run) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), run);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final provider = businessListControllerProvider(widget.categoryId);
    final state = ref.watch(provider);
    final c = ref.read(provider.notifier);
    final cats = ref.watch(categoryListControllerProvider).categories;
    final name = widget.categoryId == 'all'
        ? l.bizAllListings
        : cats
              .where((x) => x.id == widget.categoryId)
              .map((x) => x.name)
              .firstOrNull;
    return Scaffold(
      appBar: AppBar(
        title: Text(name ?? l.bizTitle),
        leading: BackButton(onPressed: () => context.go('/business')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 32),
        child: PageBody(
          maxWidth: 1000,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextField(
                      key: const Key('bizSearch'),
                      onChanged: (v) => _later(() => c.setQuery(v)),
                      onSubmitted: c.setQuery,
                      decoration: InputDecoration(
                        hintText: l.bizSearch,
                        prefixIcon: const Icon(Icons.search),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      key: const Key('bizCity'),
                      onChanged: (v) => _later(() => c.setCity(v)),
                      onSubmitted: c.setCity,
                      decoration: InputDecoration(
                        hintText: l.bizCityFilter,
                        prefixIcon: const Icon(Icons.place_outlined),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (state.error != null)
                Text(
                  businessErrorText(l, state.error!),
                  key: const Key('bizError'),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              if (state.loading && state.items.isEmpty)
                const Center(child: CircularProgressIndicator())
              else if (state.items.isEmpty && state.error == null)
                EmptyState(key: const Key('bizEmpty'), icon: Icons.inbox_outlined, title: l.bizEmpty)
              else ...[
                BusinessCardGrid(items: state.items),
                if (state.hasMore)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Center(
                      child: OutlinedButton(
                        key: const Key('bizMore'),
                        onPressed: state.loadingMore ? null : c.loadMore,
                        child: Text(l.bizMore),
                      ),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
