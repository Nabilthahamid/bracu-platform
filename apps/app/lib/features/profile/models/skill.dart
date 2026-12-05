import 'package:freezed_annotation/freezed_annotation.dart';

part 'skill.freezed.dart';

/// A skill in the shared catalogue.
@freezed
abstract class Skill with _$Skill {
  const factory Skill({required String id, required String name}) = _Skill;
  static Skill fromRow(Map<String, dynamic> r) =>
      Skill(id: (r['skill_id'] ?? r['id']) as String, name: r['name'] as String);
}

/// The three levels the app shows. The database stores 1 to 5; the app writes 1, 3 or 5.
enum SkillLevel {
  beginner(1),
  intermediate(3),
  expert(5);

  const SkillLevel(this.value);
  final int value;

  static SkillLevel fromInt(int? v) => switch (v) {
    null || 1 || 2 => SkillLevel.beginner,
    3 => SkillLevel.intermediate,
    _ => SkillLevel.expert,
  };
}

/// A skill a person has, with a level.
@freezed
abstract class UserSkill with _$UserSkill {
  const factory UserSkill({required Skill skill, int? level}) = _UserSkill;
}

const maxSkills = 30;
