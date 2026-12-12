import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/ai_models.dart';
import '../models/assignment_error.dart';
import '../repositories/ai_repository.dart';

const _unset = Object();

AiRepository _repo(Ref ref) => ref.read(aiRepositoryProvider);

// ---------------------------------------------------------------- settings (teacher)
class AiSettingsState {
  const AiSettingsState({this.loading = false, this.settings = const AiSettings(), this.usage = const [], this.error, this.busy = false});
  final bool loading;
  final AiSettings settings;
  final List<AiUsage> usage;
  final AssignmentError? error;
  final bool busy;
}

class AiSettingsController extends Notifier<AiSettingsState> {
  AiSettingsController(this.classId);
  final String classId;

  @override
  AiSettingsState build() => const AiSettingsState();

  Future<void> load() async {
    state = AiSettingsState(loading: true, settings: state.settings, usage: state.usage);
    try {
      final s = await _repo(ref).settings(classId);
      final u = await _repo(ref).usage(classId);
      if (!ref.mounted) return;
      state = AiSettingsState(settings: s, usage: u);
    } on AssignmentError catch (e) {
      if (!ref.mounted) return;
      state = AiSettingsState(settings: state.settings, usage: state.usage, error: e);
    }
  }

  /// Switches show the new value at once and go back if the server refuses.
  Future<bool> change(AiSettings next) async {
    final before = state.settings;
    state = AiSettingsState(settings: next, usage: state.usage, busy: true);
    try {
      await _repo(ref).saveSettings(classId, next);
      if (!ref.mounted) return false;
      state = AiSettingsState(settings: next, usage: state.usage);
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = AiSettingsState(settings: before, usage: state.usage, error: e);
      return false;
    }
  }
}

final aiSettingsControllerProvider =
    NotifierProvider.family<AiSettingsController, AiSettingsState, String>(AiSettingsController.new);

// ---------------------------------------------------------------- one grade draft (per submission)
class GradeDraftState {
  const GradeDraftState({this.loading = false, this.draft, this.error, this.busy = false, this.accepted = false});
  final bool loading;
  final GradeDraftInfo? draft;
  final AssignmentError? error;
  final bool busy;
  final bool accepted;

  GradeDraftState copyWith({bool? loading, Object? draft = _unset, Object? error = _unset, bool? busy, bool? accepted}) =>
      GradeDraftState(
        loading: loading ?? this.loading,
        draft: identical(draft, _unset) ? this.draft : draft as GradeDraftInfo?,
        error: identical(error, _unset) ? this.error : error as AssignmentError?,
        busy: busy ?? this.busy,
        accepted: accepted ?? this.accepted,
      );
}

class GradeDraftController extends Notifier<GradeDraftState> {
  GradeDraftController(this.submissionId);
  final String submissionId;

  @override
  GradeDraftState build() => const GradeDraftState();

  /// Points the teacher typed must be in range; the server checks again.
  static bool pointsOk(String raw, double max) {
    final v = double.tryParse(raw.trim());
    return v != null && v >= 0 && v <= max;
  }

  /// Loads the newest draft. A draft that was already accepted or rejected is not shown again.
  Future<void> load() async {
    try {
      final d = await _repo(ref).latestGradeDraft(submissionId);
      if (!ref.mounted) return;
      final live = d != null && d.status != 'accepted' && d.status != 'rejected';
      state = state.copyWith(loading: false, draft: live ? d : null);
    } on AssignmentError catch (e) {
      if (ref.mounted) state = state.copyWith(loading: false, error: e);
    }
  }

  Future<bool> request() async {
    if (state.busy) return false;
    state = state.copyWith(busy: true, error: null, accepted: false);
    try {
      await _repo(ref).requestGrade(submissionId);
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false);
      await load();
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, error: e);
      return false;
    }
  }

  Future<bool> accept(double max, String rawPoints, String feedback) async {
    final d = state.draft;
    if (d == null || !d.isReady || state.busy) return false;
    if (!pointsOk(rawPoints, max)) {
      state = state.copyWith(error: const AsgInvalid('points'));
      return false;
    }
    state = state.copyWith(busy: true, error: null);
    try {
      await _repo(ref).acceptGrade(d.id, points: double.parse(rawPoints.trim()), feedback: feedback.trim().isEmpty ? null : feedback.trim());
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, draft: null, accepted: true);
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, error: e);
      return false;
    }
  }

  Future<bool> reject() async {
    final d = state.draft;
    if (d == null || state.busy) return false;
    state = state.copyWith(busy: true, error: null);
    try {
      await _repo(ref).rejectGrade(d.id);
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, draft: null);
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, error: e);
      return false;
    }
  }
}

final gradeDraftControllerProvider =
    NotifierProvider.family<GradeDraftController, GradeDraftState, String>(GradeDraftController.new);

// ---------------------------------------------------------------- quiz drafts
class QuizRequestState {
  const QuizRequestState({this.busy = false, this.error, this.draftId});
  final bool busy;
  final AssignmentError? error;
  final String? draftId;
}

class QuizRequestController extends Notifier<QuizRequestState> {
  QuizRequestController(this.classId);
  final String classId;

  @override
  QuizRequestState build() => const QuizRequestState();

  static AsgInvalid? check(String topic, int count) {
    final t = topic.trim();
    if (t.length < 3 || t.length > 300) return const AsgInvalid('topic');
    if (count < 1 || count > 10) return const AsgInvalid('count');
    return null;
  }

  Future<String?> request(String topic, int count, String kind) async {
    if (state.busy) return null;
    final p = check(topic, count);
    if (p != null) {
      state = QuizRequestState(error: p);
      return null;
    }
    state = const QuizRequestState(busy: true);
    try {
      final id = await _repo(ref).requestQuiz(classId, topic: topic.trim(), count: count, kind: kind);
      if (!ref.mounted) return null;
      state = QuizRequestState(draftId: id);
      return id;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return null;
      state = QuizRequestState(error: e);
      return null;
    }
  }
}

final quizRequestControllerProvider =
    NotifierProvider.family<QuizRequestController, QuizRequestState, String>(QuizRequestController.new);

class QuizDraftState {
  const QuizDraftState({this.loading = false, this.draft, this.error, this.busy = false});
  final bool loading;
  final AiQuizDraft? draft;
  final AssignmentError? error;
  final bool busy;
}

class QuizDraftController extends Notifier<QuizDraftState> {
  QuizDraftController(this.draftId);
  final String draftId;

  @override
  QuizDraftState build() => const QuizDraftState();

  Future<void> load() async {
    try {
      final d = await _repo(ref).quizDraft(draftId);
      if (!ref.mounted) return;
      state = QuizDraftState(draft: d);
    } on AssignmentError catch (e) {
      if (ref.mounted) state = QuizDraftState(draft: state.draft, error: e);
    }
  }

  /// Adds one question to the question bank. It does not join any quiz.
  Future<bool> approve(int index) async {
    final d = state.draft;
    if (d == null || state.busy || d.approved.contains(index)) return false;
    state = QuizDraftState(draft: d, busy: true);
    try {
      await _repo(ref).approveQuestion(draftId, index);
      if (!ref.mounted) return false;
      await load();
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = QuizDraftState(draft: d, error: e);
      return false;
    }
  }

  Future<bool> rejectAll() async {
    if (state.busy) return false;
    try {
      await _repo(ref).rejectQuiz(draftId);
      if (ref.mounted) await load();
      return true;
    } on AssignmentError catch (e) {
      if (ref.mounted) state = QuizDraftState(draft: state.draft, error: e);
      return false;
    }
  }
}

final quizDraftControllerProvider =
    NotifierProvider.family<QuizDraftController, QuizDraftState, String>(QuizDraftController.new);

// ---------------------------------------------------------------- study help (student)
class StudyState {
  const StudyState({this.loading = false, this.asks = const [], this.error, this.busy = false});
  final bool loading;
  final List<StudyAsk> asks;
  final AssignmentError? error;
  final bool busy;
  bool get waiting => asks.any((a) => a.isWaiting);
}

class StudyController extends Notifier<StudyState> {
  StudyController(this.classId);
  final String classId;

  @override
  StudyState build() => const StudyState();

  static AsgInvalid? check(String q) {
    final t = q.trim();
    return t.length < 3 || t.length > 500 ? const AsgInvalid('question') : null;
  }

  Future<void> load() async {
    try {
      final a = await _repo(ref).myAsks(classId);
      if (!ref.mounted) return;
      state = StudyState(asks: a, error: state.error);
    } on AssignmentError catch (e) {
      if (ref.mounted) state = StudyState(asks: state.asks, error: e);
    }
  }

  Future<bool> ask(String question) async {
    if (state.busy) return false;
    final p = check(question);
    if (p != null) {
      state = StudyState(asks: state.asks, error: p);
      return false;
    }
    state = StudyState(asks: state.asks, busy: true);
    try {
      await _repo(ref).ask(classId, question.trim());
      if (!ref.mounted) return false;
      state = StudyState(asks: state.asks);
      await load();
      return true;
    } on AssignmentError catch (e) {
      if (!ref.mounted) return false;
      state = StudyState(asks: state.asks, error: e);
      return false;
    }
  }
}

final studyControllerProvider = NotifierProvider.family<StudyController, StudyState, String>(StudyController.new);
