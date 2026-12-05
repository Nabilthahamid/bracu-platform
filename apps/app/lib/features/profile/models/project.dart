import 'package:freezed_annotation/freezed_annotation.dart';

part 'project.freezed.dart';

/// A project or achievement.
@freezed
abstract class Project with _$Project {
  const factory Project({
    String? id,
    String? title,
    String? link,
    String? description,
    int? year,
  }) = _Project;

  static Project fromRow(Map<String, dynamic> r) => Project(
    id: r['id'] as String?,
    title: r['title'] as String?,
    link: r['link'] as String?,
    description: r['description'] as String?,
    year: (r['year'] as num?)?.toInt(),
  );
}
