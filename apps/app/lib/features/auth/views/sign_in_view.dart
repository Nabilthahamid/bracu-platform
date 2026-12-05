import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../core/widgets/language_switch.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/auth_controller.dart';
import 'auth_messages.dart';

class SignInView extends ConsumerStatefulWidget {
  const SignInView({super.key, this.startCreating = false});

  /// Open the form in "create account" mode (used by the landing page button).
  final bool startCreating;

  @override
  ConsumerState<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends ConsumerState<SignInView> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  late bool _creating = widget.startCreating;
  bool _forgot = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    final c = ref.read(authControllerProvider.notifier);
    if (_forgot) {
      c.requestPasswordReset(_email.text);
    } else if (_creating) {
      c.signUp(_name.text, _email.text, _password.text);
    } else {
      c.signIn(_email.text, _password.text);
    }
  }

  bool _showPassword = false;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(authControllerProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _forgot ? l.forgotPassword : (_creating ? l.createAccount : l.signIn),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: AutofillGroup(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Center(child: IconBadge(Icons.school, size: 56)),
                      const SizedBox(height: 12),
                      Text(
                        _forgot
                            ? l.forgotPassword
                            : (_creating ? l.createAccount : l.signIn),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 20),
                      if (_creating && !_forgot) ...[
                        TextField(
                          key: const Key('nameField'),
                          controller: _name,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.name],
                          decoration: InputDecoration(
                            labelText: l.fullNameLabel,
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                      TextField(
                        key: const Key('emailField'),
                        controller: _email,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.email],
                        decoration: InputDecoration(labelText: l.emailLabel),
                      ),
                      if (!_forgot) ...[
                        const SizedBox(height: 12),
                        TextField(
                          key: const Key('passwordField'),
                          controller: _password,
                          obscureText: !_showPassword,
                          textInputAction: TextInputAction.done,
                          autofillHints: [
                            _creating
                                ? AutofillHints.newPassword
                                : AutofillHints.password,
                          ],
                          onSubmitted: (_) => state.busy ? null : _submit(),
                          decoration: InputDecoration(
                            labelText: l.passwordLabel,
                            helperText: _creating ? l.passwordHelp : null,
                            helperMaxLines: 3,
                            suffixIcon: IconButton(
                              key: const Key('togglePassword'),
                              icon: Icon(
                                _showPassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                              onPressed: () => setState(
                                () => _showPassword = !_showPassword,
                              ),
                            ),
                          ),
                        ),
                      ],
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
                      if (state.notice != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(
                            noticeText(l, state.notice!),
                            key: const Key('authNotice'),
                          ),
                        ),
                      FilledButton(
                        key: const Key('submitButton'),
                        onPressed: state.busy ? null : _submit,
                        child: state.busy
                            ? const SizedBox(
                                height: 18,
                                width: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                _forgot
                                    ? l.sendResetLink
                                    : (_creating ? l.createAccount : l.signIn),
                              ),
                      ),
                      if (!_creating && !_forgot)
                        TextButton(
                          key: const Key('forgotButton'),
                          onPressed: () {
                            ref
                                .read(authControllerProvider.notifier)
                                .clearMessages();
                            setState(() => _forgot = true);
                          },
                          child: Text(l.forgotPassword),
                        ),
                      if (_forgot)
                        TextButton(
                          key: const Key('backToSignIn'),
                          onPressed: () {
                            ref
                                .read(authControllerProvider.notifier)
                                .clearMessages();
                            setState(() => _forgot = false);
                          },
                          child: Text(l.backToSignIn),
                        ),
                      if (!_forgot)
                        TextButton(
                          key: const Key('toggleModeButton'),
                          onPressed: () {
                            ref
                                .read(authControllerProvider.notifier)
                                .clearMessages();
                            setState(() => _creating = !_creating);
                          },
                          child: Text(
                            _creating ? l.switchToSignIn : l.switchToCreate,
                          ),
                        ),
                      const SizedBox(height: 16),
                      const Center(child: LanguageSwitch()),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
