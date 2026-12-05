import 'package:freezed_annotation/freezed_annotation.dart';

part 'reference.freezed.dart';

/// A person who can vouch for you. Only you and OCSAR staff can ever read it.
@freezed
abstract class Reference with _$Reference {
  const factory Reference({
    String? id,
    String? name,
    String? position,
    String? organization,
    String? relation,
    String? contact,
  }) = _Reference;

  static Reference fromRow(Map<String, dynamic> r) => Reference(
    id: r['id'] as String?,
    name: r['name'] as String?,
    position: r['position'] as String?,
    organization: r['organization'] as String?,
    relation: r['relation'] as String?,
    contact: r['contact'] as String?,
  );
}
