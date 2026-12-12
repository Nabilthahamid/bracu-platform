import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/ai_controllers.dart';
import 'asg_text.dart';

/// The AI grade draft for one submission, shown to the teacher or ta. A draft is a suggestion: the points and
/// the text can be changed, and nothing is saved as a grade until the teacher presses "Use this grade".
/// Even then the grade stays unpublished.
class AiDraftCard extends ConsumerStatefulWidget {
  const AiDraftCard({super.key, required this.submissionId, required this.maxPoints, required this.enabled, this.onAccepted});
  final String submissionId;
  final double maxPoints;
  final bool enabled;
  final VoidCallback? onAccepted;

  @override
  ConsumerState<AiDraftCard> createState() => _State();
}

class _State extends ConsumerState<AiDraftCard> {
  final _points = TextEditingController();
  final _feedback = TextEditingController();
  String? _filledFor;
  Timer? _poll;
  int _ticks = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(gradeDraftControllerProvider(widget.submissionId).notifier).load());
    // Looks again every 3 seconds while the AI works, for at most 2 minutes. The button also checks.
    _poll = Timer.periodic(const Duration(seconds: 3), (_) {
      final d = ref.read(gradeDraftControllerProvider(widget.submissionId)).draft;
      if (d != null && d.isWaiting && _ticks++ < 40) {
        ref.read(gradeDraftControllerProvider(widget.submissionId).notifier).load();
      }
    });
  }

  @override
  void dispose() {
    _poll?.cancel();
    _points.dispose();
    _feedback.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(gradeDraftControllerProvider(widget.submissionId));
    final ctl = ref.read(gradeDraftControllerProvider(widget.submissionId).notifier);
    final d = s.draft;
    if (d != null && d.isReady && _filledFor != d.id) {
      _filledFor = d.id;
      _points.text = d.points == null ? '' : formatPoints(d.points!);
      _feedback.text = d.feedback ?? '';
    }
    if (!widget.enabled && d == null) return const SizedBox.shrink();
    return Card(
      key: const Key('aiDraftCard'),
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Icon(Icons.auto_awesome_outlined, size: 18),
            const SizedBox(width: 6),
            Expanded(child: Text(l.aiDraftBanner, key: const Key('aiBanner'), style: Theme.of(context).textTheme.labelLarge)),
          ]),
          const SizedBox(height: 8),
          if (d == null || d.status == 'failed')
            ...[
              if (d != null) Text(l.aiFailed, key: const Key('aiFailed')),
              BusyButton(key: const Key('aiRequest'), label: l.aiRequestDraft, busy: s.busy, onPressed: ctl.request),
            ]
          else if (d.isWaiting)
            ...[
              Text(l.aiWaiting, key: const Key('aiWaiting')),
              TextButton(key: const Key('aiRefresh'), onPressed: ctl.load, child: Text(l.aiRefresh)),
            ]
          else ...[
            if (d.possibleInjection) Text(l.aiFlagInjection, key: const Key('aiInjection'), style: TextStyle(color: Theme.of(context).colorScheme.error)),
            if (d.flags.contains('clamped')) Text(l.aiFlagClamped),
            const SizedBox(height: 12),
            TextField(
              key: const Key('aiPoints'),
              controller: _points,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: '${l.asgPointsField} (0 - ${formatPoints(widget.maxPoints)})'),
            ),
            const SizedBox(height: 12),
            TextField(key: const Key('aiFeedback'), controller: _feedback, minLines: 2, maxLines: 6, decoration: InputDecoration(labelText: l.asgFeedback)),
            const SizedBox(height: 12),
            AsgErrorLine(s.error),
            Row(children: [
              Expanded(
                child: BusyButton(
                  key: const Key('aiAccept'),
                  label: l.aiAccept,
                  busy: s.busy,
                  onPressed: () async {
                    final ok = await ctl.accept(widget.maxPoints, _points.text, _feedback.text);
                    if (ok && context.mounted) {
                      showFeedback(context, l.aiAcceptedNote);
                      widget.onAccepted?.call();
                    }
                  },
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton(key: const Key('aiReject'), onPressed: s.busy ? null : ctl.reject, child: Text(l.aiReject)),
            ]),
          ],
          if (d == null || d.status == 'failed') AsgErrorLine(s.error),
        ]),
      ),
    );
  }
}
