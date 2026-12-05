import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/landing_controller.dart';
import '../models/landing_models.dart';

String audienceName(AppLocalizations l, Audience a) => switch (a) {
  Audience.all => l.audAll,
  Audience.student => l.audStudent,
  Audience.alumni => l.audAlumni,
  Audience.staff => l.audStaff,
};

String _audienceDesc(AppLocalizations l, Audience a) => switch (a) {
  Audience.all => l.audAllDesc,
  Audience.student => l.audStudentDesc,
  Audience.alumni => l.audAlumniDesc,
  Audience.staff => l.audStaffDesc,
};

String featureTitle(AppLocalizations l, int n) => switch (n) {
  1 => l.feature1Title,
  2 => l.feature2Title,
  3 => l.feature3Title,
  4 => l.feature4Title,
  5 => l.feature5Title,
  6 => l.feature6Title,
  7 => l.feature7Title,
  8 => l.feature8Title,
  9 => l.feature9Title,
  _ => l.feature10Title,
};

String featureDesc(AppLocalizations l, int n) => switch (n) {
  1 => l.feature1Desc,
  2 => l.feature2Desc,
  3 => l.feature3Desc,
  4 => l.feature4Desc,
  5 => l.feature5Desc,
  6 => l.feature6Desc,
  7 => l.feature7Desc,
  8 => l.feature8Desc,
  9 => l.feature9Desc,
  _ => l.feature10Desc,
};

IconData featureIcon(int n) => switch (n) {
  1 => Icons.verified_user_outlined,
  2 => Icons.diversity_3_outlined,
  3 => Icons.alt_route,
  4 => Icons.work_outline,
  5 => Icons.smart_toy_outlined,
  6 => Icons.forum_outlined,
  7 => Icons.event_available_outlined,
  8 => Icons.description_outlined,
  9 => Icons.school_outlined,
  _ => Icons.insights_outlined,
};

/// "Pick your role": four choices. The feature list below follows the choice.
class AudiencePicker extends ConsumerWidget {
  const AudiencePicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final picked = ref.watch(
      landingControllerProvider.select((s) => s.audience),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.audienceTitle, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final a in Audience.values)
              ChoiceChip(
                key: Key('aud-${a.name}'),
                label: Text(audienceName(l, a)),
                selected: picked == a,
                onSelected: (_) => ref
                    .read(landingControllerProvider.notifier)
                    .pickAudience(a),
              ),
          ],
        ),
        const SizedBox(height: 12),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Text(
            _audienceDesc(l, picked),
            key: ValueKey(picked),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ],
    );
  }
}

/// The ten feature cards. Tap a card to open its description.
class FeatureGrid extends ConsumerWidget {
  const FeatureGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(landingControllerProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.featuresTitle, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, box) {
            final columns = box.maxWidth >= 900
                ? 3
                : (box.maxWidth >= 600 ? 2 : 1);
            const gap = 12.0;
            final width = (box.maxWidth - gap * (columns - 1)) / columns;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final f in state.visible)
                  SizedBox(
                    width: width,
                    child: _FeatureCard(
                      info: f,
                      open: state.openFeature == f.number,
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _FeatureCard extends ConsumerWidget {
  const _FeatureCard({required this.info, required this.open});
  final FeatureInfo info;
  final bool open;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return HoverLift(
      child: Card(
        key: Key('feature-${info.code}'),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => ref
              .read(landingControllerProvider.notifier)
              .toggleFeature(info.number),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconBadge(featureIcon(info.number)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        featureTitle(l, info.number),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    Icon(open ? Icons.expand_less : Icons.expand_more),
                  ],
                ),
                const SizedBox(height: 8),
                Chip(
                  key: Key('status-${info.code}'),
                  visualDensity: VisualDensity.compact,
                  label: Text(info.live ? l.statusLive : l.statusSoon),
                  backgroundColor: info.live
                      ? scheme.primaryContainer
                      : scheme.surfaceContainerHighest,
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 200),
                  alignment: Alignment.topCenter,
                  child: open
                      ? Padding(
                          key: Key('detail-${info.code}'),
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(featureDesc(l, info.number)),
                        )
                      : const SizedBox(width: double.infinity),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
