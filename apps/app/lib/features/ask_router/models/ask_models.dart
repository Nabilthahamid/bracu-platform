import 'package:flutter/foundation.dart';

DateTime _t(Object? v) => DateTime.parse(v as String).toLocal();
int _i(Object? v) => (v as num?)?.toInt() ?? 0;

/// What can go wrong with an Ask Router call.
enum AskError { notAllowed, consentRequired, weeklyLimit, alreadyAsked, notOpen, network, unknown }

/// The state of one question the person owns.
@immutable
class AskStatus {
  const AskStatus({this.status, this.offered = 0, this.accepted = 0, this.leftThisWeek = 3});

  /// null: not sent yet. queued | matched | no_match | failed.
  final String? status;
  final int offered;
  final int accepted;
  final int leftThisWeek;
  bool get sent => status != null;

  factory AskStatus.fromRow(Map<String, dynamic> r) => AskStatus(
    status: r['status'] as String?,
    offered: _i(r['offered']),
    accepted: _i(r['accepted']),
    leftThisWeek: _i(r['left_this_week']),
  );
}

/// One question offered to an alumnus. It never says who asked.
@immutable
class AskOffer {
  const AskOffer({
    required this.routeId,
    required this.questionId,
    required this.title,
    required this.reason,
    required this.status,
    required this.expiresAt,
  });
  final String routeId;
  final String questionId;
  final String title;
  final String reason;
  final String status; // offered | accepted | declined | expired
  final DateTime expiresAt;
  bool get isOpen => status == 'offered';

  /// Whole hours left to reply, never below zero.
  int hoursLeft(DateTime now) {
    final h = expiresAt.difference(now).inHours;
    return h < 0 ? 0 : h;
  }

  factory AskOffer.fromRow(Map<String, dynamic> r) => AskOffer(
    routeId: r['route_id'] as String,
    questionId: r['question_id'] as String,
    title: r['title'] as String,
    reason: (r['reason'] as String?) ?? '',
    status: r['status'] as String,
    expiresAt: _t(r['expires_at']),
  );
}

@immutable
class AskSettings {
  const AskSettings({this.mentoring = false, this.paused = false, this.weeklyLimit = 3, this.hasConsent = false});
  final bool mentoring;
  final bool paused;
  final int weeklyLimit;
  final bool hasConsent;

  /// Whether questions can reach this person at all.
  bool get receiving => mentoring && !paused && hasConsent;

  AskSettings copyWith({bool? mentoring, bool? paused, int? weeklyLimit}) => AskSettings(
    mentoring: mentoring ?? this.mentoring,
    paused: paused ?? this.paused,
    weeklyLimit: weeklyLimit ?? this.weeklyLimit,
    hasConsent: hasConsent,
  );

  factory AskSettings.fromRow(Map<String, dynamic> r) => AskSettings(
    mentoring: (r['mentoring'] as bool?) ?? false,
    paused: (r['paused'] as bool?) ?? false,
    weeklyLimit: _i(r['weekly_limit']),
    hasConsent: (r['has_consent'] as bool?) ?? false,
  );
}
