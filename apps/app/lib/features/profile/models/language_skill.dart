import 'package:freezed_annotation/freezed_annotation.dart';

part 'language_skill.freezed.dart';

/// 1 basic, 2 good, 3 fluent.
enum LanguageLevel {
  basic(1),
  good(2),
  fluent(3);

  const LanguageLevel(this.value);
  final int value;

  static LanguageLevel fromInt(int? v) => LanguageLevel.values.firstWhere(
    (e) => e.value == v,
    orElse: () => LanguageLevel.good,
  );
}

@freezed
abstract class LanguageSkill with _$LanguageSkill {
  const factory LanguageSkill({
    String? id,
    String? name,
    @Default(LanguageLevel.good) LanguageLevel read,
    @Default(LanguageLevel.good) LanguageLevel write,
    @Default(LanguageLevel.good) LanguageLevel speak,
  }) = _LanguageSkill;

  static LanguageSkill fromRow(Map<String, dynamic> r) => LanguageSkill(
    id: r['id'] as String?,
    name: r['name'] as String?,
    read: LanguageLevel.fromInt((r['read_level'] as num?)?.toInt()),
    write: LanguageLevel.fromInt((r['write_level'] as num?)?.toInt()),
    speak: LanguageLevel.fromInt((r['speak_level'] as num?)?.toInt()),
  );
}
