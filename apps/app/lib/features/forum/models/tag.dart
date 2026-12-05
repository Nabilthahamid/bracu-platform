import 'package:freezed_annotation/freezed_annotation.dart';

part 'tag.freezed.dart';

/// A topic label on a question, such as "Internship". Staff add and retire tags.
@freezed
abstract class Tag with _$Tag {
  const factory Tag({
    required String id,
    required String name,
    @Default(true) bool isActive,
  }) = _Tag;

  static Tag fromRow(Map<String, dynamic> r) => Tag(
    id: r['id'] as String,
    name: r['name'] as String,
    isActive: (r['is_active'] as bool?) ?? true,
  );
}
