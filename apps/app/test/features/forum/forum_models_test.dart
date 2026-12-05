import 'package:bracu_platform/features/forum/models/answer.dart';
import 'package:bracu_platform/features/forum/models/forum_error.dart';
import 'package:bracu_platform/features/forum/models/forum_report.dart';
import 'package:bracu_platform/features/forum/models/question.dart';
import 'package:bracu_platform/features/forum/repositories/forum_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  group('Question.fromRow', () {
    test('a normal question keeps its author and tags', () {
      final q = Question.fromRow({
        'id': 'q1',
        'title': 'A long enough title',
        'body': 'b',
        'status': 'open',
        'is_anonymous': false,
        'score': 3,
        'answer_count': 2,
        'created_at': '2026-12-05T10:00:00Z',
        'author_name': 'Fake Name',
        'author_role': 'alumnus',
        'is_mine': true,
        'my_vote': 1,
        'tags': [
          {'id': 't1', 'name': 'Career'},
        ],
      });
      expect(q.authorName, 'Fake Name');
      expect(q.authorRole, 'alumnus');
      expect(q.isMine, isTrue);
      expect(q.myVote, 1);
      expect(q.answerCount, 2);
      expect(q.tags.single.name, 'Career');
    });

    test('an anonymous question has no author at all', () {
      final q = Question.fromRow({
        'id': 'q2',
        'title': 'An anonymous question',
        'status': 'open',
        'is_anonymous': true,
        'author_id': null,
        'author_name': null,
        'author_role': null,
        'tags': [],
      });
      expect(q.isAnonymous, isTrue);
      expect(q.authorName, isNull);
      expect(q.authorRole, isNull);
    });
  });

  test('Answer.fromRow reads the accepted flag', () {
    final a = Answer.fromRow({
      'id': 'a1',
      'question_id': 'q1',
      'body': 'x',
      'is_accepted': true,
      'score': 4,
    });
    expect(a.isAccepted, isTrue);
    expect(a.score, 4);
  });

  test('ForumReport.fromRow reads reasons and the anonymous flag', () {
    final r = ForumReport.fromRow({
      'report_id': 'r1',
      'target_kind': 'question',
      'target_id': 'q1',
      'question_id': 'q1',
      'snippet': 'text',
      'is_anonymous': true,
      'target_moderation': 'flagged',
      'report_count': 3,
      'reasons': ['spam', 'scam'],
    });
    expect(r.reportCount, 3);
    expect(r.reasons, ['spam', 'scam']);
    expect(r.isAnonymous, isTrue);
  });

  group('mapForumError', () {
    ForumError map(String message, [String? code]) =>
        mapForumError(PostgrestException(message: message, code: code));

    test('server keys become typed errors', () {
      expect(map('rate_limited', 'P0001'), isA<RateLimited>());
      expect(map('not_allowed', '42501'), isA<NotAllowed>());
      expect(map('not_found', 'P0002'), isA<NotFound>());
      expect((map('invalid_title', '22023') as Invalid).reason, 'title');
      expect(
        (map('invalid_already_reported', '22023') as Invalid).reason,
        'already_reported',
      );
    });

    test('a permission error with no key is NotAllowed', () {
      expect(
        map('permission denied for table questions', '42501'),
        isA<NotAllowed>(),
      );
    });

    test('a connection problem is NetworkProblem', () {
      expect(
        mapForumError(Exception('ClientException: failed')),
        isA<NetworkProblem>(),
      );
    });

    test('anything else is Unknown', () {
      expect(map('boom', 'XX000'), isA<Unknown>());
      expect(mapForumError(StateError('x')), isA<Unknown>());
    });

    test('a ForumError passes through', () {
      expect(mapForumError(const NotFound()), isA<NotFound>());
    });
  });
}
