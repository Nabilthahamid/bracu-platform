import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../opportunities/models/opportunity_error.dart';
import '../models/mentor_models.dart';
import '../repositories/mentor_repository.dart';

/// "Mentors": a student's goals, the alumni the server suggests for the chosen goal, and the
/// requests both sides can see. A mentor sees their spots and the requests sent to them.
/// Every move is one server call followed by a fresh read; the server decides each rule.
class MentorsController extends Notifier<MentorsState> {
  @override
  MentorsState build() => const MentorsState();

  MentorRepository get _repo => ref.read(mentorRepositoryProvider);

  /// Loads what this person's roles need. A person who is neither shows only an empty page.
  Future<void> load({required bool asStudent, required bool asMentor}) async {
    state = state.copyWith(
      loading: true,
      error: null,
      asStudent: asStudent,
      asMentor: asMentor,
    );
    try {
      final matchesF = _repo.matches();
      final summaryF = asMentor ? (_repo.summary()..ignore()) : null;
      final goalsF = asStudent ? (_repo.goals()..ignore()) : null;
      final matches = await matchesF;
      final summary = summaryF == null ? null : await summaryF;
      final goals = goalsF == null ? <Goal>[] : await goalsF;
      if (!ref.mounted) return;
      final keep = goals.any((g) => g.id == state.selectedGoalId);
      final selected = keep
          ? state.selectedGoalId
          : (goals.isEmpty ? null : goals.first.id);
      state = state.copyWith(
        loading: false,
        matches: matches,
        summary: summary,
        goals: goals,
        selectedGoalId: selected,
        suggestions: selected == null ? const [] : state.suggestions,
      );
      if (selected != null) await _loadSuggestions(selected);
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<void> _loadSuggestions(String goalId) async {
    state = state.copyWith(loadingSuggestions: true);
    try {
      final s = await _repo.suggestions(goalId);
      if (!ref.mounted || state.selectedGoalId != goalId) return;
      state = state.copyWith(loadingSuggestions: false, suggestions: s);
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loadingSuggestions: false, error: e);
    }
  }

  Future<void> selectGoal(String goalId) async {
    if (goalId == state.selectedGoalId) return;
    state = state.copyWith(selectedGoalId: goalId, suggestions: const []);
    await _loadSuggestions(goalId);
  }

  /// The server's rule for a goal: 3 to 255 characters, a date not in the past.
  static List<GoalIssue> check(String text, DateTime? date, {DateTime? now}) {
    final issues = <GoalIssue>[];
    final n = text.trim().length;
    if (n < 3 || n > 255) issues.add(GoalIssue.text);
    final today = now ?? DateTime.now();
    if (date != null &&
        date.isBefore(DateTime(today.year, today.month, today.day))) {
      issues.add(GoalIssue.date);
    }
    return issues;
  }

  Future<bool> addGoal(GoalType type, String text, DateTime? date) async {
    final issues = check(text, date);
    if (issues.isNotEmpty) {
      state = state.copyWith(issues: issues);
      return false;
    }
    state = state.copyWith(busyId: 'goal', error: null, issues: const []);
    try {
      final id = await _repo.addGoal(type, text, date);
      final goals = await _repo.goals();
      if (!ref.mounted) return true;
      state = state.copyWith(
        busyId: null,
        goals: goals,
        selectedGoalId: id,
        suggestions: const [],
      );
      await _loadSuggestions(id);
      return true;
    } on OpportunityError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busyId: null, error: e);
      return false;
    }
  }

  Future<bool> removeGoal(String goalId) => _act(goalId, () async {
    await _repo.removeGoal(goalId);
    final goals = await _repo.goals();
    final selected = goals.any((g) => g.id == state.selectedGoalId)
        ? state.selectedGoalId
        : (goals.isEmpty ? null : goals.first.id);
    state = state.copyWith(
      goals: goals,
      selectedGoalId: selected,
      suggestions: const [],
    );
    if (selected != null) await _loadSuggestions(selected);
  });

  Future<bool> ask(MentorSuggestion s, String message) {
    final goalId = state.selectedGoalId;
    if (goalId == null) return Future.value(false);
    return _act(s.mentorId, () async {
      await _repo.request(s.mentorId, goalId, message);
      await _refresh(goalId);
    });
  }

  Future<bool> answer(MentorMatch m, {required bool accept}) =>
      _act(m.id, () async {
        await _repo.respond(m.id, accept: accept);
        await _refresh(state.selectedGoalId);
      });

  Future<bool> cancel(MentorMatch m) => _act(m.id, () async {
    await _repo.cancel(m.id);
    await _refresh(state.selectedGoalId);
  });

  Future<void> _refresh(String? goalId) async {
    final matches = await _repo.matches();
    final summary = state.asMentor ? await _repo.summary() : null;
    final s = (state.asStudent && goalId != null)
        ? await _repo.suggestions(goalId)
        : state.suggestions;
    if (!ref.mounted) return;
    state = state.copyWith(matches: matches, summary: summary, suggestions: s);
  }

  Future<bool> _act(String id, Future<void> Function() move) async {
    state = state.copyWith(busyId: id, error: null);
    try {
      await move();
      if (!ref.mounted) return true;
      state = state.copyWith(busyId: null);
      return true;
    } on OpportunityError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busyId: null, error: e);
      return false;
    }
  }
}

final mentorsControllerProvider =
    NotifierProvider<MentorsController, MentorsState>(MentorsController.new);
