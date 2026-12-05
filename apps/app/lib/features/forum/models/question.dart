import 'package:freezed_annotation/freezed_annotation.dart';

import 'tag.dart';

part 'question.freezed.dart';

/// One row of the `questions_public` view. For an anonymous question the server sends no
/// author at all, so [authorName] and [authorRole] are null and there is nothing to leak.
@freezed
abstract class Question with _$Question {
  const factory Question({
    required String id,
    required String title,
    String? body,
    required String status,
    @Default(false) bool isAnonymous,
    @Default(0) int score,
    @Default(0) int answerCount,
    String? acceptedAnswerId,
    DateTime? createdAt,
    DateTime? editedAt,
    String? authorName,

    /// 'student' or 'alumnus'; null when the question is anonymous.
    String? authorRole,
    @Default(false) bool isMine,

    /// My own vote: 1, -1 or null.
    int? myVote,
    @Default([]) List<Tag> tags,
  }) = _Question;

  static Question fromRow(Map<String, dynamic> r) => Question(
    id: r['id'] as String,
    title: r['title'] as String,
    body: r['body'] as String?,
    status: (r['status'] as String?) ?? 'open',
    isAnonymous: (r['is_anonymous'] as bool?) ?? false,
    score: (r['score'] as num?)?.toInt() ?? 0,
    answerCount: (r['answer_count'] as num?)?.toInt() ?? 0,
    acceptedAnswerId: r['accepted_answer_id'] as String?,
    createdAt: DateTime.tryParse((r['created_at'] as String?) ?? ''),
    editedAt: DateTime.tryParse((r['edited_at'] as String?) ?? ''),
    authorName: r['author_name'] as String?,
    authorRole: r['author_role'] as String?,
    isMine: (r['is_mine'] as bool?) ?? false,
    myVote: (r['my_vote'] as num?)?.toInt(),
    tags: ((r['tags'] as List?) ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(Tag.fromRow)
        .toList(),
  );
}
