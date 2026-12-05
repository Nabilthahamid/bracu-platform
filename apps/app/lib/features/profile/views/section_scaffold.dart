import 'package:material_ui/material_ui.dart';

import '../../../core/errors.dart';
import '../../../core/widgets/failure_text.dart';
import '../../../l10n/app_localizations.dart';
import '../models/profile_field_error.dart';
import 'profile_error_text.dart';

/// The frame every edit screen uses: an app bar with a back button to the profile, and a
/// centred column no wider than 640.
class SectionScaffold extends StatelessWidget {
  const SectionScaffold({
    super.key,
    required this.title,
    required this.children,
    this.onBack,
    this.floatingActionButton,
  });

  final String title;
  final List<Widget> children;
  final VoidCallback? onBack;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: BackButton(onPressed: onBack ?? () => Navigator.maybePop(context)),
      ),
      floatingActionButton: floatingActionButton,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(padding: const EdgeInsets.all(16), children: children),
        ),
      ),
    );
  }
}

/// A saved confirmation, a refused-value message or a server failure, whichever applies.
class SectionMessages extends StatelessWidget {
  const SectionMessages({
    super.key,
    this.saved = false,
    this.fieldError,
    this.failure,
  });

  final bool saved;
  final ProfileFieldError? fieldError;
  final DataFailure? failure;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final err = Theme.of(context).colorScheme.error;
    if (fieldError != null) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          profileFieldErrorText(l, fieldError!),
          key: const Key('fieldError'),
          style: TextStyle(color: err),
        ),
      );
    }
    if (failure != null) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          dataFailureText(l, failure!),
          key: const Key('saveFailure'),
          style: TextStyle(color: err),
        ),
      );
    }
    if (saved) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(l.savedMessage, key: const Key('savedMessage')),
      );
    }
    return const SizedBox.shrink();
  }
}
