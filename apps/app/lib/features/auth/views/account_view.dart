import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/language_switch.dart';
import '../../../l10n/app_localizations.dart';
import '../../staff/controllers/staff_controller.dart';
import '../../staff/models/staff_models.dart';
import '../controllers/auth_controller.dart';

/// Signed-in home. A hub that links to each feature.
class AccountView extends ConsumerWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final user = ref.watch(authControllerProvider).user;
    final isStaff = switch (ref.watch(myRolesProvider)) {
      AsyncData(:final value) => hasStaffRole(value),
      _ => false,
    };
    return Scaffold(
      appBar: AppBar(title: Text(l.accountTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                l.signedInAs(user?.email ?? ''),
                key: const Key('signedInAs'),
              ),
              if (user != null && !user.emailConfirmed) ...[
                const SizedBox(height: 8),
                Text(l.emailNotConfirmedYet),
              ],
              const SizedBox(height: 16),
              ListTile(
                key: const Key('hubProfile'),
                leading: const Icon(Icons.person_outline),
                title: Text(l.hubProfile),
                subtitle: Text(l.hubProfileSub),
                onTap: () => context.go('/profile'),
              ),
              ListTile(
                key: const Key('hubPrivacy'),
                leading: const Icon(Icons.privacy_tip_outlined),
                title: Text(l.hubPrivacy),
                subtitle: Text(l.hubPrivacySub),
                onTap: () => context.go('/privacy'),
              ),
              ListTile(
                key: const Key('hubVerify'),
                leading: const Icon(Icons.verified_user_outlined),
                title: Text(l.hubVerify),
                subtitle: Text(l.hubVerifySub),
                onTap: () => context.go('/verify'),
              ),
              ListTile(
                key: const Key('hubForum'),
                leading: const Icon(Icons.forum_outlined),
                title: Text(l.hubForum),
                subtitle: Text(l.hubForumSub),
                onTap: () => context.go('/forum'),
              ),
              if (isStaff)
                ListTile(
                  key: const Key('hubModeration'),
                  leading: const Icon(Icons.shield_outlined),
                  title: Text(l.hubModeration),
                  subtitle: Text(l.hubModerationSub),
                  onTap: () => context.go('/staff/moderation'),
                ),
              if (isStaff)
                ListTile(
                  key: const Key('hubStaffQueue'),
                  leading: const Icon(Icons.fact_check_outlined),
                  title: Text(l.hubStaffQueue),
                  subtitle: Text(l.hubStaffQueueSub),
                  onTap: () => context.go('/staff/verifications'),
                ),
              const SizedBox(height: 16),
              OutlinedButton(
                key: const Key('signOutButton'),
                onPressed: () =>
                    ref.read(authControllerProvider.notifier).signOut(),
                child: Text(l.signOut),
              ),
              const SizedBox(height: 24),
              const Center(child: LanguageSwitch()),
            ],
          ),
        ),
      ),
    );
  }
}
