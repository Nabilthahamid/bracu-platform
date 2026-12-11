import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/ask_controllers.dart';
import '../models/ask_models.dart';
import 'ask_text.dart';

/// Shown to the person who asked a question: send it to a few suitable alumni.
class AskAlumniCard extends ConsumerStatefulWidget {
  const AskAlumniCard({super.key, required this.questionId});
  final String questionId;

  @override
  ConsumerState<AskAlumniCard> createState() => _State();
}

class _State extends ConsumerState<AskAlumniCard> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(askCardControllerProvider(widget.questionId).notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(askCardControllerProvider(widget.questionId));
    final ctl = ref.read(askCardControllerProvider(widget.questionId).notifier);
    final a = s.status;
    if (a == null) return const SizedBox.shrink();
    final message = switch (a.status) {
      null => l.routerIntro,
      'queued' => l.routerQueued,
      'matched' => a.accepted > 0 ? l.routerAccepted('${a.accepted}') : l.routerWaiting('${a.offered}'),
      'no_match' => l.routerNoMatch,
      _ => l.routerFailed,
    };
    return Card(
      key: const Key('askCard'),
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.routerTitle, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(message, key: const Key('askMessage')),
            if (s.error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  askErrorText(l, s.error!),
                  key: const Key('askError'),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            if (s.error == AskError.consentRequired)
              TextButton(key: const Key('askPrivacy'), onPressed: () => context.push('/privacy'), child: Text(l.routerOpenPrivacy)),
            const SizedBox(height: 10),
            if (!a.sent) ...[
              BusyButton(key: const Key('askSend'), label: l.routerSend, busy: s.busy, onPressed: ctl.send),
              const SizedBox(height: 4),
              Text(l.routerLeft('${a.leftThisWeek}'), style: Theme.of(context).textTheme.bodySmall),
            ] else
              TextButton(key: const Key('askRefresh'), onPressed: ctl.load, child: Text(l.routerRefresh)),
          ],
        ),
      ),
    );
  }
}
