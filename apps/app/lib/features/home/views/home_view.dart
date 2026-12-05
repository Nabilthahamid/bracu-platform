import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/language_switch.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/controllers/auth_controller.dart';
import 'landing_features.dart';
import 'landing_info.dart';

/// The landing page: hero, role picker, feature cards, how it works, trust note, FAQ.
/// No Supabase calls here: a View never imports a repository. Page state (picked role,
/// open card) lives in LandingController.
class HomeView extends ConsumerStatefulWidget {
  const HomeView({super.key});

  @override
  ConsumerState<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<HomeView> {
  final _featuresKey = GlobalKey();

  void _scrollToFeatures() {
    final ctx = _featuresKey.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final signedIn = ref.watch(authControllerProvider).user != null;
    final scheme = Theme.of(context).colorScheme;

    Widget section(Widget child, {Key? key}) => Padding(
      key: key,
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: child,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l.landingBrand, overflow: TextOverflow.ellipsis),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton.tonal(
              key: const Key('homeAuthButton'),
              onPressed: () => context.go(signedIn ? '/account' : '/sign-in'),
              child: Text(signedIn ? l.homeMyAccount : l.homeSignIn),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  const Align(
                    alignment: Alignment.centerRight,
                    child: LanguageSwitch(),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    key: const Key('landingHero'),
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: LinearGradient(
                        colors: [scheme.primary, scheme.tertiary],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.landingHeroTitle,
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                color: scheme.onPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          l.landingHeroSub,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: scheme.onPrimary),
                        ),
                        const SizedBox(height: 20),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            if (!signedIn)
                              FilledButton(
                                key: const Key('landingCreate'),
                                style: FilledButton.styleFrom(
                                  backgroundColor: scheme.onPrimary,
                                  foregroundColor: scheme.primary,
                                ),
                                onPressed: () =>
                                    context.go('/sign-in?mode=create'),
                                child: Text(l.landingCtaCreate),
                              ),
                            OutlinedButton(
                              key: const Key('landingExplore'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: scheme.onPrimary,
                                side: BorderSide(color: scheme.onPrimary),
                              ),
                              onPressed: _scrollToFeatures,
                              child: Text(l.landingCtaExplore),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  section(const AudiencePicker()),
                  section(const FeatureGrid(), key: _featuresKey),
                  section(const StepsSection()),
                  section(const TrustSection()),
                  section(const FaqSection()),
                  section(
                    Center(
                      child: Column(
                        children: [
                          Text(
                            l.landingCtaBottom,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 12),
                          FilledButton(
                            key: const Key('landingBottomCta'),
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
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Text(
                      l.landingFooter,
                      key: const Key('landingFooter'),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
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
