import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/brand_widgets.dart';
import '../../../core/widgets/language_switch.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/controllers/auth_controller.dart';
import 'landing_features.dart';
import 'landing_info.dart';
import 'landing_showcase.dart';

/// The landing page: hero with a live app preview, role picker, feature cards, how it works,
/// trust note, FAQ. No Supabase calls here: a View never imports a repository. Page state
/// (picked role, open card) lives in LandingController.
class HomeView extends ConsumerStatefulWidget {
  const HomeView({super.key});

  @override
  ConsumerState<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<HomeView> {
  final _featuresKey = GlobalKey();
  final _howKey = GlobalKey();
  final _faqKey = GlobalKey();

  void _scrollTo(GlobalKey k) {
    final ctx = k.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final signedIn = ref.watch(authControllerProvider).user != null;
    final theme = Theme.of(context);
    final wide = MediaQuery.sizeOf(context).width >= 900;

    Widget section(Widget child, {Key? key}) => Padding(
      key: key,
      padding: const EdgeInsets.symmetric(vertical: 28),
      child: child,
    );

    final heroText = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Brand.gold.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            l.lpHeroBadge,
            style: const TextStyle(
              color: Brand.goldSoft,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          l.landingHeroTitle,
          style: theme.textTheme.displaySmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          l.landingHeroSub,
          style: theme.textTheme.titleMedium?.copyWith(
            color: Colors.white70,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            if (!signedIn)
              FilledButton(
                key: const Key('landingCreate'),
                style: FilledButton.styleFrom(
                  backgroundColor: Brand.gold,
                  foregroundColor: const Color(0xFF3A2800),
                ),
                onPressed: () => context.go('/sign-in?mode=create'),
                child: Text(l.landingCtaCreate),
              ),
            OutlinedButton(
              key: const Key('landingExplore'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white70),
              ),
              onPressed: () => _scrollTo(_featuresKey),
              child: Text(l.landingCtaExplore),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 14,
          runSpacing: 8,
          children: [
            for (final p in [l.lpPill1, l.lpPill2, l.lpPill3])
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check_circle, size: 18, color: Brand.gold),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(p, style: const TextStyle(color: Colors.white)),
                  ),
                ],
              ),
          ],
        ),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const IconBadge(Icons.school, color: Brand.gold, size: 34),
            const SizedBox(width: 10),
            Flexible(
              child: Text(l.landingBrand, overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
        actions: [
          if (wide) ...[
            TextButton(
              onPressed: () => _scrollTo(_featuresKey),
              child: Text(l.lpNavFeatures),
            ),
            TextButton(
              onPressed: () => _scrollTo(_howKey),
              child: Text(l.lpNavHow),
            ),
            TextButton(
              onPressed: () => _scrollTo(_faqKey),
              child: Text(l.lpNavFaq),
            ),
          ],
          IconButton(
            key: const Key('themeToggle'),
            tooltip: l.navDarkMode,
            icon: Icon(
              theme.brightness == Brightness.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () =>
                ref.read(themeModeProvider.notifier).toggle(theme.brightness),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12, left: 4),
            child: FilledButton.tonal(
              key: const Key('homeAuthButton'),
              onPressed: () => context.go(signedIn ? '/account' : '/sign-in'),
              child: Text(signedIn ? l.homeMyAccount : l.homeSignIn),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            PageBody(
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Container(
                  key: const Key('landingHero'),
                  padding: EdgeInsets.all(wide ? 44 : 24),
                  decoration: brandGradient(radius: 28),
                  child: wide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(flex: 6, child: Reveal(child: heroText)),
                            const SizedBox(width: 36),
                            const Expanded(
                              flex: 5,
                              child: Reveal(
                                delay: Duration(milliseconds: 200),
                                child: Center(child: AppShowcase()),
                              ),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            Reveal(child: heroText),
                            const SizedBox(height: 28),
                            const Reveal(
                              delay: Duration(milliseconds: 200),
                              child: AppShowcase(),
                            ),
                          ],
                        ),
                ),
              ),
            ),
            PageBody(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  section(const AudiencePicker()),
                  section(const FeatureGrid(), key: _featuresKey),
                  section(const StepsSection(), key: _howKey),
                  section(const TrustSection()),
                  section(const FaqSection(), key: _faqKey),
                  section(
                    Container(
                      padding: const EdgeInsets.all(32),
                      decoration: brandGradient(radius: 24),
                      width: double.infinity,
                      child: Column(
                        children: [
                          Text(
                            l.landingCtaBottom,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 16),
                          FilledButton(
                            key: const Key('landingBottomCta'),
                            style: FilledButton.styleFrom(
                              backgroundColor: Brand.gold,
                              foregroundColor: const Color(0xFF3A2800),
                            ),
                            onPressed: () => context.go(
                              signedIn ? '/account' : '/sign-in?mode=create',
                            ),
                            child: Text(
                              signedIn ? l.homeMyAccount : l.landingCtaCreate,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Center(child: LanguageSwitch()),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      l.landingFooter,
                      key: const Key('landingFooter'),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
