import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:bracu_platform/features/forum/models/answer.dart';
import 'package:bracu_platform/features/forum/models/forum_error.dart';
import 'package:bracu_platform/features/forum/models/forum_report.dart';
import 'package:bracu_platform/features/forum/models/tag.dart';
import 'package:bracu_platform/features/forum/repositories/forum_repository.dart';
import 'package:bracu_platform/features/staff/repositories/staff_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_auth_repository.dart';
import '../../helpers/fake_forum_repository.dart';
import '../../helpers/fake_staff_repository.dart';

Future<void> open(
  WidgetTester t,
  FakeForumRepository forum, {
  Set<String> roles = const {'student'},
  String? go,
}) async {
  t.view.physicalSize = const Size(900, 3000);
  t.view.devicePixelRatio = 1.0;
  addTearDown(t.view.reset);
  await t.pumpWidget(
    ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(
            user: const SessionUser(
              id: 'u1',
              email: 's@bracu.ac.bd',
              emailConfirmed: true,
            ),
          ),
        ),
        staffRepositoryProvider.overrideWithValue(
          FakeStaffRepository(roles: roles),
        ),
        forumRepositoryProvider.overrideWithValue(forum),
      ],
      child: const App(),
    ),
  );
  await t.pumpAndSettle();
  await t.tap(find.byKey(const Key('homeAuthButton')));
  await t.pumpAndSettle();
  if (go != null) {
    GoRouter.of(t.element(find.byKey(const Key('hubProfile')))).go(go);
    await t.pumpAndSettle();
  }
}

void main() {
  group('forum home', () {
    testWidgets('the hub opens the list, with tabs, tags and an ask button', (
      t,
    ) async {
      final forum = FakeForumRepository(
        questions: [fakeQuestion('q1'), fakeQuestion('q2', anonymous: true)],
        tags: const [Tag(id: 't1', name: 'Career')],
      );
      await open(t, forum);
      await t.tap(find.byKey(const Key('hubForum')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('forumTabs')), findsOneWidget);
      expect(find.byKey(const Key('question-q1')), findsOneWidget);
      expect(find.byKey(const Key('tag-t1')), findsOneWidget);
      expect(find.byKey(const Key('askFab')), findsOneWidget);
      // the anonymous question shows "Anonymous", not a name
      expect(find.text('Anonymous'), findsOneWidget);
    });

    testWidgets('an empty forum shows the empty state', (t) async {
      await open(t, FakeForumRepository(), go: '/forum');
      expect(find.byKey(const Key('forumEmpty')), findsOneWidget);
    });

    testWidgets('searching asks the server and can show no results', (t) async {
      final forum = FakeForumRepository(questions: [fakeQuestion('q1')]);
      await open(t, forum, go: '/forum');
      await t.enterText(find.byKey(const Key('forumSearch')), 'zzz');
      await t.testTextInput.receiveAction(TextInputAction.search);
      await t.pumpAndSettle();
      expect(forum.calls.last, 'search:zzz::newest:0');
      expect(find.byKey(const Key('forumEmpty')), findsOneWidget);
    });

    testWidgets('a failed load shows the error, and Try again recovers', (
      t,
    ) async {
      final forum = FakeForumRepository(questions: [fakeQuestion('q1')]);
      await open(t, forum);
      forum.failNextWith = const NetworkProblem();
      GoRouter.of(t.element(find.byKey(const Key('hubProfile')))).go('/forum');
      await t.pumpAndSettle();
      expect(find.byKey(const Key('forumError')), findsOneWidget);
      await t.tap(find.byKey(const Key('forumRetry')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('question-q1')), findsOneWidget);
    });
  });

  group('ask a question', () {
    testWidgets('shows the anonymous explanation and no private option', (
      t,
    ) async {
      await open(t, FakeForumRepository(), go: '/forum/ask');
      expect(
        find.text(
          'Other members will not see your name. Staff can see it if the question is reported.',
        ),
        findsOneWidget,
      );
      expect(find.byKey(const Key('askAnonymousSwitch')), findsOneWidget);
      expect(find.textContaining('rivate'), findsNothing);
    });

    testWidgets('a short title shows an error and sends nothing', (t) async {
      final forum = FakeForumRepository();
      await open(t, forum, go: '/forum/ask');
      await t.enterText(find.byKey(const Key('askTitleField')), 'short');
      await t.pump();
      expect(
        find.text('The title needs at least 10 characters.'),
        findsOneWidget,
      );
      await t.tap(find.byKey(const Key('askSubmit')));
      await t.pumpAndSettle();
      expect(forum.calls, isEmpty);
    });

    testWidgets('a valid anonymous question is posted and opens', (t) async {
      final forum = FakeForumRepository();
      await open(t, forum, go: '/forum/ask');
      await t.enterText(
        find.byKey(const Key('askTitleField')),
        'How do I find an internship?',
      );
      await t.tap(find.byKey(const Key('askAnonymousSwitch')));
      await t.pump();
      await t.tap(find.byKey(const Key('askSubmit')));
      await t.pumpAndSettle();
      expect(
        forum.calls.single,
        'postQuestion:How do I find an internship?::true',
      );
      expect(
        find.byKey(const Key('answerField')),
        findsOneWidget,
      ); // detail page
    });

    testWidgets('the daily limit shows a message', (t) async {
      final forum = FakeForumRepository();
      await open(t, forum, go: '/forum/ask');
      await t.enterText(
        find.byKey(const Key('askTitleField')),
        'How do I find an internship?',
      );
      forum.failNextWith = const RateLimited();
      await t.tap(find.byKey(const Key('askSubmit')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('askError')), findsOneWidget);
    });
  });

  group('question page', () {
    FakeForumRepository forumFor({required bool mine}) => FakeForumRepository(
      questions: [fakeQuestion('q1', mine: mine)],
      answers: const [
        Answer(
          id: 'a1',
          questionId: 'q1',
          body: 'Try small projects',
          authorName: 'Fake Alumna One',
          authorRole: 'alumnus',
        ),
      ],
    );

    testWidgets('the asker sees Accept on an answer', (t) async {
      final forum = forumFor(mine: true);
      await open(t, forum, go: '/forum/q1');
      expect(find.byKey(const Key('accept-a1')), findsOneWidget);
      await t.tap(find.byKey(const Key('accept-a1')));
      await t.pumpAndSettle();
      expect(forum.calls, contains('accept:q1:a1'));
      expect(find.byKey(const Key('accepted-a1')), findsOneWidget);
      expect(find.byKey(const Key('accept-a1')), findsNothing);
    });

    testWidgets('someone else does not see Accept', (t) async {
      await open(t, forumFor(mine: false), go: '/forum/q1');
      expect(find.text('Try small projects'), findsOneWidget);
      expect(find.byKey(const Key('accept-a1')), findsNothing);
    });

    testWidgets('an alumnus answer carries the Alumni badge', (t) async {
      await open(t, forumFor(mine: false), go: '/forum/q1');
      expect(find.byKey(const Key('alumniBadge')), findsOneWidget);
    });

    testWidgets('you cannot vote on your own question', (t) async {
      await open(t, forumFor(mine: true), go: '/forum/q1');
      final up = t.widget<IconButton>(find.byKey(const Key('voteUp-q1')));
      expect(up.onPressed, isNull);
    });

    testWidgets('voting sends the vote', (t) async {
      final forum = forumFor(mine: false);
      await open(t, forum, go: '/forum/q1');
      await t.tap(find.byKey(const Key('voteUp-a1')));
      await t.pumpAndSettle();
      expect(forum.calls, contains('vote:answer:a1:1'));
    });

    testWidgets('report asks for a reason and sends it', (t) async {
      final forum = forumFor(mine: false);
      await open(t, forum, go: '/forum/q1');
      await t.tap(find.byKey(const Key('menu-a1')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('report-a1')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('reason-spam')));
      await t.pumpAndSettle();
      expect(forum.calls, contains('report:answer:a1:spam'));
    });

    testWidgets('a missing question says it is gone', (t) async {
      await open(t, FakeForumRepository(), go: '/forum/nope');
      expect(find.byKey(const Key('detailError')), findsOneWidget);
    });

    testWidgets('posting an answer sends it', (t) async {
      final forum = forumFor(mine: false);
      await open(t, forum, go: '/forum/q1');
      await t.enterText(find.byKey(const Key('answerField')), 'My own answer');
      await t.ensureVisible(find.byKey(const Key('answerPost')));
      await t.tap(find.byKey(const Key('answerPost')));
      await t.pumpAndSettle();
      expect(forum.calls, contains('postAnswer:q1:My own answer'));
    });
  });

  group('moderation', () {
    FakeForumRepository queueRepo() => FakeForumRepository(
      reports: const [
        ForumReport(
          reportId: 'r1',
          targetKind: 'question',
          targetId: 'q1',
          questionId: 'q1',
          snippet: 'Reported text',
          isAnonymous: true,
          reportCount: 3,
          reasons: ['spam'],
        ),
      ],
    );

    testWidgets('a student does not see the tile and cannot open the page', (
      t,
    ) async {
      final forum = queueRepo();
      await open(t, forum);
      expect(find.byKey(const Key('hubModeration')), findsNothing);
      GoRouter.of(t.element(find.byKey(const Key('hubProfile'))))
          .go('/staff/moderation');
      await t.pumpAndSettle();
      expect(find.byKey(const Key('staffOnly')), findsOneWidget);
      expect(find.text('Reported text'), findsNothing);
      expect(forum.calls, isEmpty); // the queue was never even requested
    });

    testWidgets('staff see the queue, can remove, and can reveal with a log', (
      t,
    ) async {
      final forum = queueRepo();
      await open(t, forum, roles: {'ocsar_staff'});
      await t.tap(find.byKey(const Key('hubModeration')));
      await t.pumpAndSettle();
      expect(find.text('Reported text'), findsOneWidget);

      await t.tap(find.byKey(const Key('reveal-r1')));
      await t.pumpAndSettle();
      expect(find.textContaining('recorded in the audit log'), findsOneWidget);
      await t.tap(find.byKey(const Key('revealConfirm')));
      await t.pumpAndSettle();
      expect(forum.calls, contains('reveal:q1'));
      expect(find.byKey(const Key('revealed-r1')), findsOneWidget);

      await t.tap(find.byKey(const Key('remove-r1')));
      await t.pumpAndSettle();
      expect(forum.calls, contains('resolve:r1:remove:'));
      expect(find.byKey(const Key('modEmpty')), findsOneWidget);
    });
  });
}
