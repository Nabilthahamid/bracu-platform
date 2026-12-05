import 'package:freezed_annotation/freezed_annotation.dart';

import 'opportunity.dart';

part 'queue_item.freezed.dart';

/// One post in the staff queue, with the scam hint. The score is a hint, never proof.
@freezed
abstract class QueueItem with _$QueueItem {
  const factory QueueItem({
    required String id,
    required OpportunityType type,
    required String title,
    String? organization,
    String? description,
    String? location,
    String? applyUrl,
    String? applyEmail,
    DateTime? deadlineAt,
    @Default(PostStatus.pending) PostStatus status,
    double? scamScore,
    @Default({}) Map<String, double> signals,
    String? posterName,
    @Default(0) int reportCount,
    DateTime? createdAt,
  }) = _QueueItem;

  static QueueItem fromRow(Map<String, dynamic> r) => QueueItem(
    id: r['id'] as String,
    type: OpportunityType.fromDb(r['type'] as String?),
    title: r['title'] as String? ?? '',
    organization: r['organization'] as String?,
    description: r['description'] as String?,
    location: r['location'] as String?,
    applyUrl: r['apply_url'] as String?,
    applyEmail: r['apply_email'] as String?,
    deadlineAt: r['deadline_at'] == null ? null : DateTime.tryParse('${r['deadline_at']}'),
    status: PostStatus.fromDb(r['status'] as String?),
    scamScore: (r['scam_score'] as num?)?.toDouble(),
    signals: {
      for (final e in ((r['signals'] as Map?) ?? const {}).entries)
        e.key as String: (e.value as num).toDouble(),
    },
    posterName: r['poster_name'] as String?,
    reportCount: (r['report_count'] as num?)?.toInt() ?? 0,
    createdAt: r['created_at'] == null ? null : DateTime.tryParse('${r['created_at']}'),
  );
}
