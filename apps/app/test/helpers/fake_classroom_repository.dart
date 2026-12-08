import 'package:bracu_platform/core/files/file_picker_service.dart';
import 'package:bracu_platform/features/classroom/models/class_error.dart';
import 'package:bracu_platform/features/classroom/models/classroom_models.dart';
import 'package:bracu_platform/features/classroom/repositories/classroom_repository.dart';

ClassRoom fakeClass(String id, {String role = 'student', bool archived = false}) =>
    ClassRoom(
      id: id,
      courseCode: 'CSE111',
      courseTitle: 'Fake Programming',
      section: '1',
      term: 'Spring 2027',
      isArchived: archived,
      myRole: role,
      teacherName: 'Fake Teacher',
      joinCode: role == 'teacher' ? 'ABCD2345' : null,
      joinEnabled: role == 'teacher' ? true : null,
    );

/// A repository that answers from memory. [failWith] makes the next call throw once.
class FakeClassroomRepository implements ClassroomRepository {
  FakeClassroomRepository({this.classes = const []});

  List<ClassRoom> classes;
  List<Announcement> announcementList = [];
  List<ClassMaterial> materialList = [];
  List<ClassMember> peopleList = [];
  List<PendingTeacherRequest> pending = [];
  TeacherRequest? request;
  ClassError? failWith;
  final log = <String>[];
  int wrongTries = 0;

  void _maybeFail() {
    final f = failWith;
    if (f != null) {
      failWith = null;
      throw f;
    }
  }

  @override
  Future<List<ClassRoom>> myClasses() async {
    _maybeFail();
    return List.of(classes);
  }

  @override
  Future<List<ClassMember>> people(String classId) async => List.of(peopleList);
  @override
  Future<List<Announcement>> announcements(String classId) async =>
      List.of(announcementList);
  @override
  Future<List<ClassMaterial>> materials(String classId) async =>
      List.of(materialList);
  @override
  Future<void> markSeen(String classId) async => log.add('seen:$classId');

  @override
  Future<String> createClass(NewClassDraft d) async {
    _maybeFail();
    log.add('create:${d.courseCode}');
    return 'new-class';
  }

  /// Mirrors the server: 10 wrong codes, then a refusal.
  @override
  Future<JoinOutcome> joinClass(String code) async {
    _maybeFail();
    if (wrongTries >= 10) throw const ClassTooManyTries();
    if (code != 'ABCD2345') {
      wrongTries++;
      throw const ClassInvalidCode();
    }
    log.add('join:$code');
    return JoinOutcome.joined;
  }

  @override
  Future<void> leaveClass(String classId) async => log.add('leave:$classId');
  @override
  Future<void> removeMember(String classId, String userId) async {
    _maybeFail();
    log.add('remove:$userId');
  }

  @override
  Future<String> resetJoinCode(String classId) async => 'ZZZZ2222';
  @override
  Future<void> setJoinEnabled(String classId, bool enabled) async =>
      log.add('joinEnabled:$enabled');
  @override
  Future<void> archiveClass(String classId) async => log.add('archive:$classId');

  @override
  Future<void> postAnnouncement(String classId, String title, String body, {bool pinned = false}) async {
    _maybeFail();
    log.add('post:$title');
  }

  @override
  Future<void> deleteAnnouncement(String id) async => log.add('delAnn:$id');

  @override
  Future<String> addMaterial(String classId, MaterialDraft d) async {
    _maybeFail();
    log.add('material:${d.kind.name}:${d.title}');
    return 'm1';
  }

  @override
  Future<void> publishMaterial(String id, bool publish) async => log.add('publish:$id:$publish');
  @override
  Future<void> deleteMaterial(String id) async => log.add('delMat:$id');
  @override
  Future<String> uploadClassFile(PickedFile file) async {
    log.add('upload:${file.name}');
    return 'file1';
  }

  @override
  Future<String> materialFileLink(String materialId) async => 'https://signed.example.test/$materialId';

  @override
  Future<TeacherRequest?> myTeacherRequest() async => request;
  @override
  Future<void> requestTeacherRole(String? note) async {
    _maybeFail();
    request = const TeacherRequest(id: 'r1', status: 'pending');
    log.add('request');
  }

  @override
  Future<List<PendingTeacherRequest>> pendingTeacherRequests() async {
    _maybeFail();
    return List.of(pending);
  }

  @override
  Future<void> reviewTeacherRequest(String id, {required bool approve, String? reason}) async {
    _maybeFail();
    log.add('review:$id:${approve ? 'approve' : 'reject'}:${reason ?? ''}');
    pending = [for (final p in pending) if (p.id != id) p];
  }
}
