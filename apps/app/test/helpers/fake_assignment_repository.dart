import 'package:bracu_platform/core/files/file_picker_service.dart';
import 'package:bracu_platform/features/classroom/models/assignment_error.dart';
import 'package:bracu_platform/features/classroom/models/assignment_models.dart';
import 'package:bracu_platform/features/classroom/repositories/assignment_repository.dart';

Assignment fakeAssignment(
  String id, {
  AssignmentStatus status = AssignmentStatus.published,
  DateTime? due,
  AssignmentKind kind = AssignmentKind.text,
  bool allowLate = false,
  bool allowResubmit = false,
}) => Assignment(
  id: id,
  classId: 'c1',
  title: 'Homework $id',
  instructions: 'Solve it',
  dueAt: due ?? DateTime.now().add(const Duration(days: 2)),
  maxPoints: 10,
  allowLate: allowLate,
  latePenaltyPercent: 20,
  allowResubmit: allowResubmit,
  kind: kind,
  status: status,
);

/// One fake for the three repositories. [failWith] makes the next call throw once.
class FakeAssignmentRepository implements AssignmentRepository, ExamRepository, GradebookRepository {
  List<Assignment> items = [];
  MySubmission? mine;
  List<SubmissionRow> rows = [];
  List<GradebookItem> gradebook = [];
  List<GradebookRow> table = [];
  List<UpcomingItem> upcomingItems = [];
  List<Exam> examList = [];
  AssignmentError? failWith;
  final log = <String>[];

  void _maybeFail() {
    final f = failWith;
    if (f != null) {
      failWith = null;
      throw f;
    }
  }

  @override
  Future<List<Assignment>> assignments(String classId) async {
    _maybeFail();
    return List.of(items);
  }

  @override
  Future<Assignment> assignment(String id) async {
    _maybeFail();
    return items.firstWhere((a) => a.id == id, orElse: () => throw const AsgNotFound());
  }

  @override
  Future<List<RubricItem>> rubric(String assignmentId) async => const [];

  @override
  Future<String> create(String classId, AssignmentDraft d) async {
    _maybeFail();
    log.add('create:${d.title}');
    return 'new';
  }

  @override
  Future<String> createExam(String classId, ExamDraft d) async {
    log.add('createExam:${d.title}');
    return 'newExam';
  }

  @override
  Future<void> updateExam(ExamDraft d) async => log.add('updateExam');

  @override
  Future<void> update(AssignmentDraft d) async {
    _maybeFail();
    log.add('update');
  }

  @override
  Future<void> publish(String id) async => log.add('publish:$id');
  @override
  Future<void> close(String id) async => log.add('close:$id');
  @override
  Future<void> delete(String id) async => log.add('delete:$id');

  @override
  Future<MySubmission?> mySubmission(String assignmentId) async => mine;

  @override
  Future<List<String>> uploadSubmissionFiles(List<PickedFile> files) async {
    log.add('upload:${files.length}');
    return [for (var i = 0; i < files.length; i++) 'f$i'];
  }

  @override
  Future<SubmitReceipt> submit(String assignmentId, {String? body, List<String> fileIds = const []}) async {
    _maybeFail();
    log.add('submit:${body ?? ''}:${fileIds.length}');
    mine = MySubmission(id: 's1', status: 'submitted', submittedAt: DateTime.now(), version: 1, body: body);
    return SubmitReceipt(status: 'submitted', submittedAt: DateTime.now(), version: 1);
  }

  @override
  Future<List<SubmissionRow>> submissionRows(String assignmentId) async => List.of(rows);
  @override
  Future<List<SubmissionFile>> submissionFiles(String submissionId) async => const [];
  @override
  Future<String> submissionFileLink(String submissionId, String fileId) async => 'https://signed.example.test/$fileId';

  @override
  Future<void> grade(String submissionId, double points, {String? feedback, bool applyPenalty = false}) async {
    _maybeFail();
    log.add('grade:$submissionId:$points:${applyPenalty ? 'penalty' : ''}');
  }

  @override
  Future<int> publishGrades(String assignmentId) async {
    log.add('publishGrades');
    return 2;
  }

  @override
  Future<void> returnSubmission(String submissionId, String? note) async => log.add('return:$submissionId');

  // exams
  @override
  Future<List<Exam>> exams(String classId) async => List.of(examList);
  @override
  Future<void> recordScores(String examId, List<({String studentId, double points, String? remarks})> r) async =>
      log.add('scores:${r.length}');
  @override
  Future<int> publishScores(String examId) async => 1;
  @override
  Future<Map<String, double>> scores(String examId) async => {};

  // gradebook
  @override
  Future<List<GradebookItem>> myGradebook(String classId) async => gradebook;
  @override
  Future<List<GradebookRow>> classTable(String classId) async => List.of(table);
  @override
  Future<String> exportCsv(String classId) async => 'Student\n';
  @override
  Future<List<UpcomingItem>> upcoming() async => List.of(upcomingItems);
}
