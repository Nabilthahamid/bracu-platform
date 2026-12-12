import 'package:freezed_annotation/freezed_annotation.dart';

import '../../opportunities/models/opportunity_error.dart';

part 'mentor_models.freezed.dart';

/// Mirrors the `goal_type` check in `user_goals`.
enum GoalType {
  msAbroad('ms_abroad'),
  softwareJob('software_job'),
  research('research'),
  fintech('fintech'),
  startup('startup'),
  other('other');

  const GoalType(this.db);
  final String db;
  static GoalType fromDb(String? v) => GoalType.values.firstWhere(
    (t) => t.db == v,
    orElse: () => GoalType.other,
  );
}

/// Mirrors the `match_status` enum. Only the server changes a status.
enum MatchStatus {
  requested,
  accepted,
  declined,
  cancelled,
  ended;

  static MatchStatus fromDb(String? v) => MatchStatus.values.firstWhere(
    (s) => s.name == v,
    orElse: () => MatchStatus.requested,
  );

  bool get isOpen => this == requested || this == accepted;
}

DateTime? _t(Object? v) => v == null ? null : DateTime.parse(v as String);

List<String> _reasons(Object? v) =>
    ((v as List?) ?? const []).whereType<String>().toList();

@freezed
abstract class Goal with _$Goal {
  const factory Goal({
    required String id,
    @Default(GoalType.other) GoalType type,
    required String text,
    DateTime? targetDate,
  }) = _Goal;

  static Goal fromRow(Map<String, dynamic> r) => Goal(
    id: r['id'] as String,
    type: GoalType.fromDb(r['goal_type'] as String?),
    text: r['target_text'] as String,
    targetDate: _t(r['target_date']),
  );
}

/// One alumnus the server suggests for a goal. [matchId] is set when the student already asked.
@freezed
abstract class MentorSuggestion with _$MentorSuggestion {
  const MentorSuggestion._();
  const factory MentorSuggestion({
    required String mentorId,
    required String fullName,
    String? headline,
    int? batchYear,
    @Default(0) double score,
    @Default([]) List<String> reasons,
    String? matchId,
    MatchStatus? matchStatus,
  }) = _MentorSuggestion;

  static MentorSuggestion fromRow(Map<String, dynamic> r) => MentorSuggestion(
    mentorId: r['mentor_id'] as String,
    fullName: r['full_name'] as String,
    headline: r['headline'] as String?,
    batchYear: (r['batch_year'] as num?)?.toInt(),
    score: (r['score'] as num?)?.toDouble() ?? 0,
    reasons: _reasons(r['reasons']),
    matchId: r['match_id'] as String?,
    matchStatus: r['match_status'] == null
        ? null
        : MatchStatus.fromDb(r['match_status'] as String?),
  );

  /// 0 to 100, for display only. The ranking itself is done on the server.
  int get percent => (score * 100).round().clamp(0, 100);
  bool get alreadyAsked => matchId != null;
}

@freezed
abstract class MentorMatch with _$MentorMatch {
  const MentorMatch._();
  const factory MentorMatch({
    required String id,

    /// 'student' or 'mentor': what the signed-in person is in this match.
    required String myRole,
    required String otherId,
    required String otherName,
    String? otherHeadline,
    GoalType? goalType,
    String? goalText,
    @Default(0) double score,
    @Default([]) List<String> reasons,
    String? message,
    @Default(MatchStatus.requested) MatchStatus status,
    DateTime? createdAt,
    DateTime? respondedAt,
  }) = _MentorMatch;

  static MentorMatch fromRow(Map<String, dynamic> r) => MentorMatch(
    id: r['id'] as String,
    myRole: r['my_role'] as String,
    otherId: r['other_id'] as String,
    otherName: r['other_name'] as String,
    otherHeadline: r['other_headline'] as String?,
    goalType: r['goal_type'] == null
        ? null
        : GoalType.fromDb(r['goal_type'] as String?),
    goalText: r['goal_text'] as String?,
    score: (r['score'] as num?)?.toDouble() ?? 0,
    reasons: _reasons(r['reasons']),
    message: r['message'] as String?,
    status: MatchStatus.fromDb(r['status'] as String?),
    createdAt: _t(r['created_at']),
    respondedAt: _t(r['responded_at']),
  );

  bool get isStudent => myRole == 'student';

  /// Only the mentor answers a waiting request.
  bool get canAnswer => !isStudent && status == MatchStatus.requested;

  /// The student can withdraw a waiting request; either side can end an accepted one.
  bool get canCancel =>
      (isStudent && status == MatchStatus.requested) ||
      status == MatchStatus.accepted;
}

/// A mentor's own numbers: is mentoring on, how many spots, how many taken.
@freezed
abstract class MentorSummary with _$MentorSummary {
  const MentorSummary._();
  const factory MentorSummary({
    @Default(false) bool mentoring,
    @Default(3) int maxMentees,
    @Default(0) int accepted,
    @Default(0) int pending,
  }) = _MentorSummary;

  static MentorSummary fromRow(Map<String, dynamic> r) => MentorSummary(
    mentoring: r['mentoring'] as bool? ?? false,
    maxMentees: (r['max_mentees'] as num?)?.toInt() ?? 3,
    accepted: (r['accepted'] as num?)?.toInt() ?? 0,
    pending: (r['pending'] as num?)?.toInt() ?? 0,
  );

  int get spotsLeft => (maxMentees - accepted).clamp(0, maxMentees);
}

enum GoalIssue { text, date }

@freezed
abstract class MentorsState with _$MentorsState {
  const MentorsState._();
  const factory MentorsState({
    @Default(true) bool loading,
    @Default(false) bool loadingSuggestions,
    @Default([]) List<Goal> goals,
    String? selectedGoalId,
    @Default([]) List<MentorSuggestion> suggestions,
    @Default([]) List<MentorMatch> matches,
    MentorSummary? summary,
    @Default(false) bool asStudent,
    @Default(false) bool asMentor,
    @Default([]) List<GoalIssue> issues,
    String? busyId,
    OpportunityError? error,
  }) = _MentorsState;

  Goal? get selectedGoal {
    for (final g in goals) {
      if (g.id == selectedGoalId) return g;
    }
    return null;
  }

  /// Requests the signed-in person sent as a student, and requests they received as a mentor.
  List<MentorMatch> get asked => matches.where((m) => m.isStudent).toList();
  List<MentorMatch> get received => matches.where((m) => !m.isStudent).toList();
}
