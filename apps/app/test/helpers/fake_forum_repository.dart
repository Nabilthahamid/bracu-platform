import 'package:bracu_platform/features/forum/models/answer.dart';
import 'package:bracu_platform/features/forum/models/comment.dart';
import 'package:bracu_platform/features/forum/models/forum_error.dart';
import 'package:bracu_platform/features/forum/models/forum_report.dart';
import 'package:bracu_platform/features/forum/models/forum_states.dart';
import 'package:bracu_platform/features/forum/models/question.dart';
import 'package:bracu_platform/features/forum/models/tag.dart';
import 'package:bracu_platform/features/forum/repositories/forum_repository.dart';

/// In-memory stand-in for the forum. It records each call as text and can fail the next
/// call with a chosen [ForumError].
class FakeForumRepository implements ForumRepository {
  FakeForumRepository({
    List<Question>? questions,
    List<Answer>? answers,
    List<Comment>? comments,
    List<Tag>? tags,
    List<ForumReport>? reports,
    this.revealName = 'Fake Student Two',
  }) : allQuestions = questions ?? [],
       allAnswers = answers ?? [],
       allComments = comments ?? [],
       allTags = tags ?? [],
       queue = reports ?? [];

  List<Question> allQuestions;
  List<Answer> allAnswers;
  List<Comment> allComments;
  List<Tag> allTags;
  List<ForumReport> queue;
  String revealName;
  ForumError? failNextWith;
  final calls = <String>[];

  void _maybeFail() {
    final f = failNextWith;
    if (f != null) {
      failNextWith = null;
      throw f;
    }
  }

  @override
  Future<List<Tag>> tags({bool includeInactive = false}) async =>
      includeInactive ? allTags : allTags.where((t) => t.isActive).toList();

  @override
  Future<List<Question>> searchQuestions({
    String? query,
    String? tagId,
    QuestionSort sort = QuestionSort.newest,
    int limit = 20,
    int offset = 0,
  }) async {
    calls.add('search:${query ?? ''}:${tagId ?? ''}:${sort.name}:$offset');
    _maybeFail();
    var list = allQuestions.where((q) {
      if (query != null &&
          !q.title.toLowerCase().contains(query.toLowerCase())) {
        return false;
      }
      if (tagId != null && !q.tags.any((t) => t.id == tagId)) return false;
      if (sort == QuestionSort.unanswered && q.answerCount > 0) return false;
      return true;
    }).toList();
    if (sort == QuestionSort.top) list.sort((a, b) => b.score - a.score);
    list = list.skip(offset).take(limit).toList();
    return list;
  }

  @override
  Future<Question> question(String id) async {
    _maybeFail();
    final q = allQuestions.where((q) => q.id == id).firstOrNull;
    if (q == null) throw const NotFound();
    return q;
  }

  @override
  Future<List<Answer>> answers(String questionId) async {
    _maybeFail();
    final list = allAnswers.where((a) => a.questionId == questionId).toList();
    list.sort((a, b) => (b.isAccepted ? 1 : 0) - (a.isAccepted ? 1 : 0));
    return list;
  }

  @override
  Future<List<Comment>> comments(List<String> targetIds) async =>
      allComments.where((c) => targetIds.contains(c.targetId)).toList();

  @override
  Future<String> postQuestion({
    required String title,
    String? body,
    required List<String> tagIds,
    required bool isAnonymous,
  }) async {
    calls.add('postQuestion:$title:${tagIds.join(',')}:$isAnonymous');
    _maybeFail();
    final id = 'new-${allQuestions.length + 1}';
    allQuestions = [
      Question(
        id: id,
        title: title,
        body: body,
        status: 'open',
        isAnonymous: isAnonymous,
        isMine: true,
      ),
      ...allQuestions,
    ];
    return id;
  }

  @override
  Future<void> postAnswer(String questionId, String body) async {
    calls.add('postAnswer:$questionId:$body');
    _maybeFail();
    allAnswers = [
      ...allAnswers,
      Answer(
        id: 'a-new-${allAnswers.length}',
        questionId: questionId,
        body: body,
        isMine: true,
      ),
    ];
  }

  @override
  Future<void> postComment(
    String targetKind,
    String targetId,
    String body,
  ) async {
    calls.add('postComment:$targetKind:$targetId:$body');
    _maybeFail();
    allComments = [
      ...allComments,
      Comment(
        id: 'c-new-${allComments.length}',
        targetKind: targetKind,
        targetId: targetId,
        body: body,
        isMine: true,
      ),
    ];
  }

  @override
  Future<int> castVote(String targetKind, String targetId, int value) async {
    calls.add('vote:$targetKind:$targetId:$value');
    _maybeFail();
    return value; // the fake score is simply the vote
  }

  @override
  Future<void> acceptAnswer(String questionId, String answerId) async {
    calls.add('accept:$questionId:$answerId');
    _maybeFail();
    allAnswers = [
      for (final a in allAnswers) a.copyWith(isAccepted: a.id == answerId),
    ];
    allQuestions = [
      for (final q in allQuestions)
        q.id == questionId
            ? q.copyWith(acceptedAnswerId: answerId, status: 'answered')
            : q,
    ];
  }

  @override
  Future<void> editContent(String kind, String id, String newBody) async {
    calls.add('edit:$kind:$id:$newBody');
    _maybeFail();
  }

  @override
  Future<void> deleteContent(String kind, String id) async {
    calls.add('delete:$kind:$id');
    _maybeFail();
  }

  @override
  Future<void> reportContent(
    String targetKind,
    String targetId,
    String reason, {
    String? detail,
  }) async {
    calls.add('report:$targetKind:$targetId:$reason');
    _maybeFail();
  }

  @override
  Future<List<ForumReport>> reportQueue() async {
    _maybeFail();
    return List.of(queue);
  }

  @override
  Future<void> resolveReport(
    String reportId,
    String action, {
    String? note,
  }) async {
    calls.add('resolve:$reportId:$action:${note ?? ''}');
    _maybeFail();
    queue = queue.where((r) => r.reportId != reportId).toList();
  }

  @override
  Future<String?> revealAuthor(String questionId) async {
    calls.add('reveal:$questionId');
    _maybeFail();
    return revealName;
  }

  @override
  Future<void> saveTag(String name, {bool isActive = true}) async {
    calls.add('saveTag:$name:$isActive');
    _maybeFail();
    allTags = [
      ...allTags.where((t) => t.name != name),
      Tag(id: 't-$name', name: name, isActive: isActive),
    ];
  }
}

Question fakeQuestion(
  String id, {
  String? title,
  bool mine = false,
  bool anonymous = false,
  int answers = 0,
  int score = 0,
  List<Tag> tags = const [],
}) => Question(
  id: id,
  title: title ?? 'Question number $id here',
  body: 'Body of $id',
  status: 'open',
  isAnonymous: anonymous,
  isMine: mine,
  answerCount: answers,
  score: score,
  authorName: anonymous ? null : 'Fake Author',
  authorRole: anonymous ? null : 'student',
  tags: tags,
);
