import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:bracu_platform/features/classroom/controllers/quiz_controllers.dart';
import 'package:bracu_platform/features/classroom/models/assignment_error.dart';
import 'package:bracu_platform/features/classroom/models/quiz_models.dart';
import 'package:bracu_platform/core/widgets/interactive_widgets.dart';
import 'package:bracu_platform/features/classroom/repositories/assignment_repository.dart';
import 'package:bracu_platform/features/classroom/repositories/classroom_repository.dart';
import 'package:bracu_platform/features/classroom/repositories/quiz_repository.dart';
import 'package:bracu_platform/features/staff/repositories/staff_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../helpers/fake_assignment_repository.dart';
import '../../helpers/fake_auth_repository.dart';
import '../../helpers/fake_classroom_repository.dart';
import '../../helpers/fake_quiz_repository.dart';
import '../../helpers/fake_staff_repository.dart';

ProviderContainer make(FakeQuizRepository repo) {
  final c = ProviderContainer(overrides: [quizRepositoryProvider.overrideWithValue(repo)]);
  addTearDown(c.dispose);
  return c;
}

QuizDraft draft({DateTime? closes, int minutes = 20, int attempts = 1, List<({String questionId, double points})>? items}) => QuizDraft(
  title: 'Quiz',
  instructions: '',
  durationMinutes: minutes,
  opensAt: DateTime.now().subtract(const Duration(hours: 1)),
  closesAt: closes ?? DateTime.now().add(const Duration(days: 1)),
  maxAttempts: attempts,
  items: items ?? [(questionId: 'q1', points: 2)],
);

AttemptQuestion aq(String id, QuestionKind k, {List<String> options = const [], String? mine}) =>
    AttemptQuestion(id: id, kind: k, prompt: 'Question $id', options: options, points: 2, myAnswer: mine);

void main() {
  group('server errors become assignment errors (quiz keys)', () {
    test('each quiz key maps', () {
      PostgrestException e(String m) => PostgrestException(message: m, code: '22023');
      expect(mapAssignmentError(e('not_open')), isA<AsgNotOpen>());
      expect(mapAssignmentError(e('attempts_used')), isA<AsgAttemptsUsed>());
      expect(mapAssignmentError(e('in_use')), isA<AsgInUse>());
      expect(mapAssignmentError(e('has_attempts')), isA<AsgInUse>());
      expect(mapAssignmentError(e('not_published')), isA<AsgNotPublished>());
      expect(mapAssignmentError(e('closed')), isA<AsgClosed>());
      expect((mapAssignmentError(e('invalid_options')) as AsgInvalid).field, 'options');
    });
  });

  group('lessons', () {
    test('lesson checks run before the server', () async {
      expect(LessonsController.checkLesson(title: '', kind: 'text', body: 'x')?.field, 'title');
      expect(LessonsController.checkLesson(title: 'T', kind: 'text', body: ' ')?.field, 'body');
      expect(LessonsController.checkLesson(title: 'T', kind: 'link', url: 'http://x.test')?.field, 'link');
      expect(LessonsController.checkLesson(title: 'T', kind: 'link', url: 'https://x.test/a'), isNull);
      final repo = FakeQuizRepository();
      final ctl = make(repo).read(lessonsControllerProvider('c1').notifier);
      expect(await ctl.addLesson('m1', title: 'T', kind: 'link', url: 'ftp://x'), isFalse);
      expect(repo.log, isEmpty);
      expect(await ctl.addLesson('m1', title: 'T', kind: 'text', body: 'Hello'), isTrue);
      expect(repo.log, ['lesson:T:text']);
    });

    test('ticking a lesson shows at once and goes back when the server refuses', () async {
      final repo = FakeQuizRepository()..failWith = const AsgNotFound();
      final c = make(repo);
      final ctl = c.read(lessonsControllerProvider('c1').notifier);
      await ctl.toggleDone('l1');
      expect(c.read(lessonsControllerProvider('c1')).done, isEmpty);
      expect(c.read(lessonsControllerProvider('c1')).error, isA<AsgNotFound>());
      await ctl.toggleDone('l1');
      expect(c.read(lessonsControllerProvider('c1')).done, {'l1'});
      expect(repo.log, ['done:l1:true']);
    });
  });

  group('question bank checks', () {
    test('multiple choice needs 2 to 6 filled options and a valid correct index', () {
      QuestionDraft mcq(List<String> o, String? c) => QuestionDraft(kind: QuestionKind.mcq, prompt: 'P', options: o, correct: c);
      expect(QuestionBankController.check(mcq(['a'], '0'))?.field, 'options');
      expect(QuestionBankController.check(mcq(['a', ''], '0'))?.field, 'options');
      expect(QuestionBankController.check(mcq(['a', 'b'], '2'))?.field, 'correct');
      expect(QuestionBankController.check(mcq(['a', 'b'], '1')), isNull);
    });
    test('true/false and short', () {
      expect(QuestionBankController.check(const QuestionDraft(kind: QuestionKind.trueFalse, prompt: 'P', correct: 'maybe'))?.field, 'correct');
      expect(QuestionBankController.check(const QuestionDraft(kind: QuestionKind.trueFalse, prompt: 'P', correct: 'true')), isNull);
      expect(QuestionBankController.check(const QuestionDraft(kind: QuestionKind.short, prompt: '')) ?.field, 'prompt');
      expect(QuestionBankController.check(const QuestionDraft(kind: QuestionKind.short, prompt: 'P')), isNull);
    });
    test('a bad question never reaches the server', () async {
      final repo = FakeQuizRepository();
      final ok = await make(repo).read(questionBankControllerProvider('c1').notifier).add(const QuestionDraft(kind: QuestionKind.mcq, prompt: 'P', options: ['a']));
      expect(ok, isFalse);
      expect(repo.log, isEmpty);
    });
  });

  group('quiz editor checks', () {
    test('a good draft passes', () => expect(QuizEditorController.check(draft()), isNull));
    test('the window, duration, attempts and items are checked', () {
      expect(QuizEditorController.check(draft(closes: DateTime.now().subtract(const Duration(hours: 2))))?.field, 'window');
      expect(QuizEditorController.check(draft(minutes: 0))?.field, 'duration');
      expect(QuizEditorController.check(draft(attempts: 9))?.field, 'attempts');
      expect(QuizEditorController.check(draft(items: []))?.field, 'items');
      expect(QuizEditorController.check(draft(items: [(questionId: 'q', points: 0)]))?.field, 'items');
    });
    test('save with publish sends both calls', () async {
      final repo = FakeQuizRepository();
      final ok = await make(repo).read(quizEditorControllerProvider.notifier).save('c1', draft(), publish: true);
      expect(ok, isTrue);
      expect(repo.log, ['createQuiz:Quiz:1', 'publishQuiz:newQuiz']);
    });
  });

  group('Start button rules', () {
    final now = DateTime.now();
    Future<QuizDetailState> load(Quiz q, {List<MyAttempt> mine = const []}) async {
      final repo = FakeQuizRepository()..quizList = [q]..mine = mine;
      final c = make(repo);
      await c.read(quizDetailControllerProvider(q.id).notifier).load(asTeacher: false);
      return c.read(quizDetailControllerProvider(q.id));
    }

    test('open quiz with attempts left: yes', () async => expect((await load(fakeQuiz('a'))).canStart(now), isTrue));
    test('closed quiz: no', () async => expect((await load(fakeQuiz('a', status: 'closed'))).canStart(now), isFalse));
    test('not open yet: no', () async => expect((await load(fakeQuiz('a', opens: now.add(const Duration(hours: 1)))) ).canStart(now), isFalse));
    test('after the closing time: no', () async => expect((await load(fakeQuiz('a', closes: now.subtract(const Duration(minutes: 1))))).canStart(now), isFalse));
    test('all attempts used: no', () async => expect((await load(fakeQuiz('a'), mine: [fakeAttempt('x')])).canStart(now), isFalse));
    test('a running attempt can be continued', () async {
      final s = await load(fakeQuiz('a'), mine: [fakeAttempt('x', status: 'in_progress')]);
      expect(s.running?.id, 'x');
      expect(s.canStart(now), isTrue);
    });
    test('the server can still say no', () async {
      final repo = FakeQuizRepository()..quizList = [fakeQuiz('a')]..failWith = const AsgAttemptsUsed();
      final c = make(repo);
      final ctl = c.read(quizDetailControllerProvider('a').notifier);
      expect(await ctl.start(), isNull);
      expect(c.read(quizDetailControllerProvider('a')).error, isA<AsgAttemptsUsed>());
    });
  });

  group('taking an attempt', () {
    test('time left never goes below zero', () {
      final due = DateTime(2027, 1, 1, 10);
      expect(RunAttemptController.remaining(due, DateTime(2027, 1, 1, 9, 59)), const Duration(minutes: 1));
      expect(RunAttemptController.remaining(due, DateTime(2027, 1, 1, 11)), Duration.zero);
    });

    test('an answer shows at once and is saved', () async {
      final repo = FakeQuizRepository()..questionList = [aq('q1', QuestionKind.mcq, options: ['a', 'b'])];
      final c = make(repo);
      final ctl = c.read(runAttemptControllerProvider('at1').notifier);
      await ctl.load(DateTime.now().add(const Duration(minutes: 5)));
      await ctl.answer('q1', '1');
      expect(c.read(runAttemptControllerProvider('at1')).answers['q1'], '1');
      expect(repo.log, ['save:q1:1']);
    });

    test('a failed save is flagged and the answer stays on screen', () async {
      final repo = FakeQuizRepository()..failSaveWith = const AsgNetwork();
      final c = make(repo);
      final ctl = c.read(runAttemptControllerProvider('at1').notifier);
      await ctl.answer('q1', 'x');
      final s = c.read(runAttemptControllerProvider('at1'));
      expect(s.saveFailed, isTrue);
      expect(s.answers['q1'], 'x');
    });

    test('an answer after the time is refused and the error shows', () async {
      final repo = FakeQuizRepository()..failSaveWith = const AsgClosed();
      final c = make(repo);
      await c.read(runAttemptControllerProvider('at1').notifier).answer('q1', 'x');
      expect(c.read(runAttemptControllerProvider('at1')).error, isA<AsgClosed>());
    });

    test('submit returns an unpublished result without points', () async {
      final repo = FakeQuizRepository();
      final c = make(repo);
      expect(await c.read(runAttemptControllerProvider('at1').notifier).submit(), isTrue);
      final r = c.read(runAttemptControllerProvider('at1')).result!;
      expect(r.published, isFalse);
      expect(r.points, isNull);
    });
  });

  group('review and grading short answers', () {
    ReviewRow row(String id, {QuestionKind k = QuestionKind.short, double? points, bool needs = true}) =>
        ReviewRow(questionId: id, kind: k, prompt: 'P', options: const [], maxPoints: 5, needsGrading: needs, points: points);

    test('totals add up', () async {
      final repo = FakeQuizRepository()..reviewRows = [row('a', points: 2, needs: false), row('b', points: 3, needs: false)];
      final c = make(repo);
      await c.read(reviewControllerProvider('at1').notifier).load();
      final s = c.read(reviewControllerProvider('at1'));
      expect(s.total, 5);
      expect(s.max, 10);
      expect(s.anyPending, isFalse);
    });

    test('points above the maximum never reach the server', () async {
      final repo = FakeQuizRepository()..reviewRows = [row('a')];
      final c = make(repo);
      final ctl = c.read(reviewControllerProvider('at1').notifier);
      await ctl.load();
      final r = c.read(reviewControllerProvider('at1')).rows.first;
      expect(await ctl.grade(r, '6', ''), isFalse);
      expect(repo.log, isEmpty);
      expect(await ctl.grade(r, '4', 'ok'), isTrue);
      expect(repo.log, ['gradeShort:a:4.0']);
    });

    test('a student asking for an unpublished result gets the error', () async {
      final repo = FakeQuizRepository()..failWith = const AsgNotPublished();
      final c = make(repo);
      await c.read(reviewControllerProvider('at1').notifier).load();
      expect(c.read(reviewControllerProvider('at1')).error, isA<AsgNotPublished>());
    });
  });

  group('screens', () {
    Future<void> open(WidgetTester t, String path, FakeQuizRepository repo, {String role = 'student'}) async {
      final assign = FakeAssignmentRepository();
      await t.pumpWidget(
        ProviderScope(
          overrides: [
            authRepositoryProvider.overrideWithValue(
              FakeAuthRepository(user: const SessionUser(id: 'u1', email: 'a@g.bracu.ac.bd', emailConfirmed: true)),
            ),
            staffRepositoryProvider.overrideWithValue(FakeStaffRepository(roles: {role})),
            classroomRepositoryProvider.overrideWithValue(FakeClassroomRepository(classes: [fakeClass('c1', role: role)])),
            assignmentRepositoryProvider.overrideWithValue(assign),
            examRepositoryProvider.overrideWithValue(assign),
            gradebookRepositoryProvider.overrideWithValue(assign),
            quizRepositoryProvider.overrideWithValue(repo),
          ],
          child: const App(),
        ),
      );
      await t.pumpAndSettle();
      GoRouter.of(t.element(find.byType(Scaffold).first)).go(path);
      await t.pumpAndSettle();
    }

    testWidgets('the attempt screen shows questions and no correct answers', (t) async {
      final repo = FakeQuizRepository()
        ..quizList = [fakeQuiz('z1')]
        ..mine = [fakeAttempt('at1', status: 'in_progress')]
        ..questionList = [aq('q1', QuestionKind.mcq, options: ['three', 'four']), aq('q2', QuestionKind.trueFalse), aq('q3', QuestionKind.short)];
      await open(t, '/classes/c1/quizzes/z1/attempt/at1', repo);
      expect(find.byKey(const Key('timeLeft')), findsOneWidget);
      expect(find.text('1. Question q1'), findsOneWidget);
      expect(find.byKey(const Key('opt-q1-1')), findsOneWidget);
      expect(find.byKey(const Key('short-q3')), findsOneWidget);
      expect(find.byWidgetPredicate((w) => w.key is ValueKey && '${(w.key as ValueKey).value}'.startsWith('correct-')), findsNothing);
      await t.tap(find.byKey(const Key('opt-q1-1')));
      await t.pump();
      expect(repo.log, contains('save:q1:1'));
    });

    testWidgets('after submit the result stays hidden until the teacher publishes', (t) async {
      final repo = FakeQuizRepository()
        ..quizList = [fakeQuiz('z1')]
        ..mine = [fakeAttempt('at1', status: 'in_progress')]
        ..questionList = [aq('q1', QuestionKind.trueFalse)];
      await open(t, '/classes/c1/quizzes/z1/attempt/at1', repo);
      await t.ensureVisible(find.byKey(const Key('submitAttempt')));
      await t.tap(find.byKey(const Key('submitAttempt')));
      await t.pumpAndSettle();
      await t.tap(find.byType(FilledButton).last);
      await t.pumpAndSettle();
      expect(find.byKey(const Key('attemptResult')), findsOneWidget);
      expect(find.textContaining('/'), findsNothing);
      expect(repo.log, contains('submit'));
    });

    testWidgets('a student does not see publish, close or results buttons', (t) async {
      final repo = FakeQuizRepository()..quizList = [fakeQuiz('z1')];
      await open(t, '/classes/c1/quizzes/z1', repo);
      expect(find.byKey(const Key('startQuiz')), findsOneWidget);
      expect(find.byKey(const Key('publishResults')), findsNothing);
      expect(find.byKey(const Key('closeQuiz')), findsNothing);
      expect(find.byKey(const Key('deleteQuiz')), findsNothing);
    });

    testWidgets('the Start button is off after the quiz is closed', (t) async {
      final repo = FakeQuizRepository()..quizList = [fakeQuiz('z1', status: 'closed')];
      await open(t, '/classes/c1/quizzes/z1', repo);
      expect(t.widget<BusyButton>(find.byKey(const Key('startQuiz'))).onPressed, isNull);
    });

    testWidgets('a teacher sees the question bank and new quiz buttons', (t) async {
      final repo = FakeQuizRepository()..quizList = [fakeQuiz('z1')];
      await open(t, '/classes/c1/quizzes', repo, role: 'teacher');
      expect(find.byKey(const Key('newQuiz')), findsOneWidget);
      expect(find.byKey(const Key('openQuestionBank')), findsOneWidget);
    });

    testWidgets('the new quiz form tells a teacher with no questions where to add them', (t) async {
      final repo = FakeQuizRepository();
      await open(t, '/classes/c1/quiz/new', repo, role: 'teacher');
      await t.scrollUntilVisible(find.byKey(const Key('qzOpenBank')), 200, scrollable: find.byType(Scrollable).first);
      expect(find.byKey(const Key('qzOpenBank')), findsOneWidget);
      expect(find.textContaining('question bank is empty'), findsOneWidget);
    });

    testWidgets('a student does not see them', (t) async {
      final repo = FakeQuizRepository()..quizList = [fakeQuiz('z1')];
      await open(t, '/classes/c1/quizzes', repo);
      expect(find.byKey(const Key('newQuiz')), findsNothing);
      expect(find.byKey(const Key('openQuestionBank')), findsNothing);
    });

    testWidgets('the review shows a correct answer only when the server sent one', (t) async {
      final repo = FakeQuizRepository()
        ..reviewRows = [
          const ReviewRow(questionId: 'r1', kind: QuestionKind.trueFalse, prompt: 'P1', options: [], maxPoints: 1, needsGrading: false, points: 1, myAnswer: 'true', correct: 'true'),
          const ReviewRow(questionId: 'r2', kind: QuestionKind.trueFalse, prompt: 'P2', options: [], maxPoints: 1, needsGrading: false, points: 0, myAnswer: 'true'),
        ];
      await open(t, '/classes/c1/quizzes/z1/review/at1', repo);
      expect(find.byKey(const Key('correct-r1')), findsOneWidget);
      expect(find.byKey(const Key('correct-r2')), findsNothing);
      expect(find.byKey(const Key('gradeSave-r1')), findsNothing);
    });
  });
}
