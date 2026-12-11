import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/router/app_router.dart';
import 'core/theme/theme_controller.dart';
import 'features/auth/controllers/auth_controller.dart';

/// Holds the app's providers and throws them all away when the signed-in person signs out
/// or is replaced, so the next person never sees the last one's roles, profile or lists.
/// Only the light/dark choice is carried over.
class AccountScope extends StatefulWidget {
  const AccountScope({super.key, this.overrides = const []});

  /// Tests pass fake repositories here.
  final List<Override> overrides;

  @override
  State<AccountScope> createState() => _AccountScopeState();
}

class _AccountScopeState extends State<AccountScope> {
  int _generation = 0;
  ThemeMode _theme = ThemeMode.system;
  String? _start;

  void _reset(ThemeMode theme, {required bool signedIn}) => setState(() {
    _generation++;
    _theme = theme;
    _start = signedIn ? '/account' : '/sign-in';
  });

  @override
  Widget build(BuildContext context) {
    final theme = _theme;
    final start = _start;
    return ProviderScope(
      key: ValueKey(_generation),
      overrides: [
        ...widget.overrides,
        themeModeProvider.overrideWith(() => ThemeModeController(theme)),
        startLocationProvider.overrideWithValue(start),
      ],
      child: _AccountWatcher(onLeave: _reset),
    );
  }
}

class _AccountWatcher extends ConsumerWidget {
  const _AccountWatcher({required this.onLeave});
  final void Function(ThemeMode theme, {required bool signedIn}) onLeave;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(authControllerProvider.select((s) => s.user?.id), (previous, next) {
      // signing in from signed-out keeps everything (it may be a password-reset link)
      if (previous != null && previous != next) {
        onLeave(ref.read(themeModeProvider), signedIn: next != null);
      }
    });
    return const App();
  }
}
