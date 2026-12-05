import 'package:freezed_annotation/freezed_annotation.dart';

part 'candidate.freezed.dart';

/// An alumnus who can be asked for a referral. [reason] is `poster` or `colleague`.
@freezed
abstract class Candidate with _$Candidate {
  const factory Candidate({
    required String userId,
    String? fullName,
    String? headline,
    @Default('poster') String reason,
  }) = _Candidate;

  static Candidate fromRow(Map<String, dynamic> r) => Candidate(
    userId: r['user_id'] as String,
    fullName: r['full_name'] as String?,
    headline: r['headline'] as String?,
    reason: r['reason'] as String? ?? 'poster',
  );
}

/// A file the student uploaded that can go with a referral request.
@freezed
abstract class ResumeFile with _$ResumeFile {
  const factory ResumeFile({required String id, required String name, DateTime? createdAt}) =
      _ResumeFile;

  static ResumeFile fromRow(Map<String, dynamic> r) {
    final key = (r['storage_key'] as String?) ?? '';
    return ResumeFile(
      id: r['id'] as String,
      name: key.contains('/') ? key.split('/').last : key,
      createdAt: r['created_at'] == null ? null : DateTime.tryParse('${r['created_at']}'),
    );
  }
}
