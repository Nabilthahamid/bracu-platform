import 'package:bracu_platform/features/classroom/controllers/report_controllers.dart';
import 'package:bracu_platform/features/classroom/models/assignment_error.dart';
import 'package:bracu_platform/features/classroom/models/report_models.dart';
import 'package:bracu_platform/features/classroom/repositories/report_repository.dart';
import 'package:bracu_platform/features/classroom/views/attendance_screen.dart';
import 'package:bracu_platform/features/classroom/views/progress_screen.dart';
import 'package:bracu_platform/features/classroom/views/staff_counts_screen.dart';
import 'package:bracu_platform/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_report_repository.dart';

ProviderContainer make(FakeReportRepository repo) {
  final c = ProviderContainer(overrides: [reportRepositoryProvider.overrideWithValue(repo)]);
  addTearDown(c.dispose);
  return c;
}

Future<void> show(WidgetTester t, FakeReportRepository repo, Widget child) => t.pumpWidget(
  ProviderScope(
    overrides: [reportRepositoryProvider.overrideWithValue(repo)],
    child: MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  ),
);

void main() {
  group('attendance controller (teacher)', () {
    test('check validates title and minutes', () {
      expect(AttendanceController.check('', 10), isA<AsgInvalid>());
      expect(AttendanceController.check('Week 1', 0), isA<AsgInvalid>());
      expect(AttendanceController.check('Week 1', 121), isA<AsgInvalid>());
      expect(AttendanceController.check('Week 1', 10), isNull);
    });

    test('open sends nothing when the input is wrong', () async {
      final repo = FakeReportRepository();
      final c = make(repo);
      expect(await c.read(attendanceControllerProvider('c1').notifier).open('', 10), false);
      expect(repo.log, isEmpty);
    });

    test('open then close', () async {
      final repo = FakeReportRepository();
      final c = make(repo);
      final ctl = c.read(attendanceControllerProvider('c1').notifier);
      expect(await ctl.open(' Week 1 ', 10), true);
      expect(repo.log, ['open:Week 1:10']);
      expect(c.read(attendanceControllerProvider('c1')).open, isNotNull);
      expect(await ctl.close('1'), true);
      expect(c.read(attendanceControllerProvider('c1')).open, isNull);
    });

    test('a server refusal is kept', () async {
      final repo = FakeReportRepository()..failWith = const AsgAlreadyOpen();
      final c = make(repo);
      expect(await c.read(attendanceControllerProvider('c1').notifier).open('Week 1', 10), false);
      expect(c.read(attendanceControllerProvider('c1')).error, isA<AsgAlreadyOpen>());
    });

    test('setStatus reloads the roster', () async {
      final repo = FakeReportRepository()..rosterList = const [RosterRow(studentId: 's1', name: 'Fake One', status: 'late')];
      final c = make(repo);
      final ctl = c.read(attendanceControllerProvider('c1').notifier);
      expect(await ctl.setStatus('1', 's1', 'late'), true);
      expect(repo.log, ['set:s1:late']);
      expect(c.read(attendanceControllerProvider('c1')).roster.single.status, 'late');
    });
  });

  group('attendance controller (student)', () {
    test('an empty code is refused without a call', () async {
      final repo = FakeReportRepository();
      final c = make(repo);
      expect(await c.read(myAttendanceControllerProvider('c1').notifier).mark('1', '  '), false);
      expect(repo.log, isEmpty);
    });

    test('a wrong code reaches the state', () async {
      final repo = FakeReportRepository()..failWith = const AsgWrongCode();
      final c = make(repo);
      expect(await c.read(myAttendanceControllerProvider('c1').notifier).mark('1', 'ZZZZZ'), false);
      expect(c.read(myAttendanceControllerProvider('c1')).error, isA<AsgWrongCode>());
    });

    test('a right code marks', () async {
      final repo = FakeReportRepository();
      final c = make(repo);
      expect(await c.read(myAttendanceControllerProvider('c1').notifier).mark('1', 'ABCDE'), true);
      expect(repo.log, ['mark:ABCDE']);
      expect(c.read(myAttendanceControllerProvider('c1')).marked, true);
    });
  });

  group('progress and end of term', () {
    test('attendancePercent is null with no closed session', () {
      expect(const Progress().attendancePercent, isNull);
      expect(const Progress(sessionsTotal: 4, attended: 3).attendancePercent, 75);
    });

    test('a student loads their own summary, a teacher the class', () async {
      final repo = FakeReportRepository()
        ..my = const Progress(assignmentsTotal: 2, submitted: 1)
        ..students = const [Progress(name: 'Fake One'), Progress(name: 'Fake Two')];
      final c = make(repo);
      await c.read(progressControllerProvider('c1').notifier).load(writer: false);
      expect(c.read(progressControllerProvider('c1')).mine!.submitted, 1);
      await c.read(progressControllerProvider('c1').notifier).load(writer: true);
      expect(c.read(progressControllerProvider('c1')).students.length, 2);
    });

    test('end of term calls the server once', () async {
      final repo = FakeReportRepository();
      final c = make(repo);
      expect(await c.read(endOfTermControllerProvider('c1').notifier).run(), true);
      expect(repo.log, ['endOfTerm']);
    });

    test('a refused end of term keeps the error', () async {
      final repo = FakeReportRepository()..failWith = const AsgNotAllowed();
      final c = make(repo);
      expect(await c.read(endOfTermControllerProvider('c1').notifier).run(), false);
      expect(c.read(endOfTermControllerProvider('c1')).error, isA<AsgNotAllowed>());
    });
  });

  group('screens', () {
    testWidgets('teacher sees the code while a session is open', (t) async {
      final repo = FakeReportRepository()..sessionList = [fakeSession('1', open: true, code: 'QWERT')];
      await show(t, repo, const AttendanceScreen(classId: 'c1', canWrite: true));
      await t.pumpAndSettle();
      expect(find.text('QWERT'), findsOneWidget);
      expect(find.byKey(const Key('attOpen')), findsNothing);
    });

    testWidgets('student types the code and is marked', (t) async {
      final repo = FakeReportRepository()
        ..mine = [MyAttendanceRow(sessionId: '1', title: 'Week 1', openedAt: DateTime.now(), isOpen: true, status: 'pending')];
      await show(t, repo, const AttendanceScreen(classId: 'c1', canWrite: false));
      await t.pumpAndSettle();
      expect(find.text('QWERT'), findsNothing);
      await t.enterText(find.byKey(const Key('attCodeInput')), 'abcde');
      await t.tap(find.byKey(const Key('attMark')));
      await t.pumpAndSettle();
      expect(repo.log, ['mark:abcde']);
    });

    testWidgets('a student with no attendance data sees the empty text', (t) async {
      await show(t, FakeReportRepository(), const AttendanceScreen(classId: 'c1', canWrite: false));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('attCodeInput')), findsNothing);
    });

    testWidgets('progress shows "no published grades" when there are none', (t) async {
      await show(t, FakeReportRepository(), const ProgressScreen(classId: 'c1', canWrite: false));
      await t.pumpAndSettle();
      expect(find.textContaining('No published grades'), findsOneWidget);
    });

    testWidgets('staff counts show "fewer than 5" for a hidden number', (t) async {
      final repo = FakeReportRepository()..counts = const [StaffCount('students_in_classes', null), StaffCount('teachers', 12)];
      await show(t, repo, const StaffCountsScreen());
      await t.pumpAndSettle();
      expect(find.text('fewer than 5'), findsOneWidget);
      expect(find.text('12'), findsOneWidget);
    });
  });
}
