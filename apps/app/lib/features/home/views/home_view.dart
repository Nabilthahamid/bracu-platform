import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/controllers/auth_controller.dart';
import 'landing_hero.dart';
import 'landing_motion.dart';
import 'landing_sections.dart';
import 'landing_style.dart';

/// The landing page, following ocsar.bracu.ac.bd: hero, event banner, about, journey,
/// notices, news, questions. It shows no feature list and no person's name. No Supabase
/// calls here: a View never imports a repository.
class HomeView extends ConsumerStatefulWidget {
  const HomeView({super.key});

  @override
  ConsumerState<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<HomeView> {
  final _aboutKey = GlobalKey();
  final _noticeKey = GlobalKey();
  final _newsKey = GlobalKey();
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
    final c = LandingColors.of(context);
    final wide = MediaQuery.sizeOf(context).width >= 900;

    Widget section(Widget child, {Key? key}) => Padding(
      key: key,
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: ScrollReveal(child: child),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l.homeBrand,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleLarge?.copyWith(color: c.ink, fontWeight: FontWeight.w900),
        ),
        actions: [
          if (wide)
            for (final (key, label, target) in [
              ('navAbout', l.homeNavAbout, _aboutKey),
              ('navNotices', l.homeNotices, _noticeKey),
              ('navNews', l.homeNews, _newsKey),
              ('navFaq', l.homeNavFaq, _faqKey),
            ])
              TextButton(key: Key(key), onPressed: () => _scrollTo(target), child: Text(label)),
          IconButton(
            key: const Key('themeToggle'),
            tooltip: l.navDarkMode,
            icon: Icon(theme.brightness == Brightness.dark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => ref.read(themeModeProvider.notifier).toggle(theme.brightness),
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
        child: PageBody(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              LandingHero(signedIn: signedIn),
              section(const EventBanner()),
              section(const AboutSection(), key: _aboutKey),
              section(const JourneySection()),
              section(const NoticeSection(), key: _noticeKey),
              section(const NewsSection(), key: _newsKey),
              section(const FaqSection(), key: _faqKey),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Text(
                  l.homeFooter,
                  key: const Key('landingFooter'),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
