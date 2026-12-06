import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';
import '../widgets/brand_widgets.dart';

/// The frame around every signed-in page: a side rail on wide screens, a bottom bar on phones.
/// It only navigates; it holds no data and calls no repository.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  static const _paths = [
    '/account',
    '/opportunities',
    '/forum',
    '/referrals/mine',
    '/profile',
  ];

  /// Which destination is lit for a path. Pages under Account (privacy, verify, staff) light Home.
  static int indexFor(String path) {
    if (path.startsWith('/opportunities')) return 1;
    if (path.startsWith('/forum')) return 2;
    if (path.startsWith('/referrals')) return 3;
    if (path.startsWith('/profile') || path.startsWith('/members')) return 4;
    return 0;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final index = indexFor(location);
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final items = [
      (Icons.space_dashboard_outlined, Icons.space_dashboard, l.navHome),
      (Icons.work_outline, Icons.work, l.navOpportunities),
      (Icons.forum_outlined, Icons.forum, l.navForum),
      (Icons.handshake_outlined, Icons.handshake, l.navReferrals),
      (Icons.person_outline, Icons.person, l.navProfile),
    ];
    void go(int i) => context.go(_paths[i]);

    if (!wide) {
      return Scaffold(
        body: child,
        bottomNavigationBar: NavigationBar(
          key: const Key('bottomNav'),
          selectedIndex: index,
          onDestinationSelected: go,
          destinations: [
            for (final i in items)
              NavigationDestination(
                icon: Icon(i.$1),
                selectedIcon: Icon(i.$2),
                label: i.$3,
              ),
          ],
        ),
      );
    }
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            key: const Key('sideRail'),
            extended: true,
            minExtendedWidth: 220,
            selectedIndex: index,
            onDestinationSelected: go,
            leading: Padding(
              padding: const EdgeInsets.fromLTRB(8, 20, 8, 16),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const IconBadge(Icons.school, color: Brand.gold, size: 36),
                  const SizedBox(width: 10),
                  Text(
                    'BRACU',
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
            trailing: Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: IconButton(
                    key: const Key('themeToggleRail'),
                    tooltip: l.navDarkMode,
                    icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
                    onPressed: () => ref
                        .read(themeModeProvider.notifier)
                        .toggle(Theme.of(context).brightness),
                  ),
                ),
              ),
            ),
            destinations: [
              for (final i in items)
                NavigationRailDestination(
                  icon: Icon(i.$1),
                  selectedIcon: Icon(i.$2),
                  label: Text(i.$3),
                ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(child: child),
        ],
      ),
    );
  }
}
