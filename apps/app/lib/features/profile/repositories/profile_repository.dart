import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/errors.dart';
import '../../../core/files/file_picker_service.dart';
import '../../../core/supabase/supabase_provider.dart';
import '../models/education.dart';
import '../models/employment.dart';
import '../models/field_visibility.dart';
import '../models/language_skill.dart';
import '../models/profile.dart';
import '../models/profile_bundle.dart';
import '../models/project.dart';
import '../models/reference.dart';
import '../models/skill.dart';
import '../models/training.dart';

/// The only code that reads and writes the profile tables and the profile files.
///
/// Reads: one call (`get_my_profile_bundle`) loads the whole profile screen; another member
/// is read with `get_member_profile`, which already hides what they marked hidden.
/// Writes: the person's own rows, under row level security. Verified marks, the CV link and
/// the photo link are set only by the database (see `register_profile_file`).
abstract class ProfileRepository {
  Future<ProfileBundle> loadBundle();
  Future<ProfileBundle> memberProfile(String userId);
  Future<({int score, List<String> missing})> completeness();

  // Whole-profile row. getMyProfile and saveProfile are also used by the CV autofill.
  Future<Profile?> getMyProfile();
  Future<void> saveProfile(Profile p);
  Future<void> savePersonal({
    required String fullName,
    String? headline,
    DateTime? dateOfBirth,
    String? gender,
    String? nationality,
    String? religion,
    String? bloodGroup,
    String? bio,
  });
  Future<void> saveContact({
    String? contactEmail,
    String? phone,
    String? city,
    String? country,
    String? linkedin,
    String? github,
    String? portfolio,
  });
  Future<void> saveObjective({String? objective, required List<String> openTo});
  Future<void> setProfileVisibility(ProfileVisibility v);
  Future<void> saveFieldVisibility(Map<String, FieldLevel> levels);

  // List sections: save inserts when the id is null, updates otherwise.
  Future<List<Education>> educationList();
  Future<void> saveEducation(Education e);
  Future<void> deleteEducation(String id);
  Future<List<Employment>> employmentList();
  Future<void> saveEmployment(Employment e);
  Future<void> deleteEmployment(String id);
  Future<List<Training>> trainingList();
  Future<void> saveTraining(Training t);
  Future<void> deleteTraining(String id);
  Future<List<LanguageSkill>> languageList();
  Future<void> saveLanguage(LanguageSkill l);
  Future<void> deleteLanguage(String id);
  Future<List<Project>> projectList();
  Future<void> saveProject(Project p);
  Future<void> deleteProject(String id);
  Future<List<Reference>> referenceList();
  Future<void> saveReference(Reference r);
  Future<void> deleteReference(String id);

  // Skills
  Future<List<UserSkill>> mySkills();
  Future<List<Skill>> skillCatalog();
  Future<void> addSkill(String skillId, int level);
  Future<void> removeSkill(String skillId);

  // Kept for the CV autofill, which saves its accepted items one by one.
  Future<void> addEducation({
    String? institution,
    String? degree,
    String? field,
    int? startYear,
    int? endYear,
  });
  Future<void> addWork({
    required String title,
    String? companyName,
    bool isCurrent = false,
    String? description,
  });

  // Files: kind is 'cv', 'avatar' or 'certificate'. Returns the new file id.
  Future<String> uploadProfileFile(String kind, PickedFile file);

  /// A link that works for 60 seconds. Never stored, never shared.
  Future<String> signedFileUrl(String fileId);
}

class SupabaseProfileRepository implements ProfileRepository {
  SupabaseProfileRepository(this._c);
  final SupabaseClient _c;

  String get _uid {
    final id = _c.auth.currentUser?.id;
    if (id == null) throw const DataException(DataFailure.permissionDenied);
    return id;
  }

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } catch (e) {
      throw wrapDataError(e);
    }
  }

  String? _clean(String? v) =>
      (v == null || v.trim().isEmpty) ? null : v.trim();

  String? _day(DateTime? d) => d?.toIso8601String().substring(0, 10);

  Map<String, dynamic> _asMap(Object? data) =>
      Map<String, dynamic>.from(data as Map);

  // ------------------------------------------------------------ reads
  @override
  Future<ProfileBundle> loadBundle() => _guard(() async {
    final data = await _c.rpc('get_my_profile_bundle');
    return ProfileBundle.fromJson(_asMap(data));
  });

  @override
  Future<ProfileBundle> memberProfile(String userId) => _guard(() async {
    final data = await _c.rpc(
      'get_member_profile',
      params: {'p_user': userId},
    );
    return ProfileBundle.fromMemberJson(_asMap(data));
  });

  @override
  Future<({int score, List<String> missing})> completeness() =>
      _guard(() async {
        final data = _asMap(
          await _c.rpc(
            'get_profile_completeness',
            params: {'p_user': _uid},
          ),
        );
        return (
          score: (data['score'] as num).toInt(),
          missing: ((data['missing'] as List?) ?? const [])
              .whereType<String>()
              .toList(),
        );
      });

  @override
  Future<Profile?> getMyProfile() => _guard(() async {
    final row = await _c
        .from('profiles')
        .select()
        .eq('user_id', _uid)
        .maybeSingle();
    return row == null ? null : Profile.fromRow(row);
  });

  // ------------------------------------------------------------ the profile row
  /// Updates the person's row, creating it first if it does not exist yet.
  Future<void> _writeProfile(Map<String, dynamic> fields) async {
    final all = {
      ...fields,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    };
    final existing = await _c
        .from('profiles')
        .select('user_id')
        .eq('user_id', _uid)
        .maybeSingle();
    if (existing == null) {
      await _c.from('profiles').insert({'user_id': _uid, ...all});
    } else {
      await _c.from('profiles').update(all).eq('user_id', _uid);
    }
  }

  @override
  Future<void> saveProfile(Profile p) => _guard(
    () => _writeProfile({
      'headline': p.headline,
      'bio': p.bio,
      'batch_year': p.batchYear,
      'current_city': p.currentCity,
      'current_country': p.currentCountry,
      'linkedin_url': p.linkedinUrl,
      'github_url': p.githubUrl,
      'visibility': p.visibility.db,
    }),
  );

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
  }) => _guard(() async {
    await _c
        .from('users')
        .update({'full_name': fullName.trim()})
        .eq('id', _uid);
    await _writeProfile({
      'headline': _clean(headline),
      'date_of_birth': _day(dateOfBirth),
      'gender': _clean(gender),
      'nationality': _clean(nationality),
      'religion': _clean(religion),
      'blood_group': _clean(bloodGroup),
      'bio': _clean(bio),
    });
  });

  @override
  Future<void> saveContact({
    String? contactEmail,
    String? phone,
    String? city,
    String? country,
    String? linkedin,
    String? github,
    String? portfolio,
  }) => _guard(
    () => _writeProfile({
      'contact_email': _clean(contactEmail),
      'phone': _clean(phone),
      'current_city': _clean(city),
      'current_country': _clean(country),
      'linkedin_url': _clean(linkedin),
      'github_url': _clean(github),
      'portfolio_url': _clean(portfolio),
    }),
  );

  @override
  Future<void> saveObjective({
    String? objective,
    required List<String> openTo,
  }) => _guard(
    () => _writeProfile({'objective': _clean(objective), 'open_to': openTo}),
  );

  @override
  Future<void> setProfileVisibility(ProfileVisibility v) =>
      _guard(() => _writeProfile({'visibility': v.db}));

  @override
  Future<void> saveFieldVisibility(Map<String, FieldLevel> levels) =>
      _guard(() async {
        if (levels.isEmpty) return;
        await _c
            .from('profile_field_visibility')
            .upsert([
              for (final e in levels.entries)
                {'user_id': _uid, 'field': e.key, 'level': e.value.db},
            ]);
      });

  // ------------------------------------------------------------ list helpers
  Future<List<Map<String, dynamic>>> _rows(String table, String order) async {
    final rows = await _c
        .from(table)
        .select()
        .eq('user_id', _uid)
        .order(order, ascending: false);
    return rows;
  }

  Future<void> _save(String table, String? id, Map<String, dynamic> fields) async {
    if (id == null) {
      await _c.from(table).insert({'user_id': _uid, ...fields});
    } else {
      await _c.from(table).update(fields).eq('id', id).eq('user_id', _uid);
    }
  }

  Future<void> _delete(String table, String id) =>
      _c.from(table).delete().eq('id', id).eq('user_id', _uid);

  // ------------------------------------------------------------ education
  @override
  Future<List<Education>> educationList() => _guard(() async {
    final rows = await _rows('education_entries', 'start_year');
    return rows.map(Education.fromRow).toList();
  });

  @override
  Future<void> saveEducation(Education e) => _guard(
    () => _save('education_entries', e.id, {
      'institution': _clean(e.institution),
      'degree': _clean(e.degree),
      'program': _clean(e.program),
      'field': _clean(e.field),
      'start_year': e.startYear,
      'end_year': e.isOngoing ? null : e.endYear,
      'is_ongoing': e.isOngoing,
      'result_kind': e.resultKind,
      'gpa': e.resultKind == 'cgpa' ? e.cgpa : null,
      'cgpa_scale': e.resultKind == 'cgpa' ? e.cgpaScale : null,
      'result_class': e.resultKind == 'class' ? _clean(e.resultClass) : null,
    }),
  );

  @override
  Future<void> deleteEducation(String id) =>
      _guard(() => _delete('education_entries', id));

  // ------------------------------------------------------------ employment
  @override
  Future<List<Employment>> employmentList() => _guard(() async {
    final rows = await _rows('work_entries', 'start_date');
    return rows.map(Employment.fromRow).toList();
  });

  @override
  Future<void> saveEmployment(Employment e) => _guard(() async {
    final name = _clean(e.companyName);
    String? companyId;
    if (name != null) {
      // Link to the companies table only when the name matches one exactly.
      final escaped = name.replaceAll('%', r'\%').replaceAll('_', r'\_');
      final found = await _c
          .from('companies')
          .select('id')
          .ilike('name', escaped)
          .limit(1)
          .maybeSingle();
      companyId = found?['id'] as String?;
    }
    await _save('work_entries', e.id, {
      'title': _clean(e.title),
      'company_name': name,
      'company_id': companyId,
      'department': _clean(e.department),
      'start_date': _day(e.startDate),
      'end_date': e.isCurrent ? null : _day(e.endDate),
      'is_current': e.isCurrent,
      'description': _clean(e.description),
    });
  });

  @override
  Future<void> deleteEmployment(String id) =>
      _guard(() => _delete('work_entries', id));

  // ------------------------------------------------------------ trainings
  @override
  Future<List<Training>> trainingList() => _guard(() async {
    final rows = await _rows('profile_trainings', 'year');
    return rows.map(Training.fromRow).toList();
  });

  @override
  Future<void> saveTraining(Training t) => _guard(
    () => _save('profile_trainings', t.id, {
      'title': _clean(t.title),
      'provider': _clean(t.provider),
      'year': t.year,
      'file_id': t.fileId,
    }),
  );

  @override
  Future<void> deleteTraining(String id) =>
      _guard(() => _delete('profile_trainings', id));

  // ------------------------------------------------------------ languages
  @override
  Future<List<LanguageSkill>> languageList() => _guard(() async {
    final rows = await _rows('profile_languages', 'name');
    return rows.map(LanguageSkill.fromRow).toList();
  });

  @override
  Future<void> saveLanguage(LanguageSkill l) => _guard(
    () => _save('profile_languages', l.id, {
      'name': _clean(l.name),
      'read_level': l.read.value,
      'write_level': l.write.value,
      'speak_level': l.speak.value,
    }),
  );

  @override
  Future<void> deleteLanguage(String id) =>
      _guard(() => _delete('profile_languages', id));

  // ------------------------------------------------------------ projects
  @override
  Future<List<Project>> projectList() => _guard(() async {
    final rows = await _rows('profile_projects', 'year');
    return rows.map(Project.fromRow).toList();
  });

  @override
  Future<void> saveProject(Project p) => _guard(
    () => _save('profile_projects', p.id, {
      'title': _clean(p.title),
      'link': _clean(p.link),
      'description': _clean(p.description),
      'year': p.year,
    }),
  );

  @override
  Future<void> deleteProject(String id) =>
      _guard(() => _delete('profile_projects', id));

  // ------------------------------------------------------------ references
  @override
  Future<List<Reference>> referenceList() => _guard(() async {
    final rows = await _rows('profile_references', 'name');
    return rows.map(Reference.fromRow).toList();
  });

  @override
  Future<void> saveReference(Reference r) => _guard(
    () => _save('profile_references', r.id, {
      'name': _clean(r.name),
      'position': _clean(r.position),
      'organization': _clean(r.organization),
      'relation': _clean(r.relation),
      'contact': _clean(r.contact),
    }),
  );

  @override
  Future<void> deleteReference(String id) =>
      _guard(() => _delete('profile_references', id));

  // ------------------------------------------------------------ skills
  @override
  Future<List<UserSkill>> mySkills() => _guard(() async {
    final rows = await _c
        .from('user_skills')
        .select('level, skills(id, name)')
        .eq('user_id', _uid);
    return rows
        .map(
          (r) => UserSkill(
            skill: Skill.fromRow(r['skills'] as Map<String, dynamic>),
            level: (r['level'] as num?)?.toInt(),
          ),
        )
        .toList();
  });

  @override
  Future<List<Skill>> skillCatalog() => _guard(() async {
    final rows = await _c.from('skills').select('id, name').order('name');
    return rows.map(Skill.fromRow).toList();
  });

  @override
  Future<void> addSkill(String skillId, int level) => _guard(() async {
    await _c.from('user_skills').upsert({
      'user_id': _uid,
      'skill_id': skillId,
      'level': level,
      'source': 'self',
    });
  });

  @override
  Future<void> removeSkill(String skillId) => _guard(
    () => _c
        .from('user_skills')
        .delete()
        .eq('user_id', _uid)
        .eq('skill_id', skillId),
  );

  // ------------------------------------------------------------ used by the CV autofill
  @override
  Future<void> addEducation({
    String? institution,
    String? degree,
    String? field,
    int? startYear,
    int? endYear,
  }) => _guard(() async {
    await _c.from('education_entries').insert({
      'user_id': _uid,
      'institution': institution,
      'degree': degree,
      'field': field,
      'start_year': startYear,
      'end_year': endYear,
    });
  });

  @override
  Future<void> addWork({
    required String title,
    String? companyName,
    bool isCurrent = false,
    String? description,
  }) => _guard(() async {
    String? companyId;
    final name = companyName?.trim();
    if (name != null && name.isNotEmpty) {
      final found = await _c
          .from('companies')
          .select('id')
          .ilike('name', name)
          .limit(1)
          .maybeSingle();
      companyId = found?['id'] as String?;
      companyId ??=
          (await _c
                  .from('companies')
                  .insert({'name': name})
                  .select('id')
                  .single())['id']
              as String;
    }
    await _c.from('work_entries').insert({
      'user_id': _uid,
      'company_id': companyId,
      'company_name': name,
      'title': title,
      'is_current': isCurrent,
      'description': description,
    });
  });

  // ------------------------------------------------------------ files
  String _randomId() {
    final r = Random.secure();
    return List.generate(12, (_) => r.nextInt(16).toRadixString(16)).join();
  }

  @override
  Future<String> uploadProfileFile(String kind, PickedFile file) =>
      _guard(() async {
        final dot = file.name.lastIndexOf('.');
        final ext = dot < 0 ? 'bin' : file.name.substring(dot + 1).toLowerCase();
        // The first folder must be the person's id: the storage rules check it.
        final key = '$_uid/$kind/${_randomId()}.$ext';
        await _c.storage
            .from('user-files')
            .uploadBinary(
              key,
              file.bytes,
              fileOptions: FileOptions(contentType: file.mime),
            );
        final id = await _c.rpc(
          'register_profile_file',
          params: {
            'p_kind': kind,
            'p_storage_key': key,
            'p_mime': file.mime,
            'p_size': file.bytes.length,
          },
        );
        return id as String;
      });

  @override
  Future<String> signedFileUrl(String fileId) => _guard(() async {
    final row = await _c
        .from('files')
        .select('bucket, storage_key')
        .eq('id', fileId)
        .single();
    return _c.storage
        .from(row['bucket'] as String)
        .createSignedUrl(row['storage_key'] as String, 60);
  });
}

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => SupabaseProfileRepository(ref.watch(supabaseClientProvider)),
);
