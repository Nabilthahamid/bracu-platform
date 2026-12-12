import 'package:flutter/foundation.dart';

/// One class the signed-in person belongs to (a row of `my_classes()`).
/// [joinCode] and [joinEnabled] are only filled for the class teacher.
@immutable
class ClassRoom {
  const ClassRoom({
    required this.id,
    required this.courseCode,
    required this.courseTitle,
    required this.section,
    required this.term,
    required this.isArchived,
    required this.myRole,
    required this.teacherName,
    this.joinCode,
    this.joinEnabled,
    this.unreadCount = 0,
  });

  final String id;
  final String courseCode;
  final String courseTitle;
  final String section;
  final String term;
  final bool isArchived;
  final String myRole; // teacher | ta | student
  final String teacherName;
  final String? joinCode;
  final bool? joinEnabled;
  final int unreadCount;

  bool get isTeacher => myRole == 'teacher';
  bool get canWrite => (myRole == 'teacher' || myRole == 'ta') && !isArchived;
  String get title => '$courseCode · $courseTitle';

  factory ClassRoom.fromRow(Map<String, dynamic> r) => ClassRoom(
    id: r['class_id'] as String,
    courseCode: r['course_code'] as String,
    courseTitle: r['course_title'] as String,
    section: r['section'] as String,
    term: r['term'] as String,
    isArchived: r['status'] == 'archived',
    myRole: r['my_role'] as String,
    teacherName: (r['teacher_name'] as String?) ?? '',
    joinCode: r['join_code'] as String?,
    joinEnabled: r['join_enabled'] as bool?,
    unreadCount: (r['unread_count'] as num?)?.toInt() ?? 0,
  );

  ClassRoom copyWith({String? joinCode, bool? joinEnabled, bool? isArchived}) =>
      ClassRoom(
        id: id,
        courseCode: courseCode,
        courseTitle: courseTitle,
        section: section,
        term: term,
        isArchived: isArchived ?? this.isArchived,
        myRole: myRole,
        teacherName: teacherName,
        joinCode: joinCode ?? this.joinCode,
        joinEnabled: joinEnabled ?? this.joinEnabled,
        unreadCount: unreadCount,
      );
}

/// A name in the People tab. No email, no student id.
@immutable
class ClassMember {
  const ClassMember({
    required this.userId,
    required this.fullName,
    required this.role,
  });
  final String userId;
  final String fullName;
  final String role;

  factory ClassMember.fromRow(Map<String, dynamic> r) => ClassMember(
    userId: r['user_id'] as String,
    fullName: r['full_name'] as String,
    role: r['role'] as String,
  );
}

@immutable
class Announcement {
  const Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.isPinned,
    required this.createdAt,
    this.editedAt,
  });
  final String id;
  final String title;
  final String body;
  final bool isPinned;
  final DateTime createdAt;
  final DateTime? editedAt;

  factory Announcement.fromRow(Map<String, dynamic> r) => Announcement(
    id: r['id'] as String,
    title: r['title'] as String,
    body: r['body'] as String,
    isPinned: (r['is_pinned'] as bool?) ?? false,
    createdAt: DateTime.parse(r['created_at'] as String),
    editedAt: r['edited_at'] == null
        ? null
        : DateTime.parse(r['edited_at'] as String),
  );
}

enum MaterialKind { file, link, text }

@immutable
class ClassMaterial {
  const ClassMaterial({
    required this.id,
    required this.title,
    required this.kind,
    required this.isPublished,
    required this.createdAt,
    this.url,
    this.body,
    this.topic,
  });
  final String id;
  final String title;
  final MaterialKind kind;
  final bool isPublished;
  final DateTime createdAt;
  final String? url;
  final String? body;
  final String? topic;

  factory ClassMaterial.fromRow(Map<String, dynamic> r) => ClassMaterial(
    id: r['id'] as String,
    title: r['title'] as String,
    kind: MaterialKind.values.byName(r['kind'] as String),
    isPublished: (r['is_published'] as bool?) ?? false,
    createdAt: DateTime.parse(r['created_at'] as String),
    url: r['url'] as String?,
    body: r['body'] as String?,
    topic: r['topic'] as String?,
  );
}

/// The person's own latest teacher request.
@immutable
class TeacherRequest {
  const TeacherRequest({required this.id, required this.status, this.rejectReason});
  final String id;
  final String status; // pending | approved | rejected
  final String? rejectReason;

  factory TeacherRequest.fromRow(Map<String, dynamic> r) => TeacherRequest(
    id: r['id'] as String,
    status: r['status'] as String,
    rejectReason: r['reject_reason'] as String?,
  );
}

/// A request in the staff queue.
@immutable
class PendingTeacherRequest {
  const PendingTeacherRequest({
    required this.id,
    required this.fullName,
    required this.email,
    this.departmentName,
    this.note,
  });
  final String id;
  final String fullName;
  final String email;
  final String? departmentName;
  final String? note;

  factory PendingTeacherRequest.fromRow(Map<String, dynamic> r) =>
      PendingTeacherRequest(
        id: r['id'] as String,
        fullName: r['full_name'] as String,
        email: r['email'] as String,
        departmentName: r['department_name'] as String?,
        note: r['note'] as String?,
      );
}

/// A new class form.
@immutable
class NewClassDraft {
  const NewClassDraft({
    required this.courseCode,
    required this.courseTitle,
    required this.section,
    required this.term,
  });
  final String courseCode;
  final String courseTitle;
  final String section;
  final String term;
}

/// A new material form.
@immutable
class MaterialDraft {
  const MaterialDraft({
    required this.title,
    required this.kind,
    this.url,
    this.body,
    this.topic,
    this.fileId,
    this.publish = false,
  });
  final String title;
  final MaterialKind kind;
  final String? url;
  final String? body;
  final String? topic;
  final String? fileId;
  final bool publish;
}

/// What `join_class` answered.
enum JoinOutcome { joined, alreadyMember }
