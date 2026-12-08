import 'package:bracu_platform/features/classroom/models/assignment_error.dart';
import 'package:bracu_platform/features/classroom/models/quiz_models.dart';
import 'package:bracu_platform/features/classroom/repositories/quiz_repository.dart';

Quiz fakeQuiz(
  String id, {
  String status = 'published',
  DateTime? opens,
  DateTime? closes,
  int maxAttempts = 1,
  bool showAnswers = false,
}) => Quiz(
  id: id,
  classId: 'c1',
  title: 'Quiz $id',
  instructions: 'Be quick',
  durationMinutes: 20,
  opensAt: opens ?? DateTime.now().subtract(const Duration(hours: 1)),
  closesAt: closes ?? DateTime.now().add(const Duration(days: 1)),
  maxAttempts: maxAttempts,
  showAnswers: showAnswers,
  status: status,
);

MyAttempt fakeAttempt(String id, {int no = 1, String status = 'submitted', bool published = false, double? points, DateTime? due}) => MyAttempt(
  id: id,
  no: no,
  status: status,
  dueAt: due ?? DateTime.now().add(const Duration(minutes: 10)),
  published: published,
  max: 8,
  points: points,
);

/// Answers from memory. [failWith] makes the next call throw once. Nothing here knows a correct answer
/// unless a test puts it in [reviewRows].
class FakeQuizRepository implements QuizRepository {
  List<LessonModule> modules = [];
  List<Lesson> lessonList = [];
  Set<String> done = {};
  Progress progressValue = const Progress();
  List<BankQuestion> bank = [];
  List<Quiz> quizList = [];
  List<MyAttempt> mine = [];
  List<AttemptRow> rows = [];
  List<AttemptQuestion> questionList = [];
  List<ReviewRow> reviewRows = [];
  AttemptResult result = const AttemptResult(status: 'submitted', published: false, max: 8);
  DateTime due = DateTime.now().add(const Duration(minutes: 10));
  AssignmentError? failWith;
  AssignmentError? failSaveWith;
  final log = <String>[];

  void _maybeFail() {
    final f = failWith;
    if (f != null) {
      failWith = null;
      throw f;
    }
  }

  @override
  Future<({List<LessonModule> modules, List<Lesson> lessons, Set<String> done})> lessons(String classId) async {
    _maybeFail();
    return (modules: List.of(modules), lessons: List.of(lessonList), done: Set.of(done));
  }

  @override
  Future<Progress> progress(String classId) async => progressValue;
  @override
  Future<void> createModule(String classId, String title) async {
    _maybeFail();
    log.add('module:$title');
  }

  @override
  Future<void> deleteModule(String id) async => log.add('deleteModule:$id');
  @override
  Future<void> addLesson(String moduleId, {required String title, required String kind, String? body, String? url}) async {
    _maybeFail();
    log.add('lesson:$title:$kind');
  }

  @override
  Future<void> publishLesson(String id, bool publish) async => log.add('publishLesson:$id:$publish');
  @override
  Future<void> deleteLesson(String id) async => log.add('deleteLesson:$id');
  @override
  Future<void> markDone(String lessonId, bool d) async {
    _maybeFail();
    log.add('done:$lessonId:$d');
  }

  @override
  Future<List<BankQuestion>> questions(String classId) async {
    _maybeFail();
    return List.of(bank);
  }

  @override
  Future<void> addQuestion(String classId, QuestionDraft d) async {
    _maybeFail();
    log.add('addQuestion:${questionKindKey(d.kind)}');
  }

  @override
  Future<void> deleteQuestion(String id) async => log.add('deleteQuestion:$id');

  @override
  Future<List<Quiz>> quizzes(String classId) async {
    _maybeFail();
    return List.of(quizList);
  }

  @override
  Future<Quiz> quiz(String id) async {
    _maybeFail();
    return quizList.firstWhere((q) => q.id == id, orElse: () => throw const AsgNotFound());
  }

  @override
  Future<String> createQuiz(String classId, QuizDraft d) async {
    _maybeFail();
    log.add('createQuiz:${d.title}:${d.items.length}');
    return 'newQuiz';
  }

  @override
  Future<void> publishQuiz(String id) async => log.add('publishQuiz:$id');
  @override
  Future<void> closeQuiz(String id) async => log.add('closeQuiz:$id');
  @override
  Future<void> deleteQuiz(String id) async => log.add('deleteQuiz:$id');
  @override
  Future<List<AttemptRow>> attemptsOf(String quizId) async => List.of(rows);
  @override
  Future<int> publishResults(String quizId) async {
    log.add('publishResults');
    return 2;
  }

  @override
  Future<void> gradeShort(String attemptId, String questionId, double points, String? feedback) async {
    _maybeFail();
    log.add('gradeShort:$questionId:$points');
  }

  @override
  Future<List<MyAttempt>> myAttempts(String quizId) async => List.of(mine);

  @override
  Future<AttemptStart> start(String quizId) async {
    _maybeFail();
    log.add('start:$quizId');
    return AttemptStart(attemptId: 'at1', dueAt: due);
  }

  @override
  Future<List<AttemptQuestion>> attemptQuestions(String attemptId) async => List.of(questionList);

  @override
  Future<void> saveAnswer(String attemptId, String questionId, String answer) async {
    final f = failSaveWith;
    if (f != null) throw f;
    log.add('save:$questionId:$answer');
  }

  @override
  Future<AttemptResult> submit(String attemptId) async {
    _maybeFail();
    log.add('submit');
    return result;
  }

  @override
  Future<List<ReviewRow>> review(String attemptId) async {
    _maybeFail();
    return List.of(reviewRows);
  }
}
