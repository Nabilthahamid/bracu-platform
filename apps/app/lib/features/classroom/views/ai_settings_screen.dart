import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../privacy/controllers/privacy_controller.dart';
import '../../privacy/models/privacy_models.dart';
import '../controllers/ai_controllers.dart';
import 'asg_text.dart';

/// The teacher turns each AI help on or off for one class. All start off.
class AiSettingsScreen extends ConsumerStatefulWidget {
  const AiSettingsScreen({super.key, required this.classId});
  final String classId;

  @override
  ConsumerState<AiSettingsScreen> createState() => _State();
}

class _State extends ConsumerState<AiSettingsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(aiSettingsControllerProvider(widget.classId).notifier).load();
      ref.read(privacyControllerProvider.notifier).load();
    });
  }

  String _kind(AppLocalizations l, String k) => switch (k) {
    'grade' => l.aiKindGrade,
    'quiz' => l.aiKindQuiz,
    _ => l.aiKindStudy,
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(aiSettingsControllerProvider(widget.classId));
    final ctl = ref.read(aiSettingsControllerProvider(widget.classId).notifier);
    final consented = ref.watch(privacyControllerProvider).consents[ConsentPurpose.aiGrading] ?? false;
    final v = s.settings;
    return Scaffold(
      appBar: AppBar(leading: BackButton(onPressed: () => context.go('/classes/${widget.classId}')), title: Text(l.aiTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l.aiIntro),
          const SizedBox(height: 12),
          if (!consented)
            Card(
              key: const Key('aiNeedConsent'),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      const Icon(Icons.privacy_tip_outlined),
                      const SizedBox(width: 12),
                      Expanded(child: Text(l.aiNeedConsent)),
                    ]),
                    const SizedBox(height: 8),
                    TextButton(onPressed: () => context.push('/privacy'), child: Text(l.aiOpenPrivacy)),
                  ],
                ),
              ),
            ),
          AsgErrorLine(s.error),
          const SizedBox(height: 12),
          SwitchListTile(
            key: const Key('aiGradingSwitch'),
            title: Text(l.aiGrading),
            subtitle: Text(l.aiGradingDesc),
            value: v.grading,
            onChanged: s.busy ? null : (x) => ctl.change(v.copyWith(grading: x)),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            key: const Key('aiQuizSwitch'),
            title: Text(l.aiQuizOpt),
            subtitle: Text(l.aiQuizDesc),
            value: v.quiz,
            onChanged: s.busy ? null : (x) => ctl.change(v.copyWith(quiz: x)),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            key: const Key('aiStudySwitch'),
            title: Text(l.aiStudyOpt),
            subtitle: Text(l.aiStudyDesc),
            value: v.study,
            onChanged: s.busy ? null : (x) => ctl.change(v.copyWith(study: x)),
          ),
          const Divider(height: 32),
          for (final u in s.usage) Text(l.aiUsageLine(_kind(l, u.kind), '${u.used}', '${u.limit}'), key: Key('usage-${u.kind}')),
        ],
      ),
    );
  }
}
