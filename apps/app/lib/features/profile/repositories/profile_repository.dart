import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/errors.dart';
import '../../../core/supabase/supabase_provider.dart';
import '../models/profile_models.dart';

/// The only code that reads and writes the profile tables.
abstract class ProfileRepository {
  Future<Profile?> getMyProfile();
  Future<void> saveProfile(Profile p);
  Future<List<EducationEntry>> education();
  Future<void> addEducation({
    String? institution,
    String? degree,
    String? field,
    int? startYear,
    int? endYear,
  });
  Future<void> deleteEducation(String id);
  Future<List<WorkEntry>> work();
  Future<void> addWork({
    required String title,
    String? companyName,
    bool isCurrent = false,
    String? description,
  });
  Future<void> deleteWork(String id);
  Future<List<UserSkill>> mySkills();
  Future<List<Skill>> skillCatalog();
  Future<void> addSkill(String skillId, int level);
  Future<void> removeSkill(String skillId);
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

  @override
  Future<Profile?> getMyProfile() => _guard(() async {
    final row = await _c
        .from('profiles')
        .select()
        .eq('user_id', _uid)
        .maybeSingle();
    return row == null ? null : Profile.fromRow(row);
  });

  @override
  Future<void> saveProfile(Profile p) => _guard(() async {
    // Only columns a person may edit. is_alumni and embedding are server-controlled.
    final fields = {
      'headline': p.headline,
      'bio': p.bio,
      'batch_year': p.batchYear,
      'current_city': p.currentCity,
      'current_country': p.currentCountry,
      'linkedin_url': p.linkedinUrl,
      'github_url': p.githubUrl,
      'visibility': p.visibility.db,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    };
    final existing = await _c
        .from('profiles')
        .select('user_id')
        .eq('user_id', _uid)
        .maybeSingle();
    if (existing == null) {
      await _c.from('profiles').insert({'user_id': _uid, ...fields});
    } else {
      await _c.from('profiles').update(fields).eq('user_id', _uid);
    }
  });

  @override
  Future<List<EducationEntry>> education() => _guard(() async {
    final rows = await _c
        .from('education_entries')
        .select()
        .eq('user_id', _uid)
        .order('start_year', ascending: false);
    return rows.map(EducationEntry.fromRow).toList();
  });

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
  Future<void> deleteEducation(String id) => _guard(
    () =>
        _c.from('education_entries').delete().eq('id', id).eq('user_id', _uid),
  );

  @override
  Future<List<WorkEntry>> work() => _guard(() async {
    final rows = await _c
        .from('work_entries')
        .select('id, title, is_current, description, companies(name)')
        .eq('user_id', _uid)
        .order('start_date', ascending: false);
    return rows.map(WorkEntry.fromRow).toList();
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
      'title': title,
      'is_current': isCurrent,
      'description': description,
    });
  });

  @override
  Future<void> deleteWork(String id) => _guard(
    () => _c.from('work_entries').delete().eq('id', id).eq('user_id', _uid),
  );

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
            level: r['level'] as int?,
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
}

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => SupabaseProfileRepository(ref.watch(supabaseClientProvider)),
);
