import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/hub_controller.dart';
import '../models/hub_state.dart';

/// One tile on the account page.
class HubAction {
  const HubAction(this.key, this.icon, this.title, this.subtitle, this.path, this.category);
  final String key;
  final IconData icon;
  final String title;
  final String? subtitle;
  final String path;
  final HubCategory category;
}

/// Each category has its own colour, with a lighter one for dark mode.
Color hubColor(BuildContext context, HubCategory c) {
  final dark = Theme.of(context).brightness == Brightness.dark;
  final (light, onDark) = switch (c) {
    HubCategory.all || HubCategory.account => (const Color(0xFF0B3C7A), const Color(0xFF8DB7F0)),
    HubCategory.career => (const Color(0xFF0F766E), const Color(0xFF5EEAD4)),
    HubCategory.learning => (const Color(0xFF7C3AED), const Color(0xFFC4B5FD)),
    HubCategory.community => (const Color(0xFFB45309), const Color(0xFFFCD34D)),
    HubCategory.staff => (const Color(0xFFBE123C), const Color(0xFFFDA4AF)),
  };
  return dark ? onDark : light;
}

String hubCategoryLabel(AppLocalizations l, HubCategory c) => switch (c) {
  HubCategory.all => l.hubxAll,
  HubCategory.career => l.hubxCareer,
  HubCategory.learning => l.hubxLearning,
  HubCategory.community => l.hubxCommunity,
  HubCategory.account => l.hubxAccount,
  HubCategory.staff => l.hubxStaff,
};

/// The search box and the category tabs.
class HubFilterBar extends ConsumerStatefulWidget {
  const HubFilterBar({super.key, required this.showStaff});
  final bool showStaff;

  @override
  ConsumerState<HubFilterBar> createState() => _HubFilterBarState();
}

class _HubFilterBarState extends ConsumerState<HubFilterBar> {
  late final _text = TextEditingController(text: ref.read(hubControllerProvider).query);

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(hubControllerProvider);
    final ctl = ref.read(hubControllerProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          key: const Key('hubSearch'),
          controller: _text,
          onChanged: ctl.search,
          decoration: InputDecoration(
            hintText: l.hubxSearch,
            prefixIcon: const Icon(Icons.search),
            suffixIcon: s.query.isEmpty
                ? null
                : IconButton(
                    key: const Key('hubClear'),
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      _text.clear();
                      ctl.search('');
                    },
                  ),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final c in HubCategory.values)
              if (c != HubCategory.staff || widget.showStaff)
                ChoiceChip(
                  key: Key('hubTab-${c.name}'),
                  label: Text(hubCategoryLabel(l, c)),
                  selected: !s.searching && s.category == c,
                  selectedColor: hubColor(context, c).withValues(alpha: 0.22),
                  onSelected: (_) {
                    _text.clear();
                    ctl
                      ..search('')
                      ..pick(c);
                  },
                ),
          ],
        ),
      ],
    );
  }
}

/// The tiles, starred ones first. Fades when the set of tiles changes.
class HubGrid extends ConsumerWidget {
  const HubGrid({super.key, required this.actions});
  final List<HubAction> actions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favourites = ref.watch(hubControllerProvider).favourites;
    final sorted = [
      ...actions.where((a) => favourites.contains(a.key)),
      ...actions.where((a) => !favourites.contains(a.key)),
    ];
    return LayoutBuilder(
      builder: (context, box) {
        final cols = box.maxWidth >= 900 ? 3 : (box.maxWidth >= 560 ? 2 : 1);
        const gap = 12.0;
        final w = (box.maxWidth - gap * (cols - 1)) / cols;
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: Wrap(
            key: ValueKey('grid:${sorted.map((a) => a.key).join(',')}'),
            spacing: gap,
            runSpacing: gap,
            children: [
              for (final (i, a) in sorted.indexed)
                SizedBox(
                  width: w,
                  child: StaggerIn(index: i, child: _Tile(a, starred: favourites.contains(a.key))),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _Tile extends ConsumerWidget {
  const _Tile(this.a, {required this.starred});
  final HubAction a;
  final bool starred;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final color = hubColor(context, a.category);
    return HoverLift(
      child: Pressable(
        child: Card(
          margin: EdgeInsets.zero,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            key: Key(a.key),
            onTap: () => context.go(a.path),
            child: Container(
              decoration: BoxDecoration(border: Border(left: BorderSide(color: color, width: 4))),
              padding: const EdgeInsets.fromLTRB(12, 12, 4, 12),
              child: Row(
                children: [
                  IconBadge(a.icon, color: color),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(a.title, style: t.titleSmall),
                        if (a.subtitle != null)
                          Text(a.subtitle!, style: t.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  IconButton(
                    key: Key('star-${a.key}'),
                    tooltip: starred ? l.hubxUnpin : l.hubxPin,
                    icon: Icon(starred ? Icons.star : Icons.star_border, color: starred ? const Color(0xFFF2A900) : null),
                    onPressed: () => ref.read(hubControllerProvider.notifier).toggleFavourite(a.key),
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

/// A short checklist. Finished steps are ticked.
class NextSteps extends StatelessWidget {
  const NextSteps({super.key, required this.profileDone, required this.verified});
  final bool profileDone;
  final bool verified;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    Widget step(String key, String label, String path, {bool? done}) => ListTile(
      key: Key(key),
      dense: true,
      leading: Icon(
        done == null ? Icons.lightbulb_outline : (done ? Icons.check_circle : Icons.radio_button_unchecked),
        color: done == true ? const Color(0xFF15803D) : null,
      ),
      title: Text(label, style: done == true ? const TextStyle(decoration: TextDecoration.lineThrough) : null),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => context.go(path),
    );
    final finished = (profileDone ? 1 : 0) + (verified ? 1 : 0);
    return Card(
      key: const Key('nextSteps'),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 8),
              child: Text(l.hubxSteps('$finished'), style: Theme.of(context).textTheme.titleMedium),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: finished / 2),
                duration: const Duration(milliseconds: 600),
                builder: (_, v, _) => LinearProgressIndicator(value: v, borderRadius: BorderRadius.circular(8)),
              ),
            ),
            step('stepProfile', l.hubxStepProfile, '/profile', done: profileDone),
            step('stepVerify', l.hubxStepVerify, '/verify', done: verified),
            step('stepAsk', l.hubxStepAsk, '/forum/ask'),
          ],
        ),
      ),
    );
  }
}
