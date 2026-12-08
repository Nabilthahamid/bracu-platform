import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/classroom_controllers.dart';
import 'class_text.dart';

class JoinClassScreen extends ConsumerStatefulWidget {
  const JoinClassScreen({super.key});

  @override
  ConsumerState<JoinClassScreen> createState() => _JoinClassScreenState();
}

class _JoinClassScreenState extends ConsumerState<JoinClassScreen> {
  final _code = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(joinClassControllerProvider.notifier).reset());
  }

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _join() async {
    final ok = await ref.read(joinClassControllerProvider.notifier).join(_code.text);
    if (!ok || !mounted) return;
    showFeedback(context, AppLocalizations.of(context).clsJoined);
    await ref.read(myClassesControllerProvider.notifier).load();
    if (mounted) context.go('/classes');
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(joinClassControllerProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l.clsJoin)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            key: const Key('joinCode'),
            controller: _code,
            maxLength: 8,
            textCapitalization: TextCapitalization.characters,
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[A-Za-z0-9]'))],
            decoration: InputDecoration(labelText: l.clsCodeHint),
            onSubmitted: (_) => _join(),
          ),
          ClassErrorLine(s.error),
          const SizedBox(height: 8),
          BusyButton(
            key: const Key('joinSubmit'),
            label: l.clsJoinBtn,
            busy: s.busy,
            onPressed: _join,
          ),
        ],
      ),
    );
  }
}
