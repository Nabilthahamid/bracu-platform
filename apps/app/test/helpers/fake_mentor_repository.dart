import 'package:bracu_platform/features/mentors/models/mentor_models.dart';
import 'package:bracu_platform/features/mentors/repositories/mentor_repository.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity_error.dart';

MentorSuggestion fakeSuggestion(
  String id, {
  double score = 0.8,
  String? matchId,
  MatchStatus? status,
}) => MentorSuggestion(
  mentorId: id,
  fullName: 'Fake Alumna $id',
  headline: 'Software engineer',
  batchYear: 2019,
  score: score,
  reasons: const ['Works on: backend', 'Same department as you'],
  matchId: matchId,
  matchStatus: status,
);

MentorMatch fakeMatch(
  String id, {
  String myRole = 'student',
  MatchStatus status = MatchStatus.requested,
}) => MentorMatch(
  id: id,
  myRole: myRole,
  otherId: 'x1',
  otherName: 'Fake Person',
  goalText: 'Backend developer',
  status: status,
);

class FakeMentorRepository implements MentorRepository {
  List<Goal> goalList = [];
  List<MentorSuggestion> suggestionList = [];
  List<MentorMatch> matchList = [];
  MentorSummary summaryValue = const MentorSummary(mentoring: true);
  OpportunityError? failNextWith;
  final calls = <String>[];

  void _maybeFail() {
    final f = failNextWith;
    if (f != null) {
      failNextWith = null;
      throw f;
    }
  }

  @override
  Future<List<Goal>> goals() async => List.of(goalList);

  @override
  Future<String> addGoal(GoalType type, String text, DateTime? date) async {
    calls.add('addGoal:${type.db}');
    _maybeFail();
    final g = Goal(
      id: 'g${goalList.length + 1}',
      type: type,
      text: text.trim(),
    );
    goalList = [...goalList, g];
    return g.id;
  }

  @override
  Future<void> removeGoal(String goalId) async {
    calls.add('removeGoal:$goalId');
    _maybeFail();
    goalList = goalList.where((g) => g.id != goalId).toList();
  }

  @override
  Future<List<MentorSuggestion>> suggestions(String goalId) async {
    calls.add('suggestions:$goalId');
    _maybeFail();
    return List.of(suggestionList);
  }

  @override
  Future<String> request(String mentorId, String goalId, String message) async {
    calls.add('request:$mentorId:$goalId');
    _maybeFail();
    suggestionList = [
      for (final s in suggestionList)
        s.mentorId == mentorId
            ? s.copyWith(matchId: 'm-new', matchStatus: MatchStatus.requested)
            : s,
    ];
    matchList = [fakeMatch('m-new'), ...matchList];
    return 'm-new';
  }

  @override
  Future<void> respond(String matchId, {required bool accept}) async {
    calls.add('respond:$matchId:$accept');
    _maybeFail();
    matchList = [
      for (final m in matchList)
        m.id == matchId
            ? m.copyWith(
                status: accept ? MatchStatus.accepted : MatchStatus.declined,
              )
            : m,
    ];
  }

  @override
  Future<void> cancel(String matchId) async {
    calls.add('cancel:$matchId');
    _maybeFail();
    matchList = [
      for (final m in matchList)
        m.id == matchId
            ? m.copyWith(
                status: m.status == MatchStatus.accepted
                    ? MatchStatus.ended
                    : MatchStatus.cancelled,
              )
            : m,
    ];
  }

  @override
  Future<List<MentorMatch>> matches() async {
    _maybeFail();
    return List.of(matchList);
  }

  @override
  Future<MentorSummary> summary() async => summaryValue;
}
