import 'package:bracu_platform/features/ask_router/controllers/ask_controllers.dart';
import 'package:bracu_platform/features/ask_router/models/ask_models.dart';
import 'package:bracu_platform/features/ask_router/repositories/ask_repository.dart';
import 'package:bracu_platform/features/ask_router/views/ask_alumni_card.dart';
import 'package:bracu_platform/features/ask_router/views/ask_inbox_screen.dart';
import 'package:bracu_platform/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class FakeAskRepository implements AskRepository {
  AskStatus value = const AskStatus();
  List<AskOffer> offers = [];
  AskSettings set = const AskSettings(mentoring: true, hasConsent: true);
  AskError? failWith;
  final log = <String>[];

  void _maybeFail() {
    final f = failWith;
    if (f != null) {
      failWith = null;
      throw f;
    }
  }

  @override
  Future<AskStatus> status(String questionId) async => value;
  @override
  Future<void> ask(String questionId) async {
    _maybeFail();
    log.add('ask');
    value = const AskStatus(status: 'queued', leftThisWeek: 2);
  }

  @override
  Future<List<AskOffer>> inbox() async => offers;
  @override
  Future<void> respond(String routeId, bool accept) async {
    _maybeFail();
    log.add('respond:$routeId:$accept');
    offers = [];
  }

  @override
  Future<AskSettings> settings() async => set;
  @override
  Future<void> saveSettings(AskSettings s) async {
    _maybeFail();
    log.add('save:${s.mentoring}:${s.paused}:${s.weeklyLimit}');
    set = s;
  }
}

AskOffer offer() => AskOffer(
  routeId: 'r1',
  questionId: 'q1',
  title: 'How do I prepare for an interview?',
  reason: 'Matches your skills: Python',
  status: 'offered',
  expiresAt: DateTime.now().add(const Duration(hours: 40)),
);

ProviderContainer make(FakeAskRepository repo) {
  final c = ProviderContainer(overrides: [askRepositoryProvider.overrideWithValue(repo)]);
  addTearDown(c.dispose);
  return c;
}

Future<void> show(WidgetTester t, FakeAskRepository repo, Widget child) async {
  await t.pumpWidget(
    ProviderScope(
      overrides: [askRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: child,
      ),
    ),
  );
  await t.pumpAndSettle();
}

void main() {
  test('hoursLeft never goes below zero', () {
    expect(offer().hoursLeft(DateTime.now().add(const Duration(days: 9))), 0);
  });

  test('receiving needs mentoring, no pause and consent', () {
    expect(const AskSettings(mentoring: true, hasConsent: true).receiving, true);
    expect(const AskSettings(mentoring: true).receiving, false);
    expect(const AskSettings(mentoring: true, hasConsent: true, paused: true).receiving, false);
  });

  test('a refused send keeps the error', () async {
    final repo = FakeAskRepository()..failWith = AskError.weeklyLimit;
    final c = make(repo);
    final ctl = c.read(askCardControllerProvider('q1').notifier);
    await ctl.load();
    expect(await ctl.send(), false);
    expect(c.read(askCardControllerProvider('q1')).error, AskError.weeklyLimit);
  });

  test('a refused setting goes back, and a bad limit is never sent', () async {
    final repo = FakeAskRepository();
    final c = make(repo);
    final ctl = c.read(askInboxControllerProvider.notifier);
    await ctl.load();
    expect(await ctl.save(repo.set.copyWith(weeklyLimit: 11)), false);
    expect(repo.log, isEmpty);
    repo.failWith = AskError.network;
    expect(await ctl.save(repo.set.copyWith(paused: true)), false);
    expect(c.read(askInboxControllerProvider).settings!.paused, false);
  });

  testWidgets('the student sends the question once', (t) async {
    final repo = FakeAskRepository();
    await show(t, repo, const Scaffold(body: AskAlumniCard(questionId: 'q1')));
    await t.tap(find.byKey(const Key('askSend')));
    await t.pumpAndSettle();
    expect(repo.log, ['ask']);
    expect(find.byKey(const Key('askSend')), findsNothing);
    expect(find.textContaining('Looking for the right people'), findsOneWidget);
  });

  testWidgets('without consent the card points to privacy settings', (t) async {
    final repo = FakeAskRepository()..failWith = AskError.consentRequired;
    await show(t, repo, const Scaffold(body: AskAlumniCard(questionId: 'q1')));
    await t.tap(find.byKey(const Key('askSend')));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('askPrivacy')), findsOneWidget);
  });

  testWidgets('an alumnus sees the reason and can decline', (t) async {
    final repo = FakeAskRepository()..offers = [offer()];
    await show(t, repo, const AskInboxScreen());
    expect(find.text('Matches your skills: Python'), findsOneWidget);
    await t.tap(find.byKey(const Key('decline-r1')));
    await t.pumpAndSettle();
    expect(repo.log, ['respond:r1:false']);
    expect(find.byKey(const Key('askEmpty')), findsOneWidget);
  });

  testWidgets('pause and weekly limit are saved', (t) async {
    final repo = FakeAskRepository();
    await show(t, repo, const AskInboxScreen());
    await t.tap(find.byKey(const Key('askPause')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const Key('askLess')));
    await t.pumpAndSettle();
    expect(repo.log, ['save:true:true:3', 'save:true:true:2']);
  });

  testWidgets('missing consent is shown to the alumnus', (t) async {
    await show(t, FakeAskRepository()..set = const AskSettings(mentoring: true), const AskInboxScreen());
    expect(find.byKey(const Key('askNeedConsent')), findsOneWidget);
  });
}
