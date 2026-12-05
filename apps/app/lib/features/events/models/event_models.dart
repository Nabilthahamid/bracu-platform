import 'package:freezed_annotation/freezed_annotation.dart';

import '../../opportunities/models/opportunity_error.dart';

part 'event_models.freezed.dart';

DateTime? _t(Object? v) => v == null ? null : DateTime.parse(v as String);

/// One event as the list shows it. The online link is null unless you are going (or staff).
@freezed
abstract class EventItem with _$EventItem {
  const EventItem._();
  const factory EventItem({
    required String id,
    required String title,
    String? description,
    required DateTime startsAt,
    required DateTime endsAt,
    String? venue,
    String? city,
    String? onlineUrl,
    int? capacity,
    @Default(0) int going,
    @Default(false) bool amGoing,
    @Default(false) bool cancelled,
  }) = _EventItem;

  static EventItem fromRow(Map<String, dynamic> r) => EventItem(
    id: r['id'] as String,
    title: r['title'] as String,
    description: r['description'] as String?,
    startsAt: _t(r['starts_at'])!,
    endsAt: _t(r['ends_at'])!,
    venue: r['venue'] as String?,
    city: r['city'] as String?,
    onlineUrl: r['online_url'] as String?,
    capacity: (r['capacity'] as num?)?.toInt(),
    going: (r['going'] as num?)?.toInt() ?? 0,
    amGoing: r['am_going'] as bool? ?? false,
    cancelled: r['cancelled'] as bool? ?? false,
  );

  bool get isFull => capacity != null && going >= capacity!;
  int? get spotsLeft =>
      capacity == null ? null : (capacity! - going).clamp(0, capacity!);
}

/// What staff type into the event form.
@freezed
abstract class EventDraft with _$EventDraft {
  const factory EventDraft({
    @Default('') String title,
    @Default('') String description,
    @Default('') String venue,
    @Default('') String city,
    @Default('') String url,
    int? capacity,
    DateTime? startsAt,
    DateTime? endsAt,
  }) = _EventDraft;
}

enum EventIssue { title, time, capacity, link }

@freezed
abstract class Announcement with _$Announcement {
  const factory Announcement({
    required String id,
    required String title,
    required String body,
    DateTime? createdAt,
    DateTime? expiresAt,
    String? authorName,
  }) = _Announcement;

  static Announcement fromRow(Map<String, dynamic> r) => Announcement(
    id: r['id'] as String,
    title: r['title'] as String,
    body: r['body'] as String,
    createdAt: _t(r['created_at']),
    expiresAt: _t(r['expires_at']),
    authorName: r['author_name'] as String?,
  );
}

/// The totals on the staff impact page. Counts only; no names.
@freezed
abstract class ImpactSummary with _$ImpactSummary {
  const factory ImpactSummary({
    @Default(30) int days,
    @Default(0) int activeMembers,
    @Default(0) int newMembers,
    @Default(0) int verifiedPlacements,
    @Default(0) int verifiedPlacementsPeriod,
    @Default(0) int openOpportunities,
    @Default(0) int referralsPeriod,
    @Default({}) Map<String, int> referralsByStatus,
    @Default(0) int questionsPeriod,
    @Default(0) int upcomingEvents,
    @Default(0) int rsvpsPeriod,
  }) = _ImpactSummary;

  static ImpactSummary fromJson(Map<String, dynamic> j) {
    int n(String k) => (j[k] as num?)?.toInt() ?? 0;
    return ImpactSummary(
      days: n('days'),
      activeMembers: n('active_members'),
      newMembers: n('new_members'),
      verifiedPlacements: n('verified_placements'),
      verifiedPlacementsPeriod: n('verified_placements_period'),
      openOpportunities: n('open_opportunities'),
      referralsPeriod: n('referrals_period'),
      referralsByStatus: {
        for (final e
            in ((j['referrals_by_status'] as Map?) ?? const {}).entries)
          e.key as String: (e.value as num).toInt(),
      },
      questionsPeriod: n('questions_period'),
      upcomingEvents: n('upcoming_events'),
      rsvpsPeriod: n('rsvps_period'),
    );
  }
}

@freezed
abstract class EventListState with _$EventListState {
  const factory EventListState({
    @Default(true) bool loading,
    @Default(false) bool past,
    @Default([]) List<EventItem> items,
    String? busyId,
    OpportunityError? error,
  }) = _EventListState;
}

@freezed
abstract class EventFormState with _$EventFormState {
  const factory EventFormState({
    @Default(false) bool saving,
    @Default(false) bool saved,
    @Default([]) List<EventIssue> issues,
    OpportunityError? error,
  }) = _EventFormState;
}

@freezed
abstract class AnnouncementState with _$AnnouncementState {
  const factory AnnouncementState({
    @Default(true) bool loading,
    @Default([]) List<Announcement> items,
    @Default(false) bool posted,
    OpportunityError? error,
  }) = _AnnouncementState;
}

@freezed
abstract class ImpactState with _$ImpactState {
  const factory ImpactState({
    @Default(true) bool loading,
    @Default(30) int days,
    ImpactSummary? summary,
    OpportunityError? error,
  }) = _ImpactState;
}
