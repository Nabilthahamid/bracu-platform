import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';

/// An interactive preview of the app for the landing page. It cycles by itself and a visitor
/// can tap a tab. All text is sample data (no real people, no network).
class AppShowcase extends StatefulWidget {
  const AppShowcase({super.key});

  @override
  State<AppShowcase> createState() => _AppShowcaseState();
}

class _AppShowcaseState extends State<AppShowcase> {
  int _tab = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _restart();
  }

  void _restart() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (mounted) setState(() => _tab = (_tab + 1) % 4);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final tabs = [
      (Icons.work_outline, l.lpTabOpps),
      (Icons.handshake_outlined, l.lpTabReferral),
      (Icons.forum_outlined, l.lpTabForum),
      (Icons.person_outline, l.lpTabProfile),
    ];
    return Container(
      key: const Key('appShowcase'),
      constraints: const BoxConstraints(maxWidth: 420),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Colors.black38,
            blurRadius: 40,
            offset: Offset(0, 18),
          ),
        ],
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (var i = 0; i < tabs.length; i++)
                ChoiceChip(
                  key: Key('showTab-$i'),
                  avatar: Icon(tabs[i].$1, size: 16),
                  label: Text(tabs[i].$2),
                  selected: _tab == i,
                  onSelected: (_) {
                    setState(() => _tab = i);
                    _restart();
                  },
                ),
            ],
          ),
          const SizedBox(height: 12),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 320),
            transitionBuilder: (c, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(
                position: Tween(
                  begin: const Offset(0.04, 0),
                  end: Offset.zero,
                ).animate(a),
                child: c,
              ),
            ),
            child: KeyedSubtree(
              key: ValueKey(_tab),
              child: switch (_tab) {
                0 => const _OppPreview(),
                1 => const _ReferralPreview(),
                2 => const _ForumPreview(),
                _ => const _ProfilePreview(),
              },
            ),
          ),
          const SizedBox(height: 10),
          Text(
            l.lpSample,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _Frame extends StatelessWidget {
  const _Frame({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    constraints: const BoxConstraints(minHeight: 190),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Theme.of(context).cardTheme.color,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    ),
  );
}

class _OppPreview extends StatelessWidget {
  const _OppPreview();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    return _Frame(
      children: [
        Row(
          children: [
            const IconBadge(Icons.work_outline),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.lpMockJob, style: t.titleMedium),
                  Text(l.lpMockOrg, style: t.bodySmall),
                ],
              ),
            ),
            ScoreRing(value: 0.82, label: '82%', size: 58),
          ],
        ),
        const SizedBox(height: 8),
        Text(l.lpFit, style: t.labelMedium),
        Text(l.lpMockMatch, style: t.bodySmall),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilledButton(onPressed: () {}, child: Text(l.lpMockApply)),
            OutlinedButton(onPressed: () {}, child: Text(l.lpMockAsk)),
          ],
        ),
      ],
    );
  }
}

class _ReferralPreview extends StatelessWidget {
  const _ReferralPreview();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final steps = [l.lpStep1, l.lpStep2, l.lpStep3, l.lpStep4];
    return _Frame(
      children: [
        Text(l.lpMockRefTitle, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(l.lpMockRefNote, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        Row(
          children: [
            for (var i = 0; i < steps.length; i++) ...[
              Expanded(
                child: Column(
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: 1),
                      duration: Duration(milliseconds: 350 + i * 250),
                      builder: (_, v, _) => CircleAvatar(
                        radius: 14,
                        backgroundColor: i < 2
                            ? Color.lerp(
                                scheme.outlineVariant,
                                scheme.primary,
                                v,
                              )
                            : scheme.outlineVariant,
                        child: Icon(
                          i < 2 ? Icons.check : Icons.circle,
                          size: i < 2 ? 16 : 6,
                          color: i < 2 ? scheme.onPrimary : scheme.surface,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      steps[i],
                      style: Theme.of(context).textTheme.labelSmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _ForumPreview extends StatelessWidget {
  const _ForumPreview();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    return _Frame(
      children: [
        Row(
          children: [
            const IconBadge(Icons.help_outline, color: Brand.gold),
            const SizedBox(width: 12),
            Expanded(child: Text(l.lpMockQuestion, style: t.titleSmall)),
          ],
        ),
        const SizedBox(height: 12),
        Chip(
          avatar: const Icon(Icons.verified, size: 16),
          label: Text(l.lpMockAnswers),
          visualDensity: VisualDensity.compact,
        ),
      ],
    );
  }
}

class _ProfilePreview extends StatelessWidget {
  const _ProfilePreview();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    return _Frame(
      children: [
        Row(
          children: [
            const CircleAvatar(radius: 26, child: Icon(Icons.person)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.lpMockName, style: t.titleMedium),
                  Text(l.lpMockHeadline, style: t.bodySmall),
                ],
              ),
            ),
            ScoreRing(value: 0.74, label: '74%', size: 58),
          ],
        ),
        const SizedBox(height: 10),
        Text(l.lpMockStrength, style: t.labelMedium),
        const SizedBox(height: 8),
        const Wrap(
          spacing: 6,
          children: [
            Chip(label: Text('Python')),
            Chip(label: Text('Flutter')),
            Chip(label: Text('SQL')),
          ],
        ),
      ],
    );
  }
}
