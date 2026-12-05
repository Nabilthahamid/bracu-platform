import 'package:freezed_annotation/freezed_annotation.dart';

part 'forum_report.freezed.dart';

/// One reported item in the staff queue (a row of `staff_report_queue()`). It holds the
/// reported text and never the author; revealing an author is a separate, logged call.
@freezed
abstract class ForumReport with _$ForumReport {
  const factory ForumReport({
    required String reportId,
    required String targetKind,
    required String targetId,
    String? questionId,
    @Default('') String snippet,
    @Default(false) bool isAnonymous,
    @Default('') String targetModeration,
    @Default(1) int reportCount,
    @Default([]) List<String> reasons,
  }) = _ForumReport;

  static ForumReport fromRow(Map<String, dynamic> r) => ForumReport(
    reportId: r['report_id'] as String,
    targetKind: r['target_kind'] as String,
    targetId: r['target_id'] as String,
    questionId: r['question_id'] as String?,
    snippet: (r['snippet'] as String?) ?? '',
    isAnonymous: (r['is_anonymous'] as bool?) ?? false,
    targetModeration: (r['target_moderation'] as String?) ?? '',
    reportCount: (r['report_count'] as num?)?.toInt() ?? 1,
    reasons: ((r['reasons'] as List?) ?? const []).whereType<String>().toList(),
  );
}
