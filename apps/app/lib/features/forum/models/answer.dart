import 'package:freezed_annotation/freezed_annotation.dart';

part 'answer.freezed.dart';

/// One row of the `answers_public` view.
@freezed
abstract class Answer with _$Answer {
  const factory Answer({
    required String id,
    required String questionId,
    required String body,
    @Default(0) int score,
    @Default(false) bool isAccepted,
    DateTime? createdAt,
    DateTime? editedAt,
    String? authorName,
    String? authorRole,
    @Default(false) bool isMine,
    int? myVote,
  }) = _Answer;

  static Answer fromRow(Map<String, dynamic> r) => Answer(
    id: r['id'] as String,
    questionId: r['question_id'] as String,
    body: r['body'] as String,
    score: (r['score'] as num?)?.toInt() ?? 0,
    isAccepted: (r['is_accepted'] as bool?) ?? false,
    createdAt: DateTime.tryParse((r['created_at'] as String?) ?? ''),
    editedAt: DateTime.tryParse((r['edited_at'] as String?) ?? ''),
    authorName: r['author_name'] as String?,
    authorRole: r['author_role'] as String?,
    isMine: (r['is_mine'] as bool?) ?? false,
    myVote: (r['my_vote'] as num?)?.toInt(),
  );
}
