import 'package:material_ui/material_ui.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/language_switch.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../../l10n/app_localizations.dart';

/// Signed-out home screen. No Supabase calls here: a View never imports a repository.
class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final signedIn = ref.watch(authControllerProvider).user != null;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.homeWelcome,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 12),
                Text(l10n.homeTagline, textAlign: TextAlign.center),
                const SizedBox(height: 12),
                if (!signedIn)
                  Text(l10n.homeSignedOut, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                FilledButton(
                  key: const Key('homeAuthButton'),
                  onPressed: () =>
                      context.go(signedIn ? '/account' : '/sign-in'),
                  child: Text(signedIn ? l10n.homeMyAccount : l10n.homeSignIn),
                ),
                const SizedBox(height: 24),
                const LanguageSwitch(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
