import 'package:bracu_platform/core/errors.dart';
import 'package:bracu_platform/features/profile/models/profile_models.dart';
import 'package:bracu_platform/features/profile/repositories/profile_repository.dart';

class FakeProfileRepository implements ProfileRepository {
  Profile? profile = const Profile(userId: 'u1');
  List<EducationEntry> edu = [];
  List<WorkEntry> jobs = [];
  List<UserSkill> mine = [];
  List<Skill> catalog = const [
    Skill(id: 's1', name: 'Python'),
    Skill(id: 's2', name: 'SQL'),
  ];
  DataFailure? failNextWith;
  final calls = <String>[];
  Profile? lastSaved;

  void _maybeFail() {
    final f = failNextWith;
    if (f != null) {
      failNextWith = null;
      throw DataException(f);
    }
  }

  @override
  Future<Profile?> getMyProfile() async {
    _maybeFail();
    return profile;
  }

  @override
  Future<void> saveProfile(Profile p) async {
    calls.add('save');
    _maybeFail();
    lastSaved = p;
    profile = p.copyWith(userId: 'u1');
  }

  @override
  Future<List<EducationEntry>> education() async => edu;

  @override
  Future<void> addEducation({
    String? institution,
    String? degree,
    String? field,
    int? startYear,
    int? endYear,
  }) async {
    calls.add('addEducation:$institution');
    _maybeFail();
    edu = [
      ...edu,
      EducationEntry(
        id: 'e${edu.length}',
        institution: institution,
        degree: degree,
        field: field,
        startYear: startYear,
        endYear: endYear,
      ),
    ];
  }

  @override
  Future<void> deleteEducation(String id) async {
    calls.add('deleteEducation:$id');
    edu = edu.where((e) => e.id != id).toList();
  }

  @override
  Future<List<WorkEntry>> work() async => jobs;

  @override
  Future<void> addWork({
    required String title,
    String? companyName,
    bool isCurrent = false,
    String? description,
  }) async {
    calls.add('addWork:$title@$companyName');
    jobs = [
      ...jobs,
      WorkEntry(
        id: 'w${jobs.length}',
        title: title,
        companyName: companyName,
        isCurrent: isCurrent,
      ),
    ];
  }

  @override
  Future<void> deleteWork(String id) async {
    calls.add('deleteWork:$id');
    jobs = jobs.where((w) => w.id != id).toList();
  }

  @override
  Future<List<UserSkill>> mySkills() async => mine;

  @override
  Future<List<Skill>> skillCatalog() async => catalog;

  @override
  Future<void> addSkill(String skillId, int level) async {
    calls.add('addSkill:$skillId:$level');
    mine = [
      ...mine,
      UserSkill(
        skill: catalog.firstWhere((s) => s.id == skillId),
        level: level,
      ),
    ];
  }

  @override
  Future<void> removeSkill(String skillId) async {
    calls.add('removeSkill:$skillId');
    mine = mine.where((s) => s.skill.id != skillId).toList();
  }
}
