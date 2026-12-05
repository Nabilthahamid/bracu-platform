import 'package:freezed_annotation/freezed_annotation.dart';

part 'training.freezed.dart';

/// A training or certificate. [fileId] is an optional certificate in the private bucket.
@freezed
abstract class Training with _$Training {
  const factory Training({
    String? id,
    String? title,
    String? provider,
    int? year,
    String? fileId,
  }) = _Training;

  static Training fromRow(Map<String, dynamic> r) => Training(
    id: r['id'] as String?,
    title: r['title'] as String?,
    provider: r['provider'] as String?,
    year: (r['year'] as num?)?.toInt(),
    fileId: r['file_id'] as String?,
  );
}
