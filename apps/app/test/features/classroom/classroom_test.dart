import 'dart:typed_data';

import 'package:bracu_platform/account_scope.dart';
import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/features/auth/controllers/auth_controller.dart';
import 'package:bracu_platform/core/files/file_picker_service.dart';
import 'package:bracu_platform/core/links/link_opener.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:bracu_platform/features/classroom/controllers/classroom_controllers.dart';
import 'package:bracu_platform/features/classroom/models/class_error.dart';
import 'package:bracu_platform/features/classroom/models/classroom_models.dart';
import 'package:bracu_platform/features/classroom/repositories/classroom_repository.dart';
import 'package:bracu_platform/features/staff/repositories/staff_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../helpers/fake_auth_repository.dart';
import '../../helpers/fake_classroom_repository.dart';
import '../../helpers/fake_staff_repository.dart';

class _Opener implements LinkOpener {
  final opened = <String>[];
  @override
  Future<bool> open(String url) async {
    opened.add(url);
    return true;
  }
}

ProviderContainer make(FakeClassroomRepository repo, {LinkOpener? opener}) {
  final c = ProviderContainer(
    overrides: [
      classroomRepositoryProvider.overrideWithValue(repo),
      if (opener != null) linkOpenerProvider.overrideWithValue(opener),
    ],
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
  group('server errors become class errors', () {
    test('each key maps to its own error', () {
      PostgrestException e(String m, [String? code]) =>
          PostgrestException(message: m, code: code);
      expect(mapClassError(e('rate_limited', 'P0001')), isA<ClassTooManyTries>());
      expect(mapClassError(e('not_allowed', '42501')), isA<ClassNotAllowed>());
      expect(mapClassError(e('permission denied', '42501')), isA<ClassNotAllowed>());
      expect(mapClassError(e('not_found', 'P0002')), isA<ClassNotFound>());
      expect(mapClassError(e('class_archived', '22023')), isA<ClassArchivedError>());
      expect((mapClassError(e('invalid_link', '22023')) as ClassInvalid).field, 'link');
      expect((mapClassError(e('already_requested', '22023')) as ClassInvalid).field, 'already_requested');
      expect(mapClassError(e('boom', 'XX000')), isA<ClassUnknown>());
    });
  });

  group('join controller', () {
    test('a good code joins', () async {
      final repo = FakeClassroomRepository();
      final c = make(repo);
      final ok = await c.read(joinClassControllerProvider.notifier).join(' abcd2345 ');
      expect(ok, isTrue);
      expect(repo.log, ['join:ABCD2345']);
    });

    test('a wrong code says so', () async {
      final c = make(FakeClassroomRepository());
      final ok = await c.read(joinClassControllerProvider.notifier).join('ZZZZ9999');
      expect(ok, isFalse);
      expect(c.read(joinClassControllerProvider).error, isA<ClassInvalidCode>());
    });

    test('a badly shaped code is refused without a server call', () async {
      final repo = FakeClassroomRepository();
      final c = make(repo);
      final ok = await c.read(joinClassControllerProvider.notifier).join('abc');
      expect(ok, isFalse);
      expect(c.read(joinClassControllerProvider).error, isA<ClassInvalidCode>());
      expect(repo.wrongTries, 0);
    });

    test('after ten wrong codes the person sees the too-many-tries message', () async {
      final repo = FakeClassroomRepository();
      final c = make(repo);
      final j = c.read(joinClassControllerProvider.notifier);
      for (var i = 0; i < 10; i++) {
        await j.join('ZZZZ999$i');
        expect(c.read(joinClassControllerProvider).error, isA<ClassInvalidCode>());
      }
      await j.join('ABCD2345');
      expect(c.read(joinClassControllerProvider).error, isA<ClassTooManyTries>());
      expect(repo.log, isEmpty);
    });
  });

  group('my classes controller', () {
    test('splits teaching and enrolled', () async {
      final repo = FakeClassroomRepository(classes: [
        fakeClass('a', role: 'teacher'),
        fakeClass('b'),
        fakeClass('c', role: 'ta'),
      ]);
      final c = make(repo);
      await c.read(myClassesControllerProvider.notifier).load();
      final s = c.read(myClassesControllerProvider);
      expect(s.teaching.map((x) => x.id), ['a', 'c']);
      expect(s.enrolled.map((x) => x.id), ['b']);
    });

    test('a failed load keeps the error', () async {
      final repo = FakeClassroomRepository()..failWith = const ClassNetwork();
      final c = make(repo);
      await c.read(myClassesControllerProvider.notifier).load();
      expect(c.read(myClassesControllerProvider).error, isA<ClassNetwork>());
    });

    test('create checks the fields, then calls the server', () async {
      final repo = FakeClassroomRepository();
      final c = make(repo);
      final m = c.read(myClassesControllerProvider.notifier);
      expect(await m.create(const NewClassDraft(courseCode: 'C', courseTitle: 'Programming', section: '1', term: 'Spring 2027')), isNull);
      expect((c.read(myClassesControllerProvider).error as ClassInvalid).field, 'course_code');
      expect(repo.log, isEmpty);
      final id = await m.create(const NewClassDraft(courseCode: 'CSE111', courseTitle: 'Programming', section: '1', term: 'Spring 2027'));
      expect(id, 'new-class');
    });

    test('a student asking the server to create is refused and shows it', () async {
      final repo = FakeClassroomRepository()..failWith = const ClassNotAllowed();
      final c = make(repo);
      final id = await c.read(myClassesControllerProvider.notifier).create(const NewClassDraft(courseCode: 'CSE111', courseTitle: 'Programming', section: '1', term: 'Spring 2027'));
      expect(id, isNull);
      expect(c.read(myClassesControllerProvider).error, isA<ClassNotAllowed>());
    });
  });

  group('class detail', () {
    test('a class the person has not joined is not found', () async {
      final repo = FakeClassroomRepository(classes: [fakeClass('a')]);
      final c = make(repo);
      await c.read(classDetailControllerProvider('other').notifier).load();
      final s = c.read(classDetailControllerProvider('other'));
      expect(s.error, isA<ClassNotFound>());
      expect(s.classRoom, isNull);
      expect(s.announcements, isEmpty);
    });

    test('loads and marks the class as seen', () async {
      final repo = FakeClassroomRepository(classes: [fakeClass('a')]);
      final c = make(repo);
      await c.read(classDetailControllerProvider('a').notifier).load();
      expect(c.read(classDetailControllerProvider('a')).classRoom?.id, 'a');
      expect(repo.log, contains('seen:a'));
    });

    test('leaving ends in left', () async {
      final repo = FakeClassroomRepository(classes: [fakeClass('a')]);
      final c = make(repo);
      final d = c.read(classDetailControllerProvider('a').notifier);
      await d.load();
      expect(await d.leave(), isTrue);
      expect(c.read(classDetailControllerProvider('a')).left, isTrue);
    });
  });

  group('announcements and materials', () {
    test('title and message are required', () async {
      final repo = FakeClassroomRepository();
      final c = make(repo);
      final a = c.read(announcementControllerProvider.notifier);
      expect(await a.post('a', '  ', 'x'), isFalse);
      expect((c.read(announcementControllerProvider).error as ClassInvalid).field, 'title');
      expect(await a.post('a', 'Hello', 'Welcome'), isTrue);
      expect(repo.log, ['post:Hello']);
    });

    test('only https links pass the form', () {
      expect(MaterialController.isHttps('https://example.test/x'), isTrue);
      expect(MaterialController.isHttps('http://example.test/x'), isFalse);
      expect(MaterialController.isHttps('javascript:alert(1)'), isFalse);
      expect(MaterialController.isHttps('https://localhost'), isFalse);
    });

    test('a link material with http is refused before any call', () async {
      final repo = FakeClassroomRepository();
      final c = make(repo);
      final ok = await c.read(materialControllerProvider.notifier).add('a', const MaterialDraft(title: 'Slides', kind: MaterialKind.link, url: 'http://example.test'));
      expect(ok, isFalse);
      expect((c.read(materialControllerProvider).error as ClassInvalid).field, 'link');
      expect(repo.log, isEmpty);
    });

    test('a file material uploads the file first', () async {
      final repo = FakeClassroomRepository();
      final c = make(repo);
      final ok = await c.read(materialControllerProvider.notifier).add(
        'a',
        const MaterialDraft(title: 'Notes', kind: MaterialKind.file),
        file: PickedFile(name: 'n.pdf', bytes: Uint8List(1), mime: 'application/pdf'),
      );
      expect(ok, isTrue);
      expect(repo.log, ['upload:n.pdf', 'material:file:Notes']);
    });

    test('opening a file material uses a signed link, not a stored one', () async {
      final repo = FakeClassroomRepository();
      final opener = _Opener();
      final c = make(repo, opener: opener);
      final m = ClassMaterial(id: 'm9', title: 'Notes', kind: MaterialKind.file, isPublished: true, createdAt: DateTime(2027));
      await c.read(materialControllerProvider.notifier).open(m);
      expect(opener.opened, ['https://signed.example.test/m9']);
    });
  });

  group('teacher approval', () {
    test('a request is sent and shows as pending', () async {
      final repo = FakeClassroomRepository();
      final c = make(repo);
      expect(await c.read(teacherRequestControllerProvider.notifier).submit('Fake lecturer'), isTrue);
      expect(c.read(teacherRequestControllerProvider).request?.status, 'pending');
    });

    test('rejecting needs a reason; approving does not', () async {
      final repo = FakeClassroomRepository()
        ..pending = const [
          PendingTeacherRequest(id: 'r1', fullName: 'Fake One', email: 'one@example.test'),
          PendingTeacherRequest(id: 'r2', fullName: 'Fake Two', email: 'two@example.test'),
        ];
      final c = make(repo);
      final q = c.read(teacherApprovalControllerProvider.notifier);
      await q.load();
      expect(await q.review('r1', approve: false, reason: ' '), isFalse);
      expect((c.read(teacherApprovalControllerProvider).error as ClassInvalid).field, 'reason');
      expect(await q.review('r1', approve: true), isTrue);
      expect(await q.review('r2', approve: false, reason: 'Not on faculty list'), isTrue);
      expect(repo.log, ['review:r1:approve:', 'review:r2:reject:Not on faculty list']);
      expect(c.read(teacherApprovalControllerProvider).items, isEmpty);
    });
  });

  group('screens', () {
    Future<void> open(WidgetTester t, String path, Set<String> roles, FakeClassroomRepository repo) async {
      await t.pumpWidget(
        ProviderScope(
          overrides: [
            authRepositoryProvider.overrideWithValue(
              FakeAuthRepository(user: const SessionUser(id: 'u1', email: 'a@g.bracu.ac.bd', emailConfirmed: true)),
            ),
            staffRepositoryProvider.overrideWithValue(FakeStaffRepository(roles: roles)),
            classroomRepositoryProvider.overrideWithValue(repo),
          ],
          child: const App(),
        ),
      );
      await t.pumpAndSettle();
      GoRouter.of(t.element(find.byType(Scaffold).first)).go(path);
      await t.pumpAndSettle();
    }

    testWidgets('a student does not see the Create button or the Teaching tab', (t) async {
      await open(t, '/classes', {'student'}, FakeClassroomRepository(classes: [fakeClass('a')]));
      expect(find.byKey(const Key('createClass')), findsNothing);
      expect(find.byKey(const Key('tabTeaching')), findsNothing);
      expect(find.byKey(const Key('joinClass')), findsOneWidget);
      expect(find.byKey(const Key('class-a')), findsOneWidget);
    });

    testWidgets('a teacher sees the Create button and the Teaching tab, and no Join button', (t) async {
      await open(t, '/classes', {'teacher'}, FakeClassroomRepository(classes: [fakeClass('a', role: 'teacher')]));
      expect(find.byKey(const Key('createClass')), findsOneWidget);
      expect(find.byKey(const Key('tabTeaching')), findsOneWidget);
      expect(find.byKey(const Key('joinClass')), findsNothing);
    });

    testWidgets('after a teacher signs out, a student does not inherit the teacher screen', (t) async {
      final auth = FakeAuthRepository(user: const SessionUser(id: 't1', email: 't@g.bracu.ac.bd', emailConfirmed: true));
      final staff = FakeStaffRepository(roles: {'teacher'});
      final classes = FakeClassroomRepository();
      await t.pumpWidget(
        AccountScope(
          overrides: [
            authRepositoryProvider.overrideWithValue(auth),
            staffRepositoryProvider.overrideWithValue(staff),
            classroomRepositoryProvider.overrideWithValue(classes),
          ],
        ),
      );
      await t.pumpAndSettle();
      Future<void> go(String path) async {
        GoRouter.of(t.element(find.byType(Scaffold).first)).go(path);
        await t.pumpAndSettle();
      }

      AuthController authController() => ProviderScope.containerOf(
        t.element(find.byType(App)),
      ).read(authControllerProvider.notifier);

      await go('/classes');
      expect(find.byKey(const Key('createClass')), findsOneWidget);

      await authController().signOut();
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);

      staff.roles = {'student'};
      await authController().signIn('s@g.bracu.ac.bd', 'password-123');
      await t.pumpAndSettle();
      await go('/classes');
      expect(find.byKey(const Key('createClass')), findsNothing);
      expect(find.byKey(const Key('tabTeaching')), findsNothing);
      expect(find.byKey(const Key('joinClass')), findsOneWidget);
    });

    testWidgets('a student cannot open the staff queue', (t) async {
      await open(t, '/staff/teachers', {'student'}, FakeClassroomRepository());
      expect(find.byKey(const Key('staffOnly')), findsOneWidget);
    });

    testWidgets('a class the student has not joined shows not found, with no content', (t) async {
      await open(t, '/classes/zzz', {'student'}, FakeClassroomRepository(classes: [fakeClass('a')]));
      expect(find.byKey(const Key('classError')), findsOneWidget);
      expect(find.byKey(const Key('tabAnnouncements')), findsNothing);
    });

    testWidgets('a student does not see the post button or the join code', (t) async {
      final repo = FakeClassroomRepository(classes: [fakeClass('a')]);
      await open(t, '/classes/a', {'student'}, repo);
      expect(find.byKey(const Key('newAnnouncement')), findsNothing);
      expect(find.byKey(const Key('joinCodeLabel')), findsNothing);
    });

    testWidgets('a teacher sees the join code and the post button', (t) async {
      final repo = FakeClassroomRepository(classes: [fakeClass('a', role: 'teacher')]);
      await open(t, '/classes/a', {'teacher'}, repo);
      expect(find.byKey(const Key('joinCodeLabel')), findsOneWidget);
      expect(find.byKey(const Key('newAnnouncement')), findsOneWidget);
    });
  });
}
