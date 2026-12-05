import 'package:freezed_annotation/freezed_annotation.dart';

import '../../opportunities/models/opportunity_error.dart';

part 'meeting_models.freezed.dart';

enum MeetingKind {
  officeHour('office_hour'),
  mockInterview('mock_interview'),
  other('other');

  const MeetingKind(this.db);
  final String db;
  static MeetingKind fromDb(String? v) => MeetingKind.values.firstWhere(
    (k) => k.db == v,
    orElse: () => MeetingKind.other,
  );
}

/// Mirrors the `meeting_status` enum. The server is the only place a status changes.
enum MeetingStatus {
  requested,
  scheduled,
  completed,
  cancelled,
  declined;

  static MeetingStatus fromDb(String? v) => MeetingStatus.values.firstWhere(
    (s) => s.name == v,
    orElse: () => MeetingStatus.requested,
  );

  bool get isOpen => this == requested || this == scheduled;
}

DateTime? _t(Object? v) => v == null ? null : DateTime.parse(v as String);

/// One time someone offered. [mine] is true when the signed-in person offered it.
@freezed
abstract class MeetingOffer with _$MeetingOffer {
  const factory MeetingOffer({
    required String id,
    @Default(false) bool mine,
    required DateTime startsAt,
    @Default(30) int durationMin,
    String? note,
    @Default('pending') String status,
  }) = _MeetingOffer;

  static MeetingOffer fromJson(Map<String, dynamic> j) => MeetingOffer(
    id: j['id'] as String,
    mine: j['mine'] as bool? ?? false,
    startsAt: _t(j['starts_at'])!,
    durationMin: (j['duration_min'] as num?)?.toInt() ?? 30,
    note: j['note'] as String?,
    status: j['status'] as String? ?? 'pending',
  );
}

@freezed
abstract class Meeting with _$Meeting {
  const Meeting._();
  const factory Meeting({
    required String id,

    /// 'student' or 'alumni': what the signed-in person is in this meeting.
    required String myRole,
    required String otherId,
    required String otherName,
    @Default(MeetingKind.other) MeetingKind kind,
    required String topic,
    String? message,
    @Default(MeetingStatus.requested) MeetingStatus status,
    DateTime? scheduledAt,
    int? durationMin,
    String? scheduledNote,
    DateTime? createdAt,
    @Default([]) List<MeetingOffer> offers,
  }) = _Meeting;

  static Meeting fromRow(Map<String, dynamic> r) => Meeting(
    id: r['id'] as String,
    myRole: r['my_role'] as String,
    otherId: r['other_id'] as String,
    otherName: r['other_name'] as String,
    kind: MeetingKind.fromDb(r['kind'] as String?),
    topic: r['topic'] as String,
    message: r['message'] as String?,
    status: MeetingStatus.fromDb(r['status'] as String?),
    scheduledAt: _t(r['scheduled_at']),
    durationMin: (r['duration_min'] as num?)?.toInt(),
    scheduledNote: r['scheduled_note'] as String?,
    createdAt: _t(r['created_at']),
    offers: ((r['offers'] as List?) ?? const [])
        .cast<Map<String, dynamic>>()
        .map(MeetingOffer.fromJson)
        .toList(),
  );

  bool get isStudent => myRole == 'student';
  List<MeetingOffer> get pendingOffers =>
      offers.where((o) => o.status == 'pending').toList();

  /// Only the alumnus may decline a request that is still waiting.
  bool get canDecline => !isStudent && status == MeetingStatus.requested;

  /// Either person may finish a scheduled meeting once its time has come.
  bool canComplete(DateTime now) =>
      status == MeetingStatus.scheduled &&
      scheduledAt != null &&
      !scheduledAt!.isAfter(now);
}

@freezed
abstract class MeetingCandidate with _$MeetingCandidate {
  const factory MeetingCandidate({
    required String userId,
    required String fullName,
    String? headline,
    @Default([]) List<String> topics,
  }) = _MeetingCandidate;

  static MeetingCandidate fromRow(Map<String, dynamic> r) => MeetingCandidate(
    userId: r['user_id'] as String,
    fullName: r['full_name'] as String,
    headline: r['headline'] as String?,
    topics: ((r['topics'] as List?) ?? const []).whereType<String>().toList(),
  );
}

/// A time a person proposes (in the request form or as a counter-offer).
@freezed
abstract class TimeOffer with _$TimeOffer {
  const factory TimeOffer({
    required DateTime startsAt,
    @Default(30) int durationMin,
    @Default('') String note,
  }) = _TimeOffer;
}

enum MeetingIssue { candidate, topic, message, time, tooManyTimes }

@freezed
abstract class MeetingDraft with _$MeetingDraft {
  const factory MeetingDraft({
    String? alumniId,
    @Default(MeetingKind.officeHour) MeetingKind kind,
    @Default('') String topic,
    @Default('') String message,
    @Default([]) List<TimeOffer> times,
  }) = _MeetingDraft;
}

@freezed
abstract class MeetingListState with _$MeetingListState {
  const factory MeetingListState({
    @Default(true) bool loading,
    @Default([]) List<Meeting> items,
    String? busyId,
    @Default(true) bool emailReminders,
    OpportunityError? error,
  }) = _MeetingListState;
}

@freezed
abstract class MeetingRequestState with _$MeetingRequestState {
  const factory MeetingRequestState({
    @Default(true) bool loading,
    @Default(false) bool submitting,
    @Default(false) bool submitted,
    @Default([]) List<MeetingCandidate> candidates,
    @Default(MeetingDraft()) MeetingDraft draft,
    @Default([]) List<MeetingIssue> issues,
    OpportunityError? error,
  }) = _MeetingRequestState;
}
