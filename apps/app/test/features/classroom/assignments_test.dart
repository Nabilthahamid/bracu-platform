import 'dart:typed_data';

import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/core/files/file_picker_service.dart';
import 'package:bracu_platform/core/widgets/interactive_widgets.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:bracu_platform/features/classroom/controllers/assignment_controllers.dart';
import 'package:bracu_platform/features/classroom/models/assignment_error.dart';
import 'package:bracu_platform/features/classroom/models/assignment_models.dart';
import 'package:bracu_platform/features/classroom/repositories/assignment_repository.dart';
import 'package:bracu_platform/features/classroom/repositories/classroom_repository.dart';
import 'package:bracu_platform/features/staff/repositories/staff_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../helpers/fake_assignment_repository.dart';
import '../../helpers/fake_auth_repository.dart';
import '../../helpers/fake_classroom_repository.dart';
import '../../helpers/fake_staff_repository.dart';

ProviderContainer make(FakeAssignmentRepository repo) {
  final c = ProviderContainer(overrides: [
    assignmentRepositoryProvider.overrideWithValue(repo),
    examRepositoryProvider.overrideWithValue(repo),
    gradebookRepositoryProvider.overrideWithValue(repo),
  ]);
  addTearDown(c.dispose);
  return c;
}

AssignmentDraft draft({double max = 10, List<({String label, double maxPoints})> rubric = const [], DateTime? due}) =>
    AssignmentDraft(
      title: 'HW',
      instructions: 'Do it',
      dueAt: due ?? DateTime.now().add(const Duration(days: 1)),
      maxPoints: max,
      rubric: rubric,
    );

void main() {
  group('server errors become assignment errors', () {
    test('each key maps to its own error', () {
      PostgrestException e(String m, [String? code]) => PostgrestException(message: m, code: code);
      expect(mapAssignmentError(e('closed', '22023')), isA<AsgClosed>());
      expect(mapAssignmentError(e('late_not_allowed', '22023')), isA<AsgLateNotAllowed>());
      expect(mapAssignmentError(e('invalid_file', '22023')), isA<AsgFileRejected>());
      expect(mapAssignmentError(e('already_submitted', '22023')), isA<AsgAlreadySubmitted>());
      expect(mapAssignmentError(e('already_graded', '22023')), isA<AsgAlreadySubmitted>());
      expect(mapAssignmentError(e('not_allowed', '42501')), isA<AsgNotAllowed>());
      expect(mapAssignmentError(e('class_archived', '22023')), isA<AsgArchived>());
      expect((mapAssignmentError(e('invalid_points', '22023')) as AsgInvalid).field, 'points');
    });
  });

  group('editor checks', () {
    test('a good draft passes', () => expect(AssignmentEditorController.check(draft(), isNew: true), isNull));
    test('a past due date is refused for a new assignment', () {
      final p = AssignmentEditorController.check(draft(due: DateTime.now().subtract(const Duration(hours: 1))), isNew: true);
      expect(p?.field, 'due');
    });
    test('the rubric must add up to the maximum', () {
      final bad = draft(rubric: [(label: 'A', maxPoints: 4)]);
      expect(AssignmentEditorController.check(bad, isNew: true)?.field, 'rubric');
      final ok = draft(rubric: [(label: 'A', maxPoints: 6), (label: 'B', maxPoints: 4)]);
      expect(AssignmentEditorController.check(ok, isNew: true), isNull);
    });
    test('points must be above 0', () => expect(AssignmentEditorController.check(draft(max: 0), isNew: true)?.field, 'max_points'));

    test('save calls the server only when the checks pass', () async {
      final repo = FakeAssignmentRepository();
      final c = make(repo);
      final ctl = c.read(assignmentEditorControllerProvider.notifier);
      expect(await ctl.save('c1', draft(max: 0)), isFalse);
      expect(repo.log, isEmpty);
      expect(await ctl.save('c1', draft()), isTrue);
      expect(repo.log, ['create:HW']);
    });
  });

  group('submitting', () {
    test('a text answer is submitted and a receipt is kept', () async {
      final repo = FakeAssignmentRepository()..items = [fakeAssignment('a1')];
      final c = make(repo);
      final s = c.read(submissionControllerProvider('a1').notifier);
      await s.load();
      expect(await s.submit('My answer'), isTrue);
      expect(c.read(submissionControllerProvider('a1')).receipt?.version, 1);
      expect(repo.log, ['submit:My answer:0']);
    });

    test('an empty answer is refused without a server call', () async {
      final repo = FakeAssignmentRepository()..items = [fakeAssignment('a1')];
      final c = make(repo);
      final s = c.read(submissionControllerProvider('a1').notifier);
      await s.load();
      expect(await s.submit('   '), isFalse);
      expect((c.read(submissionControllerProvider('a1')).error as AsgInvalid).field, 'submission');
      expect(repo.log, isEmpty);
    });

    test('a late-work refusal from the server shows as LateNotAllowed', () async {
      final repo = FakeAssignmentRepository()..items = [fakeAssignment('a1')];
      final c = make(repo);
      final s = c.read(submissionControllerProvider('a1').notifier);
      await s.load();
      repo.failWith = const AsgLateNotAllowed();
      expect(await s.submit('x'), isFalse);
      expect(c.read(submissionControllerProvider('a1')).error, isA<AsgLateNotAllowed>());
    });

    test('a rejected file shows as FileRejected', () async {
      final repo = FakeAssignmentRepository()..items = [fakeAssignment('a1', kind: AssignmentKind.file)];
      final c = make(repo);
      final s = c.read(submissionControllerProvider('a1').notifier);
      await s.load();
      s.addFile(PickedFile(name: 'x.pdf', bytes: Uint8List(1), mime: 'application/pdf'));
      repo.failWith = const AsgFileRejected();
      expect(await s.submit(''), isFalse);
      expect(c.read(submissionControllerProvider('a1')).error, isA<AsgFileRejected>());
    });

    test('no more than 5 files', () async {
      final c = make(FakeAssignmentRepository()..items = [fakeAssignment('a1', kind: AssignmentKind.file)]);
      final s = c.read(submissionControllerProvider('a1').notifier);
      for (var i = 0; i < 6; i++) {
        s.addFile(PickedFile(name: '$i.pdf', bytes: Uint8List(1), mime: 'application/pdf'));
      }
      expect(c.read(submissionControllerProvider('a1')).files.length, 5);
      expect(c.read(submissionControllerProvider('a1')).error, isA<AsgFileRejected>());
    });

    test('the Submit button is off after closing, after the deadline without late work, and after a first submit', () async {
      final now = DateTime.now();
      Future<SubmissionState> load(Assignment a, {MySubmission? mine}) async {
        final repo = FakeAssignmentRepository()..items = [a]..mine = mine;
        final c = make(repo);
        await c.read(submissionControllerProvider(a.id).notifier).load();
        return c.read(submissionControllerProvider(a.id));
      }

      expect((await load(fakeAssignment('a'))).canSubmit(now), isTrue);
      expect((await load(fakeAssignment('a', status: AssignmentStatus.closed))).canSubmit(now), isFalse);
      expect((await load(fakeAssignment('a', due: now.subtract(const Duration(hours: 1))))).canSubmit(now), isFalse);
      expect((await load(fakeAssignment('a', due: now.subtract(const Duration(hours: 1)), allowLate: true))).canSubmit(now), isTrue);
      final done = MySubmission(id: 's', status: 'submitted', submittedAt: now, version: 1);
      expect((await load(fakeAssignment('a'), mine: done)).canSubmit(now), isFalse);
      expect((await load(fakeAssignment('a', allowResubmit: true), mine: done)).canSubmit(now), isTrue);
    });
  });

  group('grading', () {
    test('points must be a number from 0 to the maximum', () {
      expect(GradingController.pointsProblem('8', 10), isNull);
      expect(GradingController.pointsProblem('10', 10), isNull);
      expect(GradingController.pointsProblem('10.5', 10), isNotNull);
      expect(GradingController.pointsProblem('-1', 10), isNotNull);
      expect(GradingController.pointsProblem('abc', 10), isNotNull);
      expect(GradingController.pointsProblem('', 10), isNotNull);
    });

    test('saving a bad grade does not reach the server', () async {
      final repo = FakeAssignmentRepository()
        ..items = [fakeAssignment('a1')]
        ..rows = [SubmissionRow(studentId: 'u1', studentName: 'Fake One', submissionId: 's1', status: 'submitted', isPublished: false)];
      final c = make(repo);
      final g = c.read(gradingControllerProvider('a1').notifier);
      await g.load();
      expect(await g.saveGrade('11', ''), isFalse);
      expect(repo.log, isEmpty);
      expect(await g.saveGrade('9', 'Good', applyPenalty: true), isTrue);
      expect(repo.log, ['grade:s1:9.0:penalty']);
    });

    test('next and previous move through the students and stop at the ends', () async {
      final repo = FakeAssignmentRepository()
        ..items = [fakeAssignment('a1')]
        ..rows = [
          for (final n in ['a', 'b', 'c']) SubmissionRow(studentId: n, studentName: n, status: 'missing', isPublished: false),
        ];
      final c = make(repo);
      final g = c.read(gradingControllerProvider('a1').notifier);
      await g.load();
      await g.previous();
      expect(c.read(gradingControllerProvider('a1')).index, 0);
      await g.next();
      await g.next();
      await g.next();
      expect(c.read(gradingControllerProvider('a1')).index, 2);
    });

    test('publishing reports how many students were told', () async {
      final repo = FakeAssignmentRepository()..items = [fakeAssignment('a1')];
      final c = make(repo);
      expect(await c.read(gradingControllerProvider('a1').notifier).publishAll(), 2);
    });
  });

  group('gradebook and exams', () {
    test('the teacher table pivots into columns and students', () async {
      final repo = FakeAssignmentRepository()
        ..table = [
          for (final st in ['u2', 'u1'])
            for (final it in ['x', 'y'])
              GradebookRow(
                studentId: st, studentName: 'Name $st', itemKind: 'assignment', itemId: it, title: it,
                maxPoints: 10, status: 'submitted', isPublished: true,
                whenAt: DateTime(2027, 1, it == 'x' ? 1 : 2), points: st == 'u1' && it == 'x' ? 7 : null,
              ),
        ];
      final c = make(repo);
      await c.read(gradebookControllerProvider('c1').notifier).load(asTeacher: true);
      final s = c.read(gradebookControllerProvider('c1'));
      expect(s.columns.map((e) => e.itemId), ['x', 'y']);
      expect(s.students.map((e) => e.id), ['u1', 'u2']);
      expect(s.cell('u1', 'x'), 7);
      expect(s.cell('u2', 'x'), isNull);
    });

    test('exam checks: the duration and a future date', () {
      final ok = ExamDraft(title: 'M', kind: ExamKind.midterm, scheduledAt: DateTime.now().add(const Duration(days: 3)), durationMinutes: 60, maxPoints: 30);
      expect(ExamController.check(ok, isNew: true), isNull);
      expect(ExamController.check(ExamDraft(title: 'M', kind: ExamKind.quiz, scheduledAt: ok.scheduledAt, durationMinutes: 1, maxPoints: 30), isNew: true)?.field, 'duration');
      expect(ExamController.check(ExamDraft(title: 'M', kind: ExamKind.quiz, scheduledAt: DateTime(2000), durationMinutes: 30, maxPoints: 30), isNew: true)?.field, 'date');
    });

    test('exam scores above the maximum never reach the server', () async {
      final repo = FakeAssignmentRepository();
      final c = make(repo);
      final exam = Exam(id: 'e1', classId: 'c1', title: 'M', kind: ExamKind.midterm, scheduledAt: DateTime(2027), durationMinutes: 60, maxPoints: 30, status: 'scheduled');
      final ctl = c.read(examControllerProvider('c1').notifier);
      expect(await ctl.saveScores(exam, {'u1': '31'}), isFalse);
      expect(repo.log, isEmpty);
      expect(await ctl.saveScores(exam, {'u1': '25', 'u2': ''}), isTrue);
      expect(repo.log, ['scores:1']);
    });
  });

  group('screens', () {
    Future<void> open(WidgetTester t, String path, FakeAssignmentRepository repo, {String role = 'student'}) async {
      await t.pumpWidget(
        ProviderScope(
          overrides: [
            authRepositoryProvider.overrideWithValue(
              FakeAuthRepository(user: const SessionUser(id: 'u1', email: 'a@g.bracu.ac.bd', emailConfirmed: true)),
            ),
            staffRepositoryProvider.overrideWithValue(FakeStaffRepository(roles: {role})),
            classroomRepositoryProvider.overrideWithValue(FakeClassroomRepository(classes: [fakeClass('c1', role: role)])),
            assignmentRepositoryProvider.overrideWithValue(repo),
            examRepositoryProvider.overrideWithValue(repo),
            gradebookRepositoryProvider.overrideWithValue(repo),
          ],
          child: const App(),
        ),
      );
      await t.pumpAndSettle();
      GoRouter.of(t.element(find.byType(Scaffold).first)).go(path);
      await t.pumpAndSettle();
    }

    testWidgets('an unpublished grade is not shown to the student', (t) async {
      final repo = FakeAssignmentRepository()
        ..items = [fakeAssignment('a1')]
        ..mine = MySubmission(id: 's1', status: 'submitted', submittedAt: DateTime.now(), version: 1, body: 'x');
      await open(t, '/classes/c1/assignments/a1', repo);
      expect(find.byKey(const Key('gradeHidden')), findsOneWidget);
      expect(find.byKey(const Key('gradeLine')), findsNothing);
      expect(find.byKey(const Key('receipt')), findsOneWidget);
    });

    testWidgets('a published grade is shown', (t) async {
      final repo = FakeAssignmentRepository()
        ..items = [fakeAssignment('a1')]
        ..mine = MySubmission(id: 's1', status: 'submitted', submittedAt: DateTime.now(), version: 1, body: 'x', points: 9, feedback: 'Good', gradePublished: true);
      await open(t, '/classes/c1/assignments/a1', repo);
      expect(find.byKey(const Key('gradeLine')), findsOneWidget);
      expect(find.byKey(const Key('gradeHidden')), findsNothing);
    });

    testWidgets('the submit button is disabled once the assignment is closed', (t) async {
      final repo = FakeAssignmentRepository()..items = [fakeAssignment('a1', status: AssignmentStatus.closed)];
      await open(t, '/classes/c1/assignments/a1', repo);
      expect(find.byKey(const Key('closedMsg')), findsOneWidget);
      expect(t.widget<BusyButton>(find.byKey(const Key('submitButton'))).onPressed, isNull);
    });

    testWidgets('a student sees no grading or publish buttons', (t) async {
      final repo = FakeAssignmentRepository()..items = [fakeAssignment('a1')];
      await open(t, '/classes/c1/assignments/a1', repo);
      expect(find.byKey(const Key('gradeAssignment')), findsNothing);
      expect(find.byKey(const Key('publishAssignment')), findsNothing);
    });
  });
}
