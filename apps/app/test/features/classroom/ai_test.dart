import 'package:bracu_platform/features/classroom/controllers/ai_controllers.dart';
import 'package:bracu_platform/features/classroom/models/ai_models.dart';
import 'package:bracu_platform/features/classroom/models/assignment_error.dart';
import 'package:bracu_platform/features/classroom/models/quiz_models.dart';
import 'package:bracu_platform/features/classroom/repositories/ai_repository.dart';
import 'package:bracu_platform/features/classroom/views/ai_draft_card.dart';
import 'package:bracu_platform/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_ai_repository.dart';

ProviderContainer make(FakeAiRepository repo) {
  final c = ProviderContainer(overrides: [aiRepositoryProvider.overrideWithValue(repo)]);
  addTearDown(c.dispose);
  return c;
}

GradeDraftInfo ready({List<String> flags = const []}) =>
    GradeDraftInfo(id: 'd1', submissionId: 's1', status: 'ready', points: 7, feedback: 'ok', flags: flags);

void main() {
  group('settings', () {
    test('everything is off by default', () async {
      final repo = FakeAiRepository();
      final c = make(repo);
      await c.read(aiSettingsControllerProvider('c1').notifier).load();
      final s = c.read(aiSettingsControllerProvider('c1')).settings;
      expect([s.grading, s.quiz, s.study], [false, false, false]);
    });

    test('a refused change goes back', () async {
      final repo = FakeAiRepository()..failWith = const AsgNotAllowed();
      final c = make(repo);
      final ok = await c.read(aiSettingsControllerProvider('c1').notifier).change(const AiSettings(grading: true));
      expect(ok, false);
      expect(c.read(aiSettingsControllerProvider('c1')).settings.grading, false);
      expect(c.read(aiSettingsControllerProvider('c1')).error, isA<AsgNotAllowed>());
    });
  });

  group('grade draft', () {
    test('pointsOk checks the range', () {
      expect(GradeDraftController.pointsOk('5', 10), true);
      expect(GradeDraftController.pointsOk('11', 10), false);
      expect(GradeDraftController.pointsOk('-1', 10), false);
      expect(GradeDraftController.pointsOk('abc', 10), false);
    });

    test('request loads the draft; an accepted or rejected one is not shown', () async {
      final repo = FakeAiRepository();
      final c = make(repo);
      final ctl = c.read(gradeDraftControllerProvider('s1').notifier);
      expect(await ctl.request(), true);
      expect(c.read(gradeDraftControllerProvider('s1')).draft!.isWaiting, true);
      repo.gradeDraft = const GradeDraftInfo(id: 'd1', submissionId: 's1', status: 'rejected');
      await ctl.load();
      expect(c.read(gradeDraftControllerProvider('s1')).draft, isNull);
    });

    test('accept sends the teacher points, not the draft points', () async {
      final repo = FakeAiRepository()..gradeDraft = ready();
      final c = make(repo);
      final ctl = c.read(gradeDraftControllerProvider('s1').notifier);
      await ctl.load();
      expect(await ctl.accept(10, '9', ''), true);
      expect(repo.log, ['accept:9.0']);
      expect(c.read(gradeDraftControllerProvider('s1')).accepted, true);
    });

    test('accept refuses out-of-range points without calling the server', () async {
      final repo = FakeAiRepository()..gradeDraft = ready();
      final c = make(repo);
      final ctl = c.read(gradeDraftControllerProvider('s1').notifier);
      await ctl.load();
      expect(await ctl.accept(10, '11', ''), false);
      expect(repo.log, isEmpty);
      expect(c.read(gradeDraftControllerProvider('s1')).error, isA<AsgInvalid>());
    });

    test('accept does nothing while the draft is not ready', () async {
      final repo = FakeAiRepository()..gradeDraft = const GradeDraftInfo(id: 'd1', submissionId: 's1', status: 'queued');
      final c = make(repo);
      final ctl = c.read(gradeDraftControllerProvider('s1').notifier);
      await ctl.load();
      expect(await ctl.accept(10, '5', ''), false);
      expect(repo.log, isEmpty);
    });

    test('consent and limit errors reach the state', () async {
      final repo = FakeAiRepository()..failWith = const AsgConsentRequired();
      final c = make(repo);
      expect(await c.read(gradeDraftControllerProvider('s1').notifier).request(), false);
      expect(c.read(gradeDraftControllerProvider('s1')).error, isA<AsgConsentRequired>());
    });
  });

  group('quiz drafts', () {
    test('request checks the topic and count first', () async {
      final repo = FakeAiRepository();
      final c = make(repo);
      final ctl = c.read(quizRequestControllerProvider('c1').notifier);
      expect(await ctl.request('ab', 3, 'mcq'), isNull);
      expect(await ctl.request('Binary trees', 11, 'mcq'), isNull);
      expect(repo.log, isEmpty);
      expect(await ctl.request('Binary trees', 3, 'mcq'), 'qd1');
    });

    test('approve adds one question once', () async {
      final repo = FakeAiRepository()
        ..quiz = const AiQuizDraft(
          id: 'qd1',
          topic: 't',
          status: 'ready',
          questions: [AiQuestion(kind: QuestionKind.trueFalse, prompt: 'p', correct: 'true')],
        );
      final c = make(repo);
      final ctl = c.read(quizDraftControllerProvider('qd1').notifier);
      await ctl.load();
      expect(await ctl.approve(0), true);
      expect(await ctl.approve(0), false);
      expect(repo.log, ['approve:0']);
      expect(c.read(quizDraftControllerProvider('qd1')).draft!.approved, {0});
    });
  });

  group('study', () {
    test('check rejects short questions', () {
      expect(StudyController.check('hi'), isA<AsgInvalid>());
      expect(StudyController.check('What is a stack?'), isNull);
    });

    test('ask reloads the list', () async {
      final repo = FakeAiRepository();
      final c = make(repo);
      expect(await c.read(studyControllerProvider('c1').notifier).ask('What is a stack?'), true);
      expect(repo.log, ['ask']);
    });
  });

  group('AiDraftCard', () {
    Future<void> show(WidgetTester t, FakeAiRepository repo, {bool enabled = true}) => t.pumpWidget(
      ProviderScope(
        overrides: [aiRepositoryProvider.overrideWithValue(repo)],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: SingleChildScrollView(child: AiDraftCard(submissionId: 's1', maxPoints: 10, enabled: enabled))),
        ),
      ),
    );

    testWidgets('hidden when AI is off and no draft exists', (t) async {
      await show(t, FakeAiRepository(), enabled: false);
      await t.pumpAndSettle();
      expect(find.byKey(const Key('aiDraftCard')), findsNothing);
    });

    testWidgets('shows the AI banner, the points and the injection warning', (t) async {
      await show(t, FakeAiRepository()..gradeDraft = ready(flags: ['possible_injection']));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('aiBanner')), findsOneWidget);
      expect(find.byKey(const Key('aiInjection')), findsOneWidget);
      expect(find.byKey(const Key('aiAccept')), findsOneWidget);
    });

    testWidgets('accept calls the server once with the typed points', (t) async {
      final repo = FakeAiRepository()..gradeDraft = ready();
      await show(t, repo);
      await t.pumpAndSettle();
      await t.enterText(find.byKey(const Key('aiPoints')), '8');
      await t.tap(find.byKey(const Key('aiAccept')));
      await t.pumpAndSettle();
      expect(repo.log, ['accept:8.0']);
    });
  });
}
