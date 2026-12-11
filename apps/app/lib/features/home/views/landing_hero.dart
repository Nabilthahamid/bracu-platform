import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/landing_controller.dart';
import '../models/landing_models.dart';
import 'landing_motion.dart';
import 'landing_style.dart';

/// "Keep your BRACU connection alive." The words and button follow the Alumni / Student switch.
class LandingHero extends ConsumerWidget {
  const LandingHero({super.key, required this.signedIn});
  final bool signedIn;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final c = LandingColors.of(context);
    final audience = ref.watch(landingControllerProvider).audience;
    final alumni = audience == Audience.alumni;
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final big = (wide ? theme.textTheme.displayMedium : theme.textTheme.headlineMedium)
        ?.copyWith(color: c.ink, height: 1.12);
    final strong = TextStyle(color: c.accent, fontWeight: FontWeight.w800);

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 22, height: 2, color: c.accent),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                l.homeKicker,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: c.accent,
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: l.homeTitleStart),
              TextSpan(text: l.homeTitleStrong, style: strong),
              TextSpan(text: l.homeTitleEnd),
            ],
          ),
          key: const Key('landingTitle'),
          style: big,
        ),
        const SizedBox(height: 18),
        SegmentedButton<Audience>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
              value: Audience.alumni,
              label: Text(l.homeIAmAlumni, key: const Key('aud-alumni')),
            ),
            ButtonSegment(
              value: Audience.student,
              label: Text(l.homeIAmStudent, key: const Key('aud-student')),
            ),
          ],
          selected: {audience},
          onSelectionChanged: (s) =>
              ref.read(landingControllerProvider.notifier).pickAudience(s.first),
        ),
        const SizedBox(height: 14),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Text(
            alumni ? l.homeIntroAlumni : l.homeIntroStudent,
            key: ValueKey(audience),
            style: theme.textTheme.bodyLarge?.copyWith(color: c.body, height: 1.5),
          ),
        ),
        const SizedBox(height: 22),
        FilledButton.icon(
          key: Key(signedIn ? 'landingAccount' : 'landingCreate'),
          style: FilledButton.styleFrom(
            backgroundColor: LandingColors.button,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
            shape: const StadiumBorder(),
          ),
          onPressed: () => context.go(signedIn ? '/account' : '/sign-in?mode=create'),
          iconAlignment: IconAlignment.end,
          icon: const Icon(Icons.arrow_forward),
          label: Text(
            signedIn
                ? l.homeMyAccount
                : (alumni ? l.homeCtaAlumni : l.homeCtaStudent),
          ),
        ),
      ],
    );

    const poster = PointerTilt(child: _Poster());

    return Container(
      key: const Key('landingHero'),
      padding: EdgeInsets.all(wide ? 48 : 22),
      decoration: BoxDecoration(
        color: c.panel,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: c.line),
      ),
      child: wide
          ? Row(
              children: [
                Expanded(flex: 6, child: text),
                const SizedBox(width: 40),
                const Expanded(flex: 4, child: Center(child: poster)),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [text, const SizedBox(height: 28), const Center(child: poster)],
            ),
    );
  }
}

/// A drawn poster (no photo, so no person is shown).
class _Poster extends StatelessWidget {
  const _Poster();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 300),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(26),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1B6FD1), Color(0xFF0A2A63)],
          ),
          boxShadow: const [
            BoxShadow(color: Color(0x33081F4A), blurRadius: 30, offset: Offset(0, 16)),
          ],
        ),
        child: Column(
          children: [
            const Icon(Icons.touch_app, size: 56, color: Colors.white),
            const SizedBox(height: 12),
            Text(
              l.homePosterTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFFFFE14D),
                fontSize: 24,
                fontWeight: FontWeight.w900,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              l.homePosterSub,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
