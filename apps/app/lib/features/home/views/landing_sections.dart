import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/landing_controller.dart';
import '../models/landing_models.dart';
import 'landing_style.dart';

class _Heading extends StatelessWidget {
  const _Heading(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Text(
      text,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: LandingColors.of(context).ink),
    ),
  );
}

/// The picnic banner with a day count; "Event details" opens and closes the details.
class EventBanner extends ConsumerWidget {
  const EventBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final open = ref.watch(landingControllerProvider).eventOpen;
    final days = daysToPicnic(DateTime.now());
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF14532D), Color(0xFF1D4F91), Color(0xFF6B2A8F)],
        ),
      ),
      child: Column(
        children: [
          Text(
            l.homeEventKicker,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFFFFE14D), fontWeight: FontWeight.w800, letterSpacing: 1.2),
          ),
          const SizedBox(height: 8),
          Text(
            l.homeEventTitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineMedium?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(l.homeEventSub, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70)),
          if (days != null) ...[
            const SizedBox(height: 16),
            Chip(
              key: const Key('eventCountdown'),
              avatar: const Icon(Icons.schedule, size: 18),
              label: Text(days == 0 ? l.homeEventToday : l.homeEventDays('$days')),
            ),
          ],
          const SizedBox(height: 14),
          FilledButton.icon(
            key: const Key('eventToggle'),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: LandingColors.button,
            ),
            onPressed: ref.read(landingControllerProvider.notifier).toggleEvent,
            icon: Icon(open ? Icons.expand_less : Icons.expand_more),
            label: Text(l.homeEventDetails),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            child: !open
                ? const SizedBox(width: double.infinity)
                : Padding(
                    key: const Key('eventBody'),
                    padding: const EdgeInsets.only(top: 14),
                    child: Text(
                      l.homeEventBody,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white, height: 1.6),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = LandingColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Heading(l.homeAboutTitle),
        Container(
          padding: const EdgeInsets.only(left: 18),
          decoration: BoxDecoration(border: Border(left: BorderSide(color: c.accent, width: 3))),
          child: Text(
            l.homeAboutBody,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: c.body, height: 1.6),
          ),
        ),
      ],
    );
  }
}

/// Four steps; tapping one opens its explanation.
class JourneySection extends ConsumerWidget {
  const JourneySection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = LandingColors.of(context);
    final open = ref.watch(landingControllerProvider).openStep;
    final steps = [
      (l.homeStep1, l.homeStep1Body),
      (l.homeStep2, l.homeStep2Body),
      (l.homeStep3, l.homeStep3Body),
      (l.homeStep4, l.homeStep4Body),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Heading(l.homeJourneyTitle),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (var i = 0; i < steps.length; i++)
              ChoiceChip(
                key: Key('step-$i'),
                avatar: CircleAvatar(child: Text('${i + 1}')),
                label: Text(steps[i].$1),
                showCheckmark: false,
                selected: open == i,
                onSelected: (_) => ref.read(landingControllerProvider.notifier).openStep(i),
              ),
          ],
        ),
        const SizedBox(height: 12),
        TweenAnimationBuilder<double>(
          tween: Tween(end: (open + 1) / steps.length),
          duration: const Duration(milliseconds: 300),
          builder: (_, v, _) => LinearProgressIndicator(value: v, borderRadius: BorderRadius.circular(8)),
        ),
        const SizedBox(height: 14),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Text(
            steps[open].$2,
            key: ValueKey(open),
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: c.body),
          ),
        ),
      ],
    );
  }
}

/// Cards in as many columns as fit; each lifts under the mouse.
class _HeadlineGrid extends StatelessWidget {
  const _HeadlineGrid({required this.items, required this.keyPrefix, this.numbered = false});
  final List<Headline> items;
  final String keyPrefix;
  final bool numbered;

  @override
  Widget build(BuildContext context) {
    final c = LandingColors.of(context);
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, box) {
        final columns = box.maxWidth >= 840 ? 3 : (box.maxWidth >= 560 ? 2 : 1);
        final width = (box.maxWidth - 14 * (columns - 1)) / columns;
        return Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            for (var i = 0; i < items.length; i++)
              SizedBox(
                width: width,
                child: HoverLift(
                  child: Container(
                    key: Key('$keyPrefix-$i'),
                    constraints: const BoxConstraints(minHeight: 128),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: c.card,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: c.line),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (numbered) ...[
                          Text(
                            '${i + 1}',
                            style: theme.textTheme.displaySmall?.copyWith(color: c.accent, fontWeight: FontWeight.w900),
                          ),
                          const SizedBox(width: 16),
                        ],
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(items[i].title, style: theme.textTheme.titleMedium?.copyWith(color: c.ink)),
                              const SizedBox(height: 10),
                              Text(items[i].date, style: theme.textTheme.bodySmall?.copyWith(color: c.body)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class NoticeSection extends StatelessWidget {
  const NoticeSection({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _Heading(AppLocalizations.of(context).homeNotices),
      const _HeadlineGrid(items: notices, keyPrefix: 'notice', numbered: true),
    ],
  );
}

class NewsSection extends StatelessWidget {
  const NewsSection({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _Heading(AppLocalizations.of(context).homeNews),
      const _HeadlineGrid(items: news, keyPrefix: 'news'),
    ],
  );
}

class FaqSection extends StatelessWidget {
  const FaqSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final items = [
      (l.homeFaq1Q, l.homeFaq1A),
      (l.homeFaq2Q, l.homeFaq2A),
      (l.homeFaq3Q, l.homeFaq3A),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Heading(l.homeFaqTitle),
        for (var i = 0; i < items.length; i++)
          ExpansionTile(
            key: Key('faq-${i + 1}'),
            title: Text(items[i].$1),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            expandedAlignment: Alignment.centerLeft,
            children: [Text(items[i].$2)],
          ),
      ],
    );
  }
}
