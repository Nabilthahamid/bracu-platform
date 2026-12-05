import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../../../core/files/file_picker_service.dart';
import '../../profile/controllers/profile_validators.dart';
import '../../profile/models/profile_models.dart';
import '../../profile/repositories/profile_repository.dart';
import '../models/resume_models.dart';
import '../repositories/resume_repository.dart';

/// How often and how long to ask whether the reading is finished. Tests make this fast.
class ResumePolling {
  const ResumePolling({
    this.interval = const Duration(seconds: 1),
    this.maxAttempts = 120,
  });
  final Duration interval;
  final int maxAttempts;
}

final resumePollingProvider = Provider<ResumePolling>(
  (ref) => const ResumePolling(),
);

const maxResumeBytes = 10 * 1024 * 1024;
const _defaultSkillLevel = 3;

class ResumeController extends Notifier<ResumeState> {
  @override
  ResumeState build() => const ResumeState();

  ResumeRepository get _repo => ref.read(resumeRepositoryProvider);

  void reset() => state = const ResumeState();

  /// Choose a file, upload it, wait for the reading, then show the suggestions.
  Future<void> pickAndUpload() async {
    final PickedFile? file;
    try {
      file = await ref.read(filePickerServiceProvider).pickDocument();
    } catch (_) {
      state = const ResumeState(
        phase: ResumePhase.failed,
        failure: ResumeFailure.unknown,
      );
      return;
    }
    if (file == null) return; // cancelled
    if (file.mime.isEmpty) return _fail(ResumeFailure.unsupportedType);
    if (file.bytes.length > maxResumeBytes) {
      return _fail(ResumeFailure.tooLarge);
    }

    state = const ResumeState(phase: ResumePhase.uploading);
    final String id;
    try {
      id = await _repo.uploadAndRequest(file);
    } on ResumeException catch (e) {
      return _fail(e.failure);
    }
    state = state.copyWith(phase: ResumePhase.reading);
    await _waitFor(id);
  }

  void _fail(ResumeFailure f) =>
      state = ResumeState(phase: ResumePhase.failed, failure: f);

  Future<void> _waitFor(String id) async {
    final polling = ref.read(resumePollingProvider);
    for (var i = 0; i < polling.maxAttempts; i++) {
      await Future<void>.delayed(polling.interval);
      if (!ref.mounted) return;
      final ResumeSuggestion s;
      try {
        s = await _repo.fetch(id);
      } on ResumeException catch (e) {
        return _fail(e.failure);
      }
      if (!ref.mounted) return;
      if (s.status == ParseStatus.failed) {
        return _fail(failureFromCode(s.errorCode));
      }
      if (s.status == ParseStatus.ready) {
        state = ResumeState(
          phase: ResumePhase.review,
          suggestion: s,
          selected: allKeys(s),
        );
        return;
      }
    }
    _fail(ResumeFailure.timeout);
  }

  /// Every suggestion starts ticked; the person unticks what is wrong.
  static Set<String> allKeys(ResumeSuggestion s) => {
    if (s.headline != null) 'headline',
    if (s.linkedin != null) 'linkedin',
    if (s.github != null) 'github',
    for (var i = 0; i < s.education.length; i++) 'edu:$i',
    for (var i = 0; i < s.work.length; i++) 'work:$i',
    for (final k in s.skills) 'skill:${k.skillId}',
  };

  void toggle(String key) {
    final next = {...state.selected};
    if (!next.remove(key)) next.add(key);
    state = state.copyWith(selected: next);
  }

  /// Save the ticked items through the normal profile repository (so the usual database
  /// rules apply), then record the decision.
  Future<void> apply() async {
    final s = state.suggestion;
    if (s == null || state.phase != ResumePhase.review) return;
    state = state.copyWith(phase: ResumePhase.applying, failure: null);
    final sel = state.selected;
    final profiles = ref.read(profileRepositoryProvider);
    var count = 0;
    try {
      final wantsHeadline = sel.contains('headline') && s.headline != null;
      final linkedin = sel.contains('linkedin') ? s.linkedin : null;
      final github = sel.contains('github') ? s.github : null;
      final okLinkedin = linkedin != null && isHttpsUrl(linkedin);
      final okGithub = github != null && isHttpsUrl(github);
      if (wantsHeadline || okLinkedin || okGithub) {
        final current =
            await profiles.getMyProfile() ?? const Profile(userId: '');
        await profiles.saveProfile(
          current.copyWith(
            headline: wantsHeadline ? s.headline : current.headline,
            linkedinUrl: okLinkedin ? linkedin : current.linkedinUrl,
            githubUrl: okGithub ? github : current.githubUrl,
          ),
        );
        count +=
            (wantsHeadline ? 1 : 0) + (okLinkedin ? 1 : 0) + (okGithub ? 1 : 0);
      }
      for (var i = 0; i < s.education.length; i++) {
        if (!sel.contains('edu:$i')) continue;
        final e = s.education[i];
        await profiles.addEducation(
          institution: e.institution,
          degree: e.degree,
          field: e.field,
          startYear: e.startYear,
          endYear: e.endYear,
        );
        count++;
      }
      for (var i = 0; i < s.work.length; i++) {
        if (!sel.contains('work:$i')) continue;
        final w = s.work[i];
        await profiles.addWork(
          title: w.title,
          companyName: w.company,
          isCurrent: w.isCurrent,
          description: w.description,
        );
        count++;
      }
      for (final k in s.skills) {
        if (!sel.contains('skill:${k.skillId}')) continue;
        await profiles.addSkill(k.skillId, _defaultSkillLevel);
        count++;
      }
      await _repo.decide(s.id, accepted: count > 0);
      state = state.copyWith(phase: ResumePhase.done, appliedCount: count);
    } on DataException {
      state = state.copyWith(
        phase: ResumePhase.review,
        failure: ResumeFailure.unknown,
      );
    } on ResumeException catch (e) {
      state = state.copyWith(phase: ResumePhase.review, failure: e.failure);
    }
  }

  /// Leave without saving anything.
  Future<void> discard() async {
    final s = state.suggestion;
    if (s != null) {
      try {
        await _repo.decide(s.id, accepted: false);
      } on ResumeException {
        // Nothing was saved, so a failed note of the decision is harmless.
      }
    }
    state = const ResumeState();
  }
}

final resumeControllerProvider =
    NotifierProvider.autoDispose<ResumeController, ResumeState>(
      ResumeController.new,
    );
