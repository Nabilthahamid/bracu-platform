import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/language_switch.dart';
import '../../../l10n/app_localizations.dart';

/// Signed-out home screen. No Supabase calls here: a View never imports a repository.
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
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
                Text(l10n.homeSignedOut, textAlign: TextAlign.center),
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
