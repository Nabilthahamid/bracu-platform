import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/language_switch.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/auth_controller.dart';

class AccountView extends ConsumerWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final user = ref.watch(authControllerProvider).user;
    return Scaffold(
      appBar: AppBar(title: Text(l.accountTitle)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l.signedInAs(user?.email ?? ''),
                key: const Key('signedInAs'),
              ),
              if (user != null && !user.emailConfirmed) ...[
                const SizedBox(height: 12),
                Text(l.emailNotConfirmedYet),
              ],
              const SizedBox(height: 24),
              OutlinedButton(
                key: const Key('signOutButton'),
                onPressed: () =>
                    ref.read(authControllerProvider.notifier).signOut(),
                child: Text(l.signOut),
              ),
              const SizedBox(height: 24),
              const LanguageSwitch(),
            ],
          ),
        ),
      ),
    );
  }
}
