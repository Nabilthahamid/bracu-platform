import 'package:freezed_annotation/freezed_annotation.dart';

part 'education.freezed.dart';

/// One academic qualification. [verified] is true only when OCSAR staff verified it; the
/// database sets it, never the app.
@freezed
abstract class Education with _$Education {
  const factory Education({
    String? id,
    String? institution,
    String? degree,
    String? program,
    String? field,
    int? startYear,
    int? endYear,
    @Default(false) bool isOngoing,

    /// 'cgpa' or 'class'.
    String? resultKind,
    double? cgpa,
    double? cgpaScale,
    String? resultClass,
    @Default(false) bool verified,
  }) = _Education;

  static Education fromRow(Map<String, dynamic> r) => Education(
    id: r['id'] as String?,
    institution: r['institution'] as String?,
    degree: r['degree'] as String?,
    program: r['program'] as String?,
    field: r['field'] as String?,
    startYear: (r['start_year'] as num?)?.toInt(),
    endYear: (r['end_year'] as num?)?.toInt(),
    isOngoing: (r['is_ongoing'] as bool?) ?? false,
    resultKind: r['result_kind'] as String?,
    cgpa: (r['gpa'] as num?)?.toDouble(),
    cgpaScale: (r['cgpa_scale'] as num?)?.toDouble(),
    resultClass: r['result_class'] as String?,
    verified: r['verified_at'] != null || r['verified'] == true,
  );
}
