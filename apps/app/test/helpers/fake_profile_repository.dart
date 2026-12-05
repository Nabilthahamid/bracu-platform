import 'package:bracu_platform/core/errors.dart';
import 'package:bracu_platform/core/files/file_picker_service.dart';
import 'package:bracu_platform/features/profile/models/education.dart';
import 'package:bracu_platform/features/profile/models/employment.dart';
import 'package:bracu_platform/features/profile/models/field_visibility.dart';
import 'package:bracu_platform/features/profile/models/language_skill.dart';
import 'package:bracu_platform/features/profile/models/profile.dart';
import 'package:bracu_platform/features/profile/models/profile_bundle.dart';
import 'package:bracu_platform/features/profile/models/project.dart';
import 'package:bracu_platform/features/profile/models/reference.dart';
import 'package:bracu_platform/features/profile/models/skill.dart';
import 'package:bracu_platform/features/profile/models/training.dart';
import 'package:bracu_platform/features/profile/repositories/profile_repository.dart';

/// In-memory stand-in for the profile repository. Every call is logged in [calls].
class FakeProfileRepository implements ProfileRepository {
  Profile? profile = const Profile(userId: 'u1', fullName: 'Test Student');
  Map<String, FieldLevel> levels = {};
  List<Education> edu = [];
  List<Employment> jobs = [];
  List<Training> trainings = [];
  List<LanguageSkill> languages = [];
  List<Project> projects = [];
  List<Reference> references = [];
  List<UserSkill> mine = [];
  List<Skill> catalog = const [
    Skill(id: 's1', name: 'Python'),
    Skill(id: 's2', name: 'SQL'),
  ];
  int score = 20;
  List<String> missing = ['skills'];

  /// What another member sees (set per test).
  ProfileBundle? member;

  DataFailure? failNextWith;
  final calls = <String>[];
  Profile? lastSaved;
  PickedFile? lastUpload;
  String? lastUploadKind;
  int _seq = 0;

  void _maybeFail() {
    final f = failNextWith;
    if (f != null) {
      failNextWith = null;
      throw DataException(f);
    }
  }

  String _id(String p) => '$p${_seq++}';

  Profile get _p => profile ?? const Profile(userId: 'u1');

  @override
  Future<ProfileBundle> loadBundle() async {
    calls.add('loadBundle');
    _maybeFail();
    return ProfileBundle(
      profile: profile,
      visibility: levels,
      education: edu,
      employment: jobs,
      trainings: trainings,
      skills: mine,
      languages: languages,
      projects: projects,
      references: references,
      score: score,
      missing: missing,
    );
  }

  @override
  Future<ProfileBundle> memberProfile(String userId) async {
    calls.add('memberProfile:$userId');
    _maybeFail();
    final m = member;
    if (m == null) throw const DataException(DataFailure.notFound);
    return m;
  }

  @override
  Future<({int score, List<String> missing})> completeness() async =>
      (score: score, missing: missing);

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
  Future<void> savePersonal({
    required String fullName,
    String? headline,
    DateTime? dateOfBirth,
    String? gender,
    String? nationality,
    String? religion,
    String? bloodGroup,
    String? bio,
  }) async {
    calls.add('savePersonal:$fullName');
    _maybeFail();
    profile = _p.copyWith(
      fullName: fullName,
      headline: headline,
      dateOfBirth: dateOfBirth,
      gender: gender,
      nationality: nationality,
      religion: religion,
      bloodGroup: bloodGroup,
      bio: bio,
    );
  }

  @override
  Future<void> saveContact({
    String? contactEmail,
    String? phone,
    String? city,
    String? country,
    String? linkedin,
    String? github,
    String? portfolio,
  }) async {
    calls.add('saveContact');
    _maybeFail();
    profile = _p.copyWith(
      contactEmail: contactEmail,
      phone: phone,
      currentCity: city,
      currentCountry: country,
      linkedinUrl: linkedin,
      githubUrl: github,
      portfolioUrl: portfolio,
    );
  }

  @override
  Future<void> saveObjective({
    String? objective,
    required List<String> openTo,
  }) async {
    calls.add('saveObjective');
    _maybeFail();
    profile = _p.copyWith(objective: objective, openTo: openTo);
  }

  @override
  Future<void> setProfileVisibility(ProfileVisibility v) async {
    calls.add('setProfileVisibility:${v.db}');
    _maybeFail();
    profile = _p.copyWith(visibility: v);
  }

  @override
  Future<void> saveFieldVisibility(Map<String, FieldLevel> l) async {
    calls.add('saveFieldVisibility');
    _maybeFail();
    levels = {...levels, ...l};
  }

  // --- list sections: a tiny shared helper
  List<T> _upsert<T>(List<T> list, T item, String? id, String? Function(T) idOf,
      T Function(T, String) withId) {
    if (id == null) return [...list, withId(item, _id('n'))];
    return [for (final x in list) idOf(x) == id ? item : x];
  }

  @override
  Future<List<Education>> educationList() async {
    _maybeFail();
    return edu;
  }

  @override
  Future<void> saveEducation(Education e) async {
    calls.add('saveEducation:${e.institution}');
    _maybeFail();
    edu = _upsert(edu, e, e.id, (x) => x.id, (x, i) => x.copyWith(id: i));
  }

  @override
  Future<void> deleteEducation(String id) async {
    calls.add('deleteEducation:$id');
    edu = edu.where((e) => e.id != id).toList();
  }

  @override
  Future<List<Employment>> employmentList() async {
    _maybeFail();
    return jobs;
  }

  @override
  Future<void> saveEmployment(Employment e) async {
    calls.add('saveEmployment:${e.title}');
    _maybeFail();
    jobs = _upsert(jobs, e, e.id, (x) => x.id, (x, i) => x.copyWith(id: i));
  }

  @override
  Future<void> deleteEmployment(String id) async {
    calls.add('deleteEmployment:$id');
    jobs = jobs.where((e) => e.id != id).toList();
  }

  @override
  Future<List<Training>> trainingList() async {
    _maybeFail();
    return trainings;
  }

  @override
  Future<void> saveTraining(Training t) async {
    calls.add('saveTraining:${t.title}');
    _maybeFail();
    trainings = _upsert(trainings, t, t.id, (x) => x.id, (x, i) => x.copyWith(id: i));
  }

  @override
  Future<void> deleteTraining(String id) async {
    calls.add('deleteTraining:$id');
    trainings = trainings.where((e) => e.id != id).toList();
  }

  @override
  Future<List<LanguageSkill>> languageList() async {
    _maybeFail();
    return languages;
  }

  @override
  Future<void> saveLanguage(LanguageSkill l) async {
    calls.add('saveLanguage:${l.name}');
    _maybeFail();
    languages = _upsert(languages, l, l.id, (x) => x.id, (x, i) => x.copyWith(id: i));
  }

  @override
  Future<void> deleteLanguage(String id) async {
    calls.add('deleteLanguage:$id');
    languages = languages.where((e) => e.id != id).toList();
  }

  @override
  Future<List<Project>> projectList() async {
    _maybeFail();
    return projects;
  }

  @override
  Future<void> saveProject(Project p) async {
    calls.add('saveProject:${p.title}');
    _maybeFail();
    projects = _upsert(projects, p, p.id, (x) => x.id, (x, i) => x.copyWith(id: i));
  }

  @override
  Future<void> deleteProject(String id) async {
    calls.add('deleteProject:$id');
    projects = projects.where((e) => e.id != id).toList();
  }

  @override
  Future<List<Reference>> referenceList() async {
    _maybeFail();
    return references;
  }

  @override
  Future<void> saveReference(Reference r) async {
    calls.add('saveReference:${r.name}');
    _maybeFail();
    references = _upsert(references, r, r.id, (x) => x.id, (x, i) => x.copyWith(id: i));
  }

  @override
  Future<void> deleteReference(String id) async {
    calls.add('deleteReference:$id');
    references = references.where((e) => e.id != id).toList();
  }

  @override
  Future<List<UserSkill>> mySkills() async => mine;

  @override
  Future<List<Skill>> skillCatalog() async => catalog;

  @override
  Future<void> addSkill(String skillId, int level) async {
    calls.add('addSkill:$skillId:$level');
    _maybeFail();
    mine = [
      ...mine.where((s) => s.skill.id != skillId),
      UserSkill(skill: catalog.firstWhere((s) => s.id == skillId), level: level),
    ];
  }

  @override
  Future<void> removeSkill(String skillId) async {
    calls.add('removeSkill:$skillId');
    mine = mine.where((s) => s.skill.id != skillId).toList();
  }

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
      Education(
        id: _id('e'),
        institution: institution,
        degree: degree,
        field: field,
        startYear: startYear,
        endYear: endYear,
      ),
    ];
  }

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
      Employment(
        id: _id('w'),
        title: title,
        companyName: companyName,
        isCurrent: isCurrent,
      ),
    ];
  }

  @override
  Future<String> uploadProfileFile(String kind, PickedFile file) async {
    calls.add('upload:$kind');
    _maybeFail();
    lastUpload = file;
    lastUploadKind = kind;
    final id = _id('f');
    if (kind == 'cv') profile = _p.copyWith(cvFileId: id);
    if (kind == 'avatar') profile = _p.copyWith(avatarFileId: id);
    return id;
  }

  @override
  Future<String> signedFileUrl(String fileId) async {
    calls.add('signed:$fileId');
    return 'https://signed.example/$fileId?t=60';
  }
}
