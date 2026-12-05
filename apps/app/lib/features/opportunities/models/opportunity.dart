import 'package:freezed_annotation/freezed_annotation.dart';

part 'opportunity.freezed.dart';

enum OpportunityType {
  job,
  internship,
  scholarship,
  fellowship,
  hackathon;

  static OpportunityType fromDb(String? v) => OpportunityType.values
      .firstWhere((e) => e.name == v, orElse: () => OpportunityType.job);
}

/// The moderation state a poster sees on their own posts. [closed] is derived from closed_at.
enum PostStatus {
  pending,
  approved,
  rejected,
  flagged,
  removed,
  closed;

  static PostStatus fromDb(String? v, {bool closed = false}) => closed
      ? PostStatus.closed
      : PostStatus.values.firstWhere(
          (e) => e.name == v,
          orElse: () => PostStatus.pending,
        );
}

DateTime? _date(Object? v) => v == null ? null : DateTime.tryParse('$v');

/// One opportunity, from `opportunities_public` (everyone) or `my_opportunities()` (the poster,
/// with [status] and [rejectReason]).
@freezed
abstract class Opportunity with _$Opportunity {
  const factory Opportunity({
    required String id,
    required OpportunityType type,
    required String title,
    String? organization,
    String? description,
    @Default([]) List<String> skills,
    double? minCgpa,
    String? degree,
    String? location,
    bool? isRemote,
    @Default(false) bool hasReferral,
    DateTime? deadlineAt,
    String? applyUrl,
    String? applyEmail,
    DateTime? createdAt,
    @Default(false) bool isMine,
    @Default(PostStatus.approved) PostStatus status,
    String? rejectReason,
  }) = _Opportunity;

  static Opportunity fromRow(Map<String, dynamic> r) {
    final req = (r['requirements'] as Map?)?.cast<String, dynamic>() ?? const {};
    final closed = r['closed_at'] != null;
    return Opportunity(
      id: r['id'] as String,
      type: OpportunityType.fromDb(r['type'] as String?),
      title: r['title'] as String? ?? '',
      organization: r['organization'] as String?,
      description: r['description'] as String?,
      skills: ((req['skills'] as List?) ?? const []).whereType<String>().toList(),
      minCgpa: (req['min_cgpa'] as num?)?.toDouble(),
      degree: req['degree'] as String?,
      location: r['location'] as String?,
      isRemote: r['is_remote'] as bool?,
      hasReferral: (r['has_referral'] as bool?) ?? false,
      deadlineAt: _date(r['deadline_at']),
      applyUrl: r['apply_url'] as String?,
      applyEmail: r['apply_email'] as String?,
      createdAt: _date(r['created_at']),
      isMine: (r['is_mine'] as bool?) ?? r.containsKey('status'),
      status: r.containsKey('status')
          ? PostStatus.fromDb(r['status'] as String?, closed: closed)
          : PostStatus.approved,
      rejectReason: r['reject_reason'] as String?,
    );
  }
}
