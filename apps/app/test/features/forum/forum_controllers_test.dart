import 'package:bracu_platform/features/forum/controllers/ask_controller.dart';
import 'package:bracu_platform/features/forum/controllers/forum_list_controller.dart';
import 'package:bracu_platform/features/forum/controllers/moderation_controller.dart';
import 'package:bracu_platform/features/forum/controllers/question_detail_controller.dart';
import 'package:bracu_platform/features/forum/models/answer.dart';
import 'package:bracu_platform/features/forum/models/comment.dart';
import 'package:bracu_platform/features/forum/models/forum_error.dart';
import 'package:bracu_platform/features/forum/models/forum_report.dart';
import 'package:bracu_platform/features/forum/models/forum_states.dart';
import 'package:bracu_platform/features/forum/models/tag.dart';
import 'package:bracu_platform/features/forum/repositories/forum_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_forum_repository.dart';

ProviderContainer containerFor(FakeForumRepository repo) {
  final c = ProviderContainer(
    overrides: [forumRepositoryProvider.overrideWithValue(repo)],
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
  group('ForumListController', () {
    FakeForumRepository repoWith(int n) => FakeForumRepository(
      questions: [for (var i = 0; i < n; i++) fakeQuestion('q$i', score: i)],
      tags: const [Tag(id: 't1', name: 'Career')],
    );

    test('load gets the tags and the first page', () async {
      final c = containerFor(repoWith(45));
      c.listen(forumListControllerProvider, (_, _) {});
      await c.read(forumListControllerProvider.notifier).load();
      final s = c.read(forumListControllerProvider);
      expect(s.items, hasLength(20));
      expect(s.tags.single.name, 'Career');
      expect(s.hasMore, isTrue);
      expect(s.loading, isFalse);
    });

    test('loadMore pages until the end', () async {
      final c = containerFor(repoWith(45));
      c.listen(forumListControllerProvider, (_, _) {});
      final n = c.read(forumListControllerProvider.notifier);
      await n.load();
      await n.loadMore();
      expect(c.read(forumListControllerProvider).items, hasLength(40));
      await n.loadMore();
      var s = c.read(forumListControllerProvider);
      expect(s.items, hasLength(45));
      expect(s.hasMore, isFalse);
      await n.loadMore(); // nothing more: no further call
      s = c.read(forumListControllerProvider);
      expect(s.items, hasLength(45));
    });

    test('search starts again from page one with the text', () async {
      final repo = repoWith(45);
      final c = containerFor(repo);
      c.listen(forumListControllerProvider, (_, _) {});
      final n = c.read(forumListControllerProvider.notifier);
      await n.load();
      await n.loadMore();
      await n.setQuery('  q4 ');
      expect(repo.calls.last, 'search:q4::newest:0');
      expect(c.read(forumListControllerProvider).items.map((q) => q.id), [
        'q4',
        'q40',
        'q41',
        'q42',
        'q43',
        'q44',
      ]);
    });

    test('a tag filter toggles on and off', () async {
      final repo = repoWith(3);
      final c = containerFor(repo);
      c.listen(forumListControllerProvider, (_, _) {});
      final n = c.read(forumListControllerProvider.notifier);
      await n.load();
      await n.setTag('t1');
      expect(c.read(forumListControllerProvider).tagId, 't1');
      expect(repo.calls.last, 'search::t1:newest:0');
      await n.setTag('t1');
      expect(c.read(forumListControllerProvider).tagId, isNull);
    });

    test('the sort tab changes the request', () async {
      final repo = repoWith(5);
      final c = containerFor(repo);
      c.listen(forumListControllerProvider, (_, _) {});
      final n = c.read(forumListControllerProvider.notifier);
      await n.load();
      await n.setSort(QuestionSort.top);
      expect(repo.calls.last, 'search:::top:0');
      expect(c.read(forumListControllerProvider).items.first.id, 'q4');
      await n.setSort(QuestionSort.unanswered);
      expect(repo.calls.last, 'search:::unanswered:0');
    });

    test('a failure is kept in state', () async {
      final repo = repoWith(2)..failNextWith = const NetworkProblem();
      final c = containerFor(repo);
      c.listen(forumListControllerProvider, (_, _) {});
      await c.read(forumListControllerProvider.notifier).load();
      final s = c.read(forumListControllerProvider);
      expect(s.error, isA<NetworkProblem>());
      expect(s.items, isEmpty);
      expect(s.loading, isFalse);
    });
  });

  group('AskController', () {
    test('live checks flag a short and a long title', () {
      final c = containerFor(FakeForumRepository());
      c.listen(askControllerProvider, (_, _) {});
      final n = c.read(askControllerProvider.notifier);
      n.validate('short', '');
      expect(c.read(askControllerProvider).issues, {AskIssue.titleTooShort});
      n.validate('x' * 251, '');
      expect(c.read(askControllerProvider).issues, {AskIssue.titleTooLong});
      n.validate('A title that is long enough', 'y' * 10001);
      expect(c.read(askControllerProvider).issues, {AskIssue.bodyTooLong});
      n.validate('A title that is long enough', 'ok');
      expect(c.read(askControllerProvider).issues, isEmpty);
    });

    test('more than five tags is flagged', () {
      final c = containerFor(FakeForumRepository());
      c.listen(askControllerProvider, (_, _) {});
      final n = c.read(askControllerProvider.notifier);
      for (var i = 0; i < 6; i++) {
        n.toggleTag('t$i');
      }
      expect(
        c.read(askControllerProvider).issues,
        contains(AskIssue.tooManyTags),
      );
      n.toggleTag('t5');
      expect(
        c.read(askControllerProvider).issues,
        isNot(contains(AskIssue.tooManyTags)),
      );
    });

    test('an invalid question is not sent', () async {
      final repo = FakeForumRepository();
      final c = containerFor(repo);
      c.listen(askControllerProvider, (_, _) {});
      final id = await c
          .read(askControllerProvider.notifier)
          .submit(title: 'short', body: '', isAnonymous: false);
      expect(id, isNull);
      expect(repo.calls, isEmpty);
      expect(
        c.read(askControllerProvider).issues,
        contains(AskIssue.titleTooShort),
      );
    });

    test(
      'a valid question is sent trimmed, with its tags and anonymity',
      () async {
        final repo = FakeForumRepository();
        final c = containerFor(repo);
        c.listen(askControllerProvider, (_, _) {});
        final n = c.read(askControllerProvider.notifier);
        n.toggleTag('t1');
        final id = await n.submit(
          title: '  How do I find an internship?  ',
          body: '   ',
          isAnonymous: true,
        );
        expect(id, 'new-1');
        expect(
          repo.calls.single,
          'postQuestion:How do I find an internship?:t1:true',
        );
        expect(c.read(askControllerProvider).createdId, 'new-1');
      },
    );

    test('the daily limit comes back as RateLimited', () async {
      final repo = FakeForumRepository()..failNextWith = const RateLimited();
      final c = containerFor(repo);
      c.listen(askControllerProvider, (_, _) {});
      final id = await c
          .read(askControllerProvider.notifier)
          .submit(
            title: 'A title that is long enough',
            body: '',
            isAnonymous: false,
          );
      expect(id, isNull);
      expect(c.read(askControllerProvider).error, isA<RateLimited>());
      expect(c.read(askControllerProvider).submitting, isFalse);
    });
  });

  group('QuestionDetailController', () {
    FakeForumRepository repo({bool mine = false}) => FakeForumRepository(
      questions: [fakeQuestion('q1', mine: mine)],
      answers: const [
        Answer(id: 'a1', questionId: 'q1', body: 'First'),
        Answer(id: 'a2', questionId: 'q1', body: 'Second'),
      ],
      comments: const [
        Comment(id: 'c1', targetKind: 'question', targetId: 'q1', body: 'c'),
        Comment(id: 'c2', targetKind: 'answer', targetId: 'a2', body: 'd'),
      ],
    );

    ProviderContainer open(FakeForumRepository r) {
      final c = containerFor(r);
      c.listen(questionDetailControllerProvider('q1'), (_, _) {});
      return c;
    }

    test('load gathers the question, answers and grouped comments', () async {
      final c = open(repo());
      await c.read(questionDetailControllerProvider('q1').notifier).load();
      final s = c.read(questionDetailControllerProvider('q1'));
      expect(s.question?.id, 'q1');
      expect(s.answers, hasLength(2));
      expect(s.comments['q1'], hasLength(1));
      expect(s.comments['a2'], hasLength(1));
      expect(s.loading, isFalse);
    });

    test('a missing question ends as NotFound', () async {
      final c = containerFor(repo());
      c.listen(questionDetailControllerProvider('nope'), (_, _) {});
      await c.read(questionDetailControllerProvider('nope').notifier).load();
      expect(
        c.read(questionDetailControllerProvider('nope')).error,
        isA<NotFound>(),
      );
    });

    test('voting twice the same way takes the vote back', () async {
      final r = repo();
      final c = open(r);
      final n = c.read(questionDetailControllerProvider('q1').notifier);
      await n.load();
      await n.vote('answer', 'a1', 1);
      expect(
        c.read(questionDetailControllerProvider('q1')).answers.first.myVote,
        1,
      );
      await n.vote('answer', 'a1', 1);
      expect(
        c.read(questionDetailControllerProvider('q1')).answers.first.myVote,
        isNull,
      );
      expect(r.calls, ['vote:answer:a1:1', 'vote:answer:a1:0']);
    });

    test('changing a vote sends the new value', () async {
      final r = repo();
      final c = open(r);
      final n = c.read(questionDetailControllerProvider('q1').notifier);
      await n.load();
      await n.vote('question', 'q1', 1);
      await n.vote('question', 'q1', -1);
      expect(r.calls, ['vote:question:q1:1', 'vote:question:q1:-1']);
      expect(
        c.read(questionDetailControllerProvider('q1')).question?.myVote,
        -1,
      );
    });

    test('accepting an answer reloads with it accepted', () async {
      final r = repo(mine: true);
      final c = open(r);
      final n = c.read(questionDetailControllerProvider('q1').notifier);
      await n.load();
      expect(await n.accept('a2'), isTrue);
      final s = c.read(questionDetailControllerProvider('q1'));
      expect(s.question?.acceptedAnswerId, 'a2');
      expect(s.answers.first.id, 'a2'); // accepted answer is listed first
      expect(s.answers.first.isAccepted, isTrue);
    });

    test('a refused action is mapped and the page stays', () async {
      final r = repo();
      final c = open(r);
      final n = c.read(questionDetailControllerProvider('q1').notifier);
      await n.load();
      r.failNextWith = const NotAllowed();
      expect(await n.accept('a1'), isFalse);
      final s = c.read(questionDetailControllerProvider('q1'));
      expect(s.error, isA<NotAllowed>());
      expect(s.question, isNotNull);
      expect(s.busy, isFalse);
    });

    test('a vote error is mapped', () async {
      final r = repo();
      final c = open(r);
      final n = c.read(questionDetailControllerProvider('q1').notifier);
      await n.load();
      r.failNextWith = const NotAllowed();
      await n.vote('question', 'q1', 1);
      expect(
        c.read(questionDetailControllerProvider('q1')).error,
        isA<NotAllowed>(),
      );
    });

    test('posting an answer and a comment reloads', () async {
      final r = repo();
      final c = open(r);
      final n = c.read(questionDetailControllerProvider('q1').notifier);
      await n.load();
      await n.postAnswer('My answer');
      await n.postComment('question', 'q1', 'Nice');
      final s = c.read(questionDetailControllerProvider('q1'));
      expect(s.answers, hasLength(3));
      expect(s.comments['q1'], hasLength(2));
    });

    test('report sets a notice; a repeat report is Invalid', () async {
      final r = repo();
      final c = open(r);
      final n = c.read(questionDetailControllerProvider('q1').notifier);
      await n.load();
      expect(await n.report('answer', 'a1', 'spam'), isTrue);
      expect(
        c.read(questionDetailControllerProvider('q1')).notice,
        ForumNotice.reported,
      );
      r.failNextWith = const Invalid('already_reported');
      expect(await n.report('answer', 'a1', 'spam'), isFalse);
      expect(
        (c.read(questionDetailControllerProvider('q1')).error as Invalid)
            .reason,
        'already_reported',
      );
    });
  });

  group('ModerationController', () {
    FakeForumRepository repo() => FakeForumRepository(
      reports: const [
        ForumReport(
          reportId: 'r1',
          targetKind: 'question',
          targetId: 'q1',
          questionId: 'q1',
          snippet: 'bad',
          isAnonymous: true,
          reportCount: 3,
        ),
        ForumReport(reportId: 'r2', targetKind: 'answer', targetId: 'a1'),
      ],
    );

    test('load lists the queue', () async {
      final c = containerFor(repo());
      c.listen(moderationControllerProvider, (_, _) {});
      await c.read(moderationControllerProvider.notifier).load();
      expect(c.read(moderationControllerProvider).items, hasLength(2));
    });

    test('resolve sends the action and drops the item', () async {
      final r = repo();
      final c = containerFor(r);
      c.listen(moderationControllerProvider, (_, _) {});
      final n = c.read(moderationControllerProvider.notifier);
      await n.load();
      await n.resolve('r1', 'remove', note: 'spam');
      expect(r.calls, ['resolve:r1:remove:spam']);
      final s = c.read(moderationControllerProvider);
      expect(s.items.map((i) => i.reportId), ['r2']);
      expect(s.notice, ForumNotice.resolved);
    });

    test('reveal keeps the name for that question', () async {
      final r = repo();
      final c = containerFor(r);
      c.listen(moderationControllerProvider, (_, _) {});
      await c.read(moderationControllerProvider.notifier).reveal('q1');
      expect(
        c.read(moderationControllerProvider).revealed['q1'],
        'Fake Student Two',
      );
      expect(r.calls, ['reveal:q1']);
    });

    test('a student gets NotAllowed and sees nothing', () async {
      final r = repo()..failNextWith = const NotAllowed();
      final c = containerFor(r);
      c.listen(moderationControllerProvider, (_, _) {});
      await c.read(moderationControllerProvider.notifier).load();
      final s = c.read(moderationControllerProvider);
      expect(s.error, isA<NotAllowed>());
      expect(s.items, isEmpty);
    });

    test('saveTag adds a tag', () async {
      final r = repo();
      final c = containerFor(r);
      c.listen(moderationControllerProvider, (_, _) {});
      final n = c.read(moderationControllerProvider.notifier);
      await n.saveTag(' Scholarships ');
      expect(r.calls, ['saveTag:Scholarships:true']);
      expect(
        c.read(moderationControllerProvider).tags.single.name,
        'Scholarships',
      );
    });
  });
}
