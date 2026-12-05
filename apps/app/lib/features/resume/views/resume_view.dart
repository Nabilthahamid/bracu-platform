import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/errors.dart';
import '../../../core/widgets/failure_text.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/resume_controller.dart';
import '../models/resume_models.dart';

String resumeFailureText(AppLocalizations l, ResumeFailure f) => switch (f) {
  ResumeFailure.consentMissing => l.errResumeConsent,
  ResumeFailure.dailyLimit => l.errResumeLimit,
  ResumeFailure.unsupportedType => l.errResumeType,
  ResumeFailure.tooLarge => l.errResumeTooLarge,
  ResumeFailure.noTextFound => l.errResumeNoText,
  ResumeFailure.unreadableFile => l.errResumeUnreadable,
  ResumeFailure.ocrUnavailable => l.errResumeOcr,
  ResumeFailure.modelUnavailable => l.errResumeModel,
  ResumeFailure.timeout => l.errResumeTimeout,
  ResumeFailure.network => dataFailureText(l, DataFailure.network),
  ResumeFailure.unknown => dataFailureText(l, DataFailure.unknown),
};

/// "Import from resume": choose a file, wait for it to be read, review, apply.
/// A View talks only to its controller; it never touches Supabase.
class ResumeView extends ConsumerWidget {
  const ResumeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(resumeControllerProvider);
    final controller = ref.read(resumeControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l.resumeTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: switch (state.phase) {
              ResumePhase.idle ||
              ResumePhase.failed => _start(context, l, state, controller),
              ResumePhase.uploading => [
                _busy(l.resumeUploading, 'resumeUploading'),
              ],
              ResumePhase.reading => [_busy(l.resumeReading, 'resumeReading')],
              ResumePhase.applying => [_busy(l.resumeApply, 'resumeApplying')],
              ResumePhase.review => _review(context, l, state, controller),
              ResumePhase.done => [
                Text(
                  l.resumeDone(state.appliedCount),
                  key: const Key('resumeDone'),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  key: const Key('resumeBackButton'),
                  onPressed: () => context.go('/profile'),
                  child: Text(l.resumeBackToProfile),
                ),
              ],
            },
          ),
        ),
      ),
    );
  }

  Widget _busy(String text, String key) => Column(
    key: Key(key),
    children: [
      const SizedBox(height: 48),
      const Center(child: CircularProgressIndicator()),
      const SizedBox(height: 16),
      Text(text, textAlign: TextAlign.center),
    ],
  );

  List<Widget> _start(
    BuildContext context,
    AppLocalizations l,
    ResumeState state,
    ResumeController controller,
  ) {
    final f = state.failure;
    return [
      Text(l.resumeIntro),
      const SizedBox(height: 16),
      if (f != null) ...[
        Text(
          resumeFailureText(l, f),
          key: const Key('resumeError'),
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
        if (f == ResumeFailure.consentMissing)
          TextButton(
            key: const Key('resumeOpenPrivacy'),
            onPressed: () => context.go('/privacy'),
            child: Text(l.resumeOpenPrivacy),
          ),
        const SizedBox(height: 8),
      ] else ...[
        Text(l.resumeConsentNote, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 8),
      ],
      FilledButton.icon(
        key: const Key('resumePickButton'),
        onPressed: controller.pickAndUpload,
        icon: const Icon(Icons.upload_file),
        label: Text(l.resumeChoose),
      ),
    ];
  }

  List<Widget> _review(
    BuildContext context,
    AppLocalizations l,
    ResumeState state,
    ResumeController controller,
  ) {
    final s = state.suggestion!;
    Widget tile(String key, String title, String? subtitle, String? evidence) =>
        CheckboxListTile(
          key: Key('sugg-$key'),
          value: state.selected.contains(key),
          onChanged: (_) => controller.toggle(key),
          controlAffinity: ListTileControlAffinity.leading,
          title: Text(title),
          subtitle: (subtitle == null && evidence == null)
              ? null
              : Text(
                  [
                    ?subtitle,
                    if (evidence != null) l.resumeFound(evidence),
                  ].join('\n'),
                ),
        );
    Widget heading(String t) => Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 4),
      child: Text(t, style: Theme.of(context).textTheme.titleMedium),
    );
    String years(int? a, int? b) =>
        [if (a != null) '$a', if (b != null) '$b'].join(' - ');

    final f = state.failure;
    return [
      Text(l.resumeReviewTitle, style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 4),
      Text(l.resumeReviewHelp),
      if (f != null)
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            resumeFailureText(l, f),
            key: const Key('resumeError'),
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ),
      if (s.isEmpty)
        Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Text(l.resumeNothingFound, key: const Key('resumeNothing')),
        ),
      if (s.headline != null) ...[
        heading(l.resumeHeadlineLabel),
        tile('headline', s.headline!, null, null),
      ],
      if (s.linkedin != null || s.github != null) ...[
        if (s.linkedin != null) tile('linkedin', s.linkedin!, null, null),
        if (s.github != null) tile('github', s.github!, null, null),
      ],
      if (s.education.isNotEmpty) heading(l.resumeEducationLabel),
      for (var i = 0; i < s.education.length; i++)
        tile(
          'edu:$i',
          s.education[i].institution,
          [
            ?s.education[i].degree,
            ?s.education[i].field,
            years(s.education[i].startYear, s.education[i].endYear),
          ].where((e) => e.isNotEmpty).join(', '),
          s.education[i].evidence,
        ),
      if (s.work.isNotEmpty) heading(l.resumeWorkLabel),
      for (var i = 0; i < s.work.length; i++)
        tile(
          'work:$i',
          s.work[i].title,
          [?s.work[i].company, ?s.work[i].description].join(' - '),
          s.work[i].evidence,
        ),
      if (s.skills.isNotEmpty) heading(l.resumeSkillsLabel),
      for (final k in s.skills) tile('skill:${k.skillId}', k.name, null, null),
      if (s.unmatchedSkills.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            l.resumeUnmatched(s.unmatchedSkills.join(', ')),
            key: const Key('resumeUnmatched'),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      const SizedBox(height: 24),
      FilledButton(
        key: const Key('resumeApplyButton'),
        onPressed: controller.apply,
        child: Text(l.resumeApply),
      ),
      const SizedBox(height: 8),
      OutlinedButton(
        key: const Key('resumeStartOverButton'),
        onPressed: controller.discard,
        child: Text(l.resumeStartOver),
      ),
    ];
  }
}
