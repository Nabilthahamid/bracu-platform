import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../notifications/views/notification_bell.dart';
import '../controllers/business_controllers.dart';
import 'business_card.dart';
import 'business_text.dart';

/// The shelf: category tiles, then the newest cards.
class BusinessHomeScreen extends ConsumerStatefulWidget {
  const BusinessHomeScreen({super.key});

  @override
  ConsumerState<BusinessHomeScreen> createState() => _BusinessHomeScreenState();
}

class _BusinessHomeScreenState extends ConsumerState<BusinessHomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(categoryListControllerProvider.notifier).load();
      ref.read(businessListControllerProvider('home').notifier).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cats = ref.watch(categoryListControllerProvider);
    final list = ref.watch(businessListControllerProvider('home'));
    final error = cats.error ?? list.error;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.bizTitle),
        leading: BackButton(onPressed: () => context.go('/account')),
        actions: [
          const NotificationBell(),
          IconButton(
            key: const Key('bizMineBtn'),
            tooltip: l.bizMine,
            icon: const Icon(Icons.storefront_outlined),
            onPressed: () => context.go('/business/mine'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('bizAdd'),
        onPressed: () => context.go('/business/new'),
        icon: const Icon(Icons.add_business_outlined),
        label: Text(l.bizAdd),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 96),
        child: PageBody(
          maxWidth: 1000,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Text(l.bizNotVerified, key: const Key('bizHomeNotice')),
              const SizedBox(height: 16),
              Text(
                l.bizCategories,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (cats.loading)
                const Center(child: CircularProgressIndicator())
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _Tile(
                      keyName: 'bizCat-all',
                      icon: Icons.apps,
                      label: l.bizAllListings,
                      onTap: () => context.go('/business/category/all'),
                    ),
                    for (final c in cats.categories)
                      _Tile(
                        keyName: 'bizCat-${c.id}',
                        icon: Icons.storefront_outlined,
                        label: c.name,
                        onTap: () => context.go('/business/category/${c.id}'),
                      ),
                  ],
                ),
              const SizedBox(height: 20),
              Text(
                l.bizNewListings,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (error != null)
                Text(
                  businessErrorText(l, error),
                  key: const Key('bizError'),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              if (list.loading)
                const Center(child: CircularProgressIndicator())
              else if (list.items.isEmpty && error == null)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(l.bizEmpty, key: const Key('bizEmpty')),
                )
              else
                BusinessCardGrid(items: list.items.take(6).toList()),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.keyName,
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final String keyName;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return HoverLift(
      child: SizedBox(
        width: 160,
        child: Card(
          key: Key(keyName),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  IconBadge(icon),
                  const SizedBox(height: 8),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
