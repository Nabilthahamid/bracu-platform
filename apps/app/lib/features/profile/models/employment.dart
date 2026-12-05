import 'package:freezed_annotation/freezed_annotation.dart';

part 'employment.freezed.dart';

DateTime? _date(Object? v) => v == null ? null : DateTime.tryParse('$v');

/// One job. [description] holds the responsibilities (up to 500 characters).
@freezed
abstract class Employment with _$Employment {
  const factory Employment({
    String? id,
    String? title,
    String? companyName,
    String? department,
    DateTime? startDate,
    DateTime? endDate,
    @Default(false) bool isCurrent,
    String? description,
  }) = _Employment;

  static Employment fromRow(Map<String, dynamic> r) => Employment(
    id: r['id'] as String?,
    title: r['title'] as String?,
    companyName:
        r['company_name'] as String? ??
        (r['companies'] as Map<String, dynamic>?)?['name'] as String?,
    department: r['department'] as String?,
    startDate: _date(r['start_date']),
    endDate: _date(r['end_date']),
    isCurrent: (r['is_current'] as bool?) ?? false,
    description: r['description'] as String?,
  );
}
