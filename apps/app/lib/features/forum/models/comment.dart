import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment.freezed.dart';

/// One row of the `comments_public` view. [targetKind] is 'question' or 'answer'.
@freezed
abstract class Comment with _$Comment {
  const factory Comment({
    required String id,
    required String targetKind,
    required String targetId,
    required String body,
    DateTime? createdAt,
    DateTime? editedAt,
    String? authorName,
    String? authorRole,
    @Default(false) bool isMine,
  }) = _Comment;

  static Comment fromRow(Map<String, dynamic> r) => Comment(
    id: r['id'] as String,
    targetKind: r['target_kind'] as String,
    targetId: r['target_id'] as String,
    body: r['body'] as String,
    createdAt: DateTime.tryParse((r['created_at'] as String?) ?? ''),
    editedAt: DateTime.tryParse((r['edited_at'] as String?) ?? ''),
    authorName: r['author_name'] as String?,
    authorRole: r['author_role'] as String?,
    isMine: (r['is_mine'] as bool?) ?? false,
  );
}
