import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/files/file_picker_service.dart';
import '../../../core/links/link_opener.dart';
import '../models/class_error.dart';
import '../models/classroom_models.dart';
import '../repositories/classroom_repository.dart';

const _unset = Object();

// ---------------------------------------------------------------- my classes
class MyClassesState {
  const MyClassesState({
    this.loading = false,
    this.loaded = false,
    this.classes = const [],
    this.error,
    this.busy = false,
  });
  final bool loading;
  final bool loaded;
  final List<ClassRoom> classes;
  final ClassError? error;
  final bool busy;

  List<ClassRoom> get teaching => [
    for (final c in classes)
      if (c.myRole != 'student') c,
  ];
  List<ClassRoom> get enrolled => [
    for (final c in classes)
      if (c.myRole == 'student') c,
  ];

  MyClassesState copyWith({
    bool? loading,
    bool? loaded,
    List<ClassRoom>? classes,
    Object? error = _unset,
    bool? busy,
  }) => MyClassesState(
    loading: loading ?? this.loading,
    loaded: loaded ?? this.loaded,
    classes: classes ?? this.classes,
    error: identical(error, _unset) ? this.error : error as ClassError?,
    busy: busy ?? this.busy,
  );
}

/// The My classes list, and creating a class (teachers only; the server checks the role).
class MyClassesController extends Notifier<MyClassesState> {
  @override
  MyClassesState build() => const MyClassesState();

  ClassroomRepository get _repo => ref.read(classroomRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final list = await _repo.myClasses();
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, loaded: true, classes: list);
    } on ClassError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  /// Returns the new class id, or null when it failed ([MyClassesState.error] says why).
  Future<String?> create(NewClassDraft d) async {
    if (state.busy) return null;
    final code = d.courseCode.trim();
    final title = d.courseTitle.trim();
    final section = d.section.trim();
    final term = d.term.trim();
    if (code.length < 3) {
      state = state.copyWith(error: const ClassInvalid('course_code'));
      return null;
    }
    if (title.length < 3) {
      state = state.copyWith(error: const ClassInvalid('course_title'));
      return null;
    }
    if (section.isEmpty || section.length > 10) {
      state = state.copyWith(error: const ClassInvalid('section'));
      return null;
    }
    if (term.length < 3 || term.length > 20) {
      state = state.copyWith(error: const ClassInvalid('term'));
      return null;
    }
    state = state.copyWith(busy: true, error: null);
    try {
      final id = await _repo.createClass(
        NewClassDraft(
          courseCode: code,
          courseTitle: title,
          section: section,
          term: term,
        ),
      );
      if (!ref.mounted) return null;
      state = state.copyWith(busy: false);
      await load();
      return id;
    } on ClassError catch (e) {
      if (!ref.mounted) return null;
      state = state.copyWith(busy: false, error: e);
      return null;
    }
  }
}

final myClassesControllerProvider =
    NotifierProvider<MyClassesController, MyClassesState>(
      MyClassesController.new,
    );

// ---------------------------------------------------------------- join
class JoinState {
  const JoinState({this.busy = false, this.error, this.joinedClassId});
  final bool busy;
  final ClassError? error;
  final String? joinedClassId;
}

class JoinClassController extends Notifier<JoinState> {
  @override
  JoinState build() => const JoinState();

  ClassroomRepository get _repo => ref.read(classroomRepositoryProvider);

  /// The code is 8 letters or digits. A badly shaped code is refused here, without a server
  /// call, so it does not use up one of the 10 tries. The server decides everything else.
  static String normalise(String raw) => raw.trim().toUpperCase();
  static bool looksValid(String code) =>
      RegExp(r'^[A-Z0-9]{8}$').hasMatch(code);

  Future<bool> join(String raw) async {
    final code = normalise(raw);
    if (state.busy) return false;
    if (!looksValid(code)) {
      state = JoinState(error: const ClassInvalidCode());
      return false;
    }
    state = const JoinState(busy: true);
    try {
      await _repo.joinClass(code);
      if (!ref.mounted) return false;
      state = const JoinState(joinedClassId: 'ok');
      return true;
    } on ClassError catch (e) {
      if (!ref.mounted) return false;
      state = JoinState(error: e);
      return false;
    }
  }

  void reset() => state = const JoinState();
}

final joinClassControllerProvider =
    NotifierProvider<JoinClassController, JoinState>(JoinClassController.new);

// ---------------------------------------------------------------- one class
class ClassDetailState {
  const ClassDetailState({
    this.loading = false,
    this.classRoom,
    this.announcements = const [],
    this.materials = const [],
    this.people = const [],
    this.error,
    this.busy = false,
    this.left = false,
  });
  final bool loading;
  final ClassRoom? classRoom;
  final List<Announcement> announcements;
  final List<ClassMaterial> materials;
  final List<ClassMember> people;
  final ClassError? error;
  final bool busy;
  final bool left;

  ClassDetailState copyWith({
    bool? loading,
    ClassRoom? classRoom,
    List<Announcement>? announcements,
    List<ClassMaterial>? materials,
    List<ClassMember>? people,
    Object? error = _unset,
    bool? busy,
    bool? left,
  }) => ClassDetailState(
    loading: loading ?? this.loading,
    classRoom: classRoom ?? this.classRoom,
    announcements: announcements ?? this.announcements,
    materials: materials ?? this.materials,
    people: people ?? this.people,
    error: identical(error, _unset) ? this.error : error as ClassError?,
    busy: busy ?? this.busy,
    left: left ?? this.left,
  );
}

/// Everything on the class home screen. A person who is not a member gets [ClassNotFound]:
/// the server returns nothing for a class they have not joined.
class ClassDetailController extends Notifier<ClassDetailState> {
  ClassDetailController(this.classId);
  final String classId;

  @override
  ClassDetailState build() => const ClassDetailState();

  ClassroomRepository get _repo => ref.read(classroomRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final classes = await _repo.myClasses();
      final matches = classes.where((c) => c.id == classId);
      if (matches.isEmpty) throw const ClassNotFound();
      final results = await Future.wait([
        _repo.announcements(classId),
        _repo.materials(classId),
        _repo.people(classId),
      ]);
      if (!ref.mounted) return;
      state = state.copyWith(
        loading: false,
        classRoom: matches.first,
        announcements: results[0] as List<Announcement>,
        materials: results[1] as List<ClassMaterial>,
        people: results[2] as List<ClassMember>,
      );
      await _repo.markSeen(classId);
    } on ClassError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<bool> _act(Future<void> Function() body, {bool reload = true}) async {
    if (state.busy) return false;
    state = state.copyWith(busy: true, error: null);
    try {
      await body();
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false);
      if (reload) await load();
      return true;
    } on ClassError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busy: false, error: e);
      return false;
    }
  }

  Future<bool> leave() async {
    final ok = await _act(() => _repo.leaveClass(classId), reload: false);
    if (ok && ref.mounted) state = state.copyWith(left: true);
    return ok;
  }

  Future<bool> removeMember(String userId) =>
      _act(() => _repo.removeMember(classId, userId));

  Future<bool> setJoinEnabled(bool enabled) =>
      _act(() => _repo.setJoinEnabled(classId, enabled));

  Future<bool> resetJoinCode() => _act(() => _repo.resetJoinCode(classId));

  Future<bool> archive() => _act(() => _repo.archiveClass(classId));

  Future<bool> deleteAnnouncement(String id) =>
      _act(() => _repo.deleteAnnouncement(id));
}

final classDetailControllerProvider = NotifierProvider.family<
  ClassDetailController,
  ClassDetailState,
  String
>(ClassDetailController.new);

// ---------------------------------------------------------------- announcements
class ComposeState {
  const ComposeState({this.busy = false, this.error, this.done = false});
  final bool busy;
  final ClassError? error;
  final bool done;
}

class AnnouncementController extends Notifier<ComposeState> {
  @override
  ComposeState build() => const ComposeState();

  ClassroomRepository get _repo => ref.read(classroomRepositoryProvider);

  Future<bool> post(
    String classId,
    String title,
    String body, {
    bool pinned = false,
  }) async {
    if (state.busy) return false;
    final t = title.trim();
    final b = body.trim();
    if (t.isEmpty || t.length > 200) {
      state = const ComposeState(error: ClassInvalid('title'));
      return false;
    }
    if (b.isEmpty || b.length > 4000) {
      state = const ComposeState(error: ClassInvalid('body'));
      return false;
    }
    state = const ComposeState(busy: true);
    try {
      await _repo.postAnnouncement(classId, t, b, pinned: pinned);
      if (!ref.mounted) return false;
      state = const ComposeState(done: true);
      return true;
    } on ClassError catch (e) {
      if (!ref.mounted) return false;
      state = ComposeState(error: e);
      return false;
    }
  }
}

final announcementControllerProvider =
    NotifierProvider<AnnouncementController, ComposeState>(
      AnnouncementController.new,
    );

// ---------------------------------------------------------------- materials
class MaterialController extends Notifier<ComposeState> {
  @override
  ComposeState build() => const ComposeState();

  ClassroomRepository get _repo => ref.read(classroomRepositoryProvider);

  /// The app checks the link shape for a quick message; the server checks again.
  static bool isHttps(String url) {
    final u = Uri.tryParse(url.trim());
    return u != null && u.scheme == 'https' && u.host.contains('.');
  }

  Future<bool> add(String classId, MaterialDraft d, {PickedFile? file}) async {
    if (state.busy) return false;
    final title = d.title.trim();
    if (title.isEmpty || title.length > 200) {
      state = const ComposeState(error: ClassInvalid('title'));
      return false;
    }
    if (d.kind == MaterialKind.link && !isHttps(d.url ?? '')) {
      state = const ComposeState(error: ClassInvalid('link'));
      return false;
    }
    if (d.kind == MaterialKind.text && (d.body ?? '').trim().isEmpty) {
      state = const ComposeState(error: ClassInvalid('body'));
      return false;
    }
    if (d.kind == MaterialKind.file && file == null) {
      state = const ComposeState(error: ClassInvalid('file'));
      return false;
    }
    state = const ComposeState(busy: true);
    try {
      final fileId = d.kind == MaterialKind.file
          ? await _repo.uploadClassFile(file!)
          : null;
      await _repo.addMaterial(
        classId,
        MaterialDraft(
          title: title,
          kind: d.kind,
          url: d.url?.trim(),
          body: d.body,
          topic: d.topic,
          fileId: fileId,
          publish: d.publish,
        ),
      );
      if (!ref.mounted) return false;
      state = const ComposeState(done: true);
      return true;
    } on ClassError catch (e) {
      if (!ref.mounted) return false;
      state = ComposeState(error: e);
      return false;
    }
  }

  Future<bool> setPublished(String id, bool publish) async {
    try {
      await _repo.publishMaterial(id, publish);
      return true;
    } on ClassError catch (e) {
      if (ref.mounted) state = ComposeState(error: e);
      return false;
    }
  }

  Future<bool> delete(String id) async {
    try {
      await _repo.deleteMaterial(id);
      return true;
    } on ClassError catch (e) {
      if (ref.mounted) state = ComposeState(error: e);
      return false;
    }
  }

  /// Opens a link, or a file through a one-minute signed link, outside the app.
  Future<bool> open(ClassMaterial m) async {
    try {
      final url = switch (m.kind) {
        MaterialKind.link => m.url!,
        MaterialKind.file => await _repo.materialFileLink(m.id),
        MaterialKind.text => null,
      };
      if (url == null) return false;
      return await ref.read(linkOpenerProvider).open(url);
    } on ClassError catch (e) {
      if (ref.mounted) state = ComposeState(error: e);
      return false;
    }
  }
}

final materialControllerProvider =
    NotifierProvider<MaterialController, ComposeState>(MaterialController.new);

// ---------------------------------------------------------------- teacher request (the person)
class TeacherRequestState {
  const TeacherRequestState({
    this.loading = false,
    this.request,
    this.busy = false,
    this.error,
  });
  final bool loading;
  final TeacherRequest? request;
  final bool busy;
  final ClassError? error;
}

class TeacherRequestController extends Notifier<TeacherRequestState> {
  @override
  TeacherRequestState build() => const TeacherRequestState();

  ClassroomRepository get _repo => ref.read(classroomRepositoryProvider);

  Future<void> load() async {
    state = const TeacherRequestState(loading: true);
    try {
      final r = await _repo.myTeacherRequest();
      if (!ref.mounted) return;
      state = TeacherRequestState(request: r);
    } on ClassError catch (e) {
      if (!ref.mounted) return;
      state = TeacherRequestState(error: e);
    }
  }

  Future<bool> submit(String note) async {
    if (state.busy) return false;
    final n = note.trim();
    if (n.length > 500) {
      state = TeacherRequestState(request: state.request, error: const ClassInvalid('note'));
      return false;
    }
    state = TeacherRequestState(request: state.request, busy: true);
    try {
      await _repo.requestTeacherRole(n.isEmpty ? null : n);
      if (!ref.mounted) return false;
      await load();
      return true;
    } on ClassError catch (e) {
      if (!ref.mounted) return false;
      state = TeacherRequestState(request: state.request, error: e);
      return false;
    }
  }
}

final teacherRequestControllerProvider =
    NotifierProvider<TeacherRequestController, TeacherRequestState>(
      TeacherRequestController.new,
    );

// ---------------------------------------------------------------- staff queue
class TeacherApprovalState {
  const TeacherApprovalState({
    this.loading = false,
    this.items = const [],
    this.error,
    this.busy = false,
  });
  final bool loading;
  final List<PendingTeacherRequest> items;
  final ClassError? error;
  final bool busy;
}

class TeacherApprovalController extends Notifier<TeacherApprovalState> {
  @override
  TeacherApprovalState build() => const TeacherApprovalState();

  ClassroomRepository get _repo => ref.read(classroomRepositoryProvider);

  Future<void> load() async {
    state = const TeacherApprovalState(loading: true);
    try {
      final items = await _repo.pendingTeacherRequests();
      if (!ref.mounted) return;
      state = TeacherApprovalState(items: items);
    } on ClassError catch (e) {
      if (!ref.mounted) return;
      state = TeacherApprovalState(error: e);
    }
  }

  /// Rejecting needs a reason of 3 or more characters. The server checks again.
  Future<bool> review(String id, {required bool approve, String? reason}) async {
    if (state.busy) return false;
    if (!approve && (reason ?? '').trim().length < 3) {
      state = TeacherApprovalState(items: state.items, error: const ClassInvalid('reason'));
      return false;
    }
    state = TeacherApprovalState(items: state.items, busy: true);
    try {
      await _repo.reviewTeacherRequest(id, approve: approve, reason: reason?.trim());
      if (!ref.mounted) return false;
      await load();
      return true;
    } on ClassError catch (e) {
      if (!ref.mounted) return false;
      state = TeacherApprovalState(items: state.items, error: e);
      return false;
    }
  }
}

final teacherApprovalControllerProvider =
    NotifierProvider<TeacherApprovalController, TeacherApprovalState>(
      TeacherApprovalController.new,
    );
