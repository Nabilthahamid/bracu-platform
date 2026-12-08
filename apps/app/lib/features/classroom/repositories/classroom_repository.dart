import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/files/file_picker_service.dart';
import '../../../core/supabase/supabase_provider.dart';
import '../models/class_error.dart';
import '../models/classroom_models.dart';

/// The only classroom code that talks to Supabase. It reads with the row-level-security tables
/// (which only show a member their own classes) and writes only through SQL functions.
/// Every method returns models or throws a [ClassError].
abstract class ClassroomRepository {
  Future<List<ClassRoom>> myClasses();
  Future<List<ClassMember>> people(String classId);
  Future<List<Announcement>> announcements(String classId);
  Future<List<ClassMaterial>> materials(String classId);
  Future<void> markSeen(String classId);

  Future<String> createClass(NewClassDraft d);
  Future<JoinOutcome> joinClass(String code);
  Future<void> leaveClass(String classId);
  Future<void> removeMember(String classId, String userId);
  Future<String> resetJoinCode(String classId);
  Future<void> setJoinEnabled(String classId, bool enabled);
  Future<void> archiveClass(String classId);

  Future<void> postAnnouncement(
    String classId,
    String title,
    String body, {
    bool pinned = false,
  });
  Future<void> deleteAnnouncement(String id);

  Future<String> addMaterial(String classId, MaterialDraft d);
  Future<void> publishMaterial(String id, bool publish);
  Future<void> deleteMaterial(String id);
  Future<String> uploadClassFile(PickedFile file);
  Future<String> materialFileLink(String materialId);

  Future<TeacherRequest?> myTeacherRequest();
  Future<void> requestTeacherRole(String? note);
  Future<List<PendingTeacherRequest>> pendingTeacherRequests();
  Future<void> reviewTeacherRequest(
    String id, {
    required bool approve,
    String? reason,
  });
}

/// Turns a server error into a [ClassError]. Pure, so it can be unit tested.
ClassError mapClassError(Object error) {
  if (error is ClassError) return error;
  if (error is PostgrestException) {
    final m = error.message;
    if (m == 'rate_limited') return const ClassTooManyTries();
    if (m == 'not_allowed' || error.code == '42501') {
      return const ClassNotAllowed();
    }
    if (m == 'not_found' || error.code == 'P0002' || error.code == 'PGRST116') {
      return const ClassNotFound();
    }
    if (m == 'class_archived') return const ClassArchivedError();
    if (m.startsWith('invalid_')) return ClassInvalid(m.substring(8));
    if (m == 'already_requested' || m == 'already_teacher') {
      return ClassInvalid(m);
    }
    if (error.code == '22023' || error.code == '23514' || error.code == '23505') {
      return const ClassInvalid();
    }
    return ClassUnknown(m);
  }
  if (error is AuthRetryableFetchException) return const ClassNetwork();
  final text = error.toString();
  if (text.contains('SocketException') || text.contains('ClientException')) {
    return const ClassNetwork();
  }
  return ClassUnknown(text);
}

class SupabaseClassroomRepository implements ClassroomRepository {
  SupabaseClassroomRepository(this._c);
  final SupabaseClient _c;
  static const _bucket = 'class-files';

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } catch (e) {
      throw mapClassError(e);
    }
  }

  List<Map<String, dynamic>> _rows(Object? data) =>
      (data as List).cast<Map<String, dynamic>>();

  @override
  Future<List<ClassRoom>> myClasses() => _guard(() async {
    final data = await _c.rpc('my_classes');
    return _rows(data).map(ClassRoom.fromRow).toList();
  });

  @override
  Future<List<ClassMember>> people(String classId) => _guard(() async {
    final data = await _c.rpc('class_people', params: {'p_class': classId});
    return _rows(data).map(ClassMember.fromRow).toList();
  });

  @override
  Future<List<Announcement>> announcements(String classId) => _guard(() async {
    final rows = await _c
        .from('class_announcements')
        .select('id, title, body, is_pinned, created_at, edited_at')
        .eq('class_id', classId)
        .isFilter('deleted_at', null)
        .order('is_pinned', ascending: false)
        .order('created_at', ascending: false);
    return rows.map(Announcement.fromRow).toList();
  });

  @override
  Future<List<ClassMaterial>> materials(String classId) => _guard(() async {
    final rows = await _c
        .from('class_materials')
        .select('id, title, kind, is_published, created_at, url, body, topic')
        .eq('class_id', classId)
        .isFilter('deleted_at', null)
        .order('created_at', ascending: false);
    return rows.map(ClassMaterial.fromRow).toList();
  });

  @override
  Future<void> markSeen(String classId) => _guard(
    () => _c.rpc('mark_class_seen', params: {'p_class': classId}),
  );

  @override
  Future<String> createClass(NewClassDraft d) => _guard(() async {
    final id = await _c.rpc(
      'create_class',
      params: {
        'p_course_id': null,
        'p_course_code': d.courseCode,
        'p_course_title': d.courseTitle,
        'p_department': null,
        'p_section': d.section,
        'p_term': d.term,
      },
    );
    return id as String;
  });

  @override
  Future<JoinOutcome> joinClass(String code) => _guard(() async {
    final rows = _rows(await _c.rpc('join_class', params: {'p_code': code}));
    final result = rows.isEmpty ? null : rows.first['result'] as String?;
    switch (result) {
      case 'joined':
        return JoinOutcome.joined;
      case 'already_member':
        return JoinOutcome.alreadyMember;
      case 'invalid_code':
        throw const ClassInvalidCode();
      default:
        throw const ClassUnknown('join_class gave no result');
    }
  });

  @override
  Future<void> leaveClass(String classId) =>
      _guard(() => _c.rpc('leave_class', params: {'p_class': classId}));

  @override
  Future<void> removeMember(String classId, String userId) => _guard(
    () => _c.rpc(
      'remove_member',
      params: {'p_class': classId, 'p_user': userId},
    ),
  );

  @override
  Future<String> resetJoinCode(String classId) => _guard(() async {
    final code = await _c.rpc('reset_join_code', params: {'p_class': classId});
    return code as String;
  });

  @override
  Future<void> setJoinEnabled(String classId, bool enabled) => _guard(
    () => _c.rpc(
      'set_join_enabled',
      params: {'p_class': classId, 'p_enabled': enabled},
    ),
  );

  @override
  Future<void> archiveClass(String classId) =>
      _guard(() => _c.rpc('archive_class', params: {'p_class': classId}));

  @override
  Future<void> postAnnouncement(
    String classId,
    String title,
    String body, {
    bool pinned = false,
  }) => _guard(
    () => _c.rpc(
      'post_announcement',
      params: {
        'p_class': classId,
        'p_title': title,
        'p_body': body,
        'p_pinned': pinned,
      },
    ),
  );

  @override
  Future<void> deleteAnnouncement(String id) =>
      _guard(() => _c.rpc('delete_announcement', params: {'p_id': id}));

  @override
  Future<String> addMaterial(String classId, MaterialDraft d) =>
      _guard(() async {
        final id = await _c.rpc(
          'add_material',
          params: {
            'p_class': classId,
            'p_title': d.title,
            'p_kind': d.kind.name,
            'p_file': d.fileId,
            'p_url': d.url,
            'p_body': d.body,
            'p_topic': d.topic,
            'p_publish': d.publish,
          },
        );
        return id as String;
      });

  @override
  Future<void> publishMaterial(String id, bool publish) => _guard(
    () => _c.rpc(
      'publish_material',
      params: {'p_id': id, 'p_publish': publish},
    ),
  );

  @override
  Future<void> deleteMaterial(String id) =>
      _guard(() => _c.rpc('delete_material', params: {'p_id': id}));

  String _randomId() {
    final r = Random.secure();
    return List.generate(
      12,
      (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
  }

  @override
  Future<String> uploadClassFile(PickedFile file) => _guard(() async {
    final uid = _c.auth.currentUser?.id;
    if (uid == null) throw const ClassNotAllowed();
    final dot = file.name.lastIndexOf('.');
    final ext = dot < 0 ? 'bin' : file.name.substring(dot + 1).toLowerCase();
    // The first folder must be the person's id: the storage rules check it.
    final key = '$uid/file-${_randomId()}.$ext';
    await _c.storage
        .from(_bucket)
        .uploadBinary(
          key,
          file.bytes,
          fileOptions: FileOptions(contentType: file.mime),
        );
    final id = await _c.rpc('register_class_file', params: {'p_key': key});
    return id as String;
  });

  /// A signed link that works for one minute. Never stored.
  @override
  Future<String> materialFileLink(String materialId) => _guard(() async {
    final key = await _c.rpc(
      'class_material_file_key',
      params: {'p_material': materialId},
    );
    return _c.storage.from(_bucket).createSignedUrl(key as String, 60);
  });

  @override
  Future<TeacherRequest?> myTeacherRequest() => _guard(() async {
    final rows = _rows(await _c.rpc('my_teacher_request'));
    return rows.isEmpty ? null : TeacherRequest.fromRow(rows.first);
  });

  @override
  Future<void> requestTeacherRole(String? note) => _guard(
    () => _c.rpc(
      'request_teacher_role',
      params: {'p_department': null, 'p_note': note},
    ),
  );

  @override
  Future<List<PendingTeacherRequest>> pendingTeacherRequests() =>
      _guard(() async {
        final data = await _c.rpc('pending_teacher_requests');
        return _rows(data).map(PendingTeacherRequest.fromRow).toList();
      });

  @override
  Future<void> reviewTeacherRequest(
    String id, {
    required bool approve,
    String? reason,
  }) => _guard(
    () => _c.rpc(
      'staff_review_teacher_request',
      params: {
        'p_id': id,
        'p_action': approve ? 'approve' : 'reject',
        'p_reason': reason,
      },
    ),
  );
}

final classroomRepositoryProvider = Provider<ClassroomRepository>(
  (ref) => SupabaseClassroomRepository(ref.watch(supabaseClientProvider)),
);
