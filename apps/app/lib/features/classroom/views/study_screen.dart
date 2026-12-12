import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/ai_controllers.dart';
import 'asg_text.dart';

/// A student asks about this class's notes and lessons. Answers come with their sources.
class StudyScreen extends ConsumerStatefulWidget {
  const StudyScreen({super.key, required this.classId});
  final String classId;

  @override
  ConsumerState<StudyScreen> createState() => _State();
}

class _State extends ConsumerState<StudyScreen> {
  final _q = TextEditingController();
  Timer? _poll;
  int _ticks = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(studyControllerProvider(widget.classId).notifier).load();
      ref.read(aiSettingsControllerProvider(widget.classId).notifier).load();
    });
    _poll = Timer.periodic(const Duration(seconds: 3), (_) {
      if (ref.read(studyControllerProvider(widget.classId)).waiting && _ticks++ < 40) {
        ref.read(studyControllerProvider(widget.classId).notifier).load();
      }
    });
  }

  @override
  void dispose() {
    _poll?.cancel();
    _q.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(studyControllerProvider(widget.classId));
    final ctl = ref.read(studyControllerProvider(widget.classId).notifier);
    final on = ref.watch(aiSettingsControllerProvider(widget.classId)).settings.study;
    return Scaffold(
      appBar: AppBar(leading: BackButton(onPressed: () => context.go('/classes/${widget.classId}')), title: Text(l.aiStudyTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l.aiStudyNote, key: const Key('studyNote')),
          const SizedBox(height: 12),
          if (!on)
            Text(l.aiStudyOff, key: const Key('studyOff'))
          else ...[
            TextField(key: const Key('studyQuestion'), controller: _q, maxLength: 500, minLines: 1, maxLines: 4, decoration: InputDecoration(labelText: l.aiYourQuestion)),
            const SizedBox(height: 12),
            AsgErrorLine(s.error),
            BusyButton(
              key: const Key('studyAsk'),
              label: l.aiAsk,
              busy: s.busy,
              onPressed: () async {
                if (await ctl.ask(_q.text)) _q.clear();
              },
            ),
          ],
          const SizedBox(height: 16),
          if (s.asks.isEmpty && on) Text(l.aiNoAsks),
          for (final a in s.asks)
            Card(
              key: Key('ask-${a.id}'),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(a.question, style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 4),
                  if (a.isWaiting)
                    Text(l.aiWaiting)
                  else if (a.status == 'failed')
                    Text(l.aiFailed)
                  else ...[
                    Text(a.answer ?? ''),
                    if (a.sources.isNotEmpty) Text('${l.aiSources}: ${a.sources.join(', ')}', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ]),
              ),
            ),
        ],
      ),
    );
  }
}
