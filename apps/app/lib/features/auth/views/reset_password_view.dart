import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/auth_controller.dart';
import '../models/auth_models.dart';
import 'auth_messages.dart';

/// Opened from the reset link in the email: the person chooses a new password.
class ResetPasswordView extends ConsumerStatefulWidget {
  const ResetPasswordView({super.key});

  @override
  ConsumerState<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends ConsumerState<ResetPasswordView> {
  final _password = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(authControllerProvider);
    final done = state.notice == AuthNotice.passwordUpdated;
    return Scaffold(
      appBar: AppBar(title: Text(l.resetTitle)),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Center(child: IconBadge(Icons.lock_reset, size: 56)),
                    const SizedBox(height: 16),
                    if (done) ...[
                      Text(
                        l.passwordUpdated,
                        key: const Key('resetDone'),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      FilledButton(
                        key: const Key('resetContinue'),
                        onPressed: () {
                          ref
                              .read(authControllerProvider.notifier)
                              .clearMessages();
                          context.go('/account');
                        },
                        child: Text(l.accountTitle),
                      ),
                    ] else ...[
                      TextField(
                        key: const Key('newPasswordField'),
                        controller: _password,
                        obscureText: true,
                        autofillHints: const [AutofillHints.newPassword],
                        decoration: InputDecoration(
                          labelText: l.newPasswordLabel,
                          helperText: l.passwordHelp,
                          helperMaxLines: 3,
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (state.failure != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(
                            failureText(l, state.failure!),
                            key: const Key('authError'),
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ),
                      FilledButton(
                        key: const Key('updatePasswordButton'),
                        onPressed: state.busy
                            ? null
                            : () => ref
                                  .read(authControllerProvider.notifier)
                                  .setNewPassword(_password.text),
                        child: Text(l.updatePasswordButton),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
