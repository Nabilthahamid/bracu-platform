import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/errors.dart';
import '../../../core/files/file_picker_service.dart';
import '../../../core/supabase/supabase_provider.dart';
import '../models/resume_models.dart';

class ResumeException implements Exception {
  const ResumeException(this.failure);
  final ResumeFailure failure;
}

/// Turns a database error from request_resume_parse into a [ResumeFailure].
ResumeFailure mapResumeError(Object error) {
  if (error is PostgrestException) {
    if (error.message.contains('ai_processing consent required')) {
      return ResumeFailure.consentMissing;
    }
    if (error.code == '53400') return ResumeFailure.dailyLimit;
    if (error.code == '22023') return ResumeFailure.unsupportedType;
  }
  return mapDataError(error) == DataFailure.network
      ? ResumeFailure.network
      : ResumeFailure.unknown;
}

abstract class ResumeRepository {
  /// Stores the file in the person's private folder and asks for it to be read.
  /// Returns the suggestion id.
  Future<String> uploadAndRequest(PickedFile file);
  Future<ResumeSuggestion> fetch(String id);

  /// Records the person's decision (accepted or rejected).
  Future<void> decide(String id, {required bool accepted});
}

class SupabaseResumeRepository implements ResumeRepository {
  SupabaseResumeRepository(this._c);
  final SupabaseClient _c;

  static String _randomId() {
    final r = Random.secure();
    return List.generate(
      16,
      (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
  }

  @override
  Future<String> uploadAndRequest(PickedFile file) async {
    try {
      final uid = _c.auth.currentUser?.id;
      if (uid == null) throw const ResumeException(ResumeFailure.unknown);
      final dot = file.name.lastIndexOf('.');
      final ext = dot < 0 ? 'bin' : file.name.substring(dot + 1).toLowerCase();
      // The first folder name must be the person's id: storage rules check it.
      final key = '$uid/resume/${_randomId()}.$ext';
      await _c.storage
          .from('user-files')
          .uploadBinary(
            key,
            file.bytes,
            fileOptions: FileOptions(contentType: file.mime),
          );
      final id = await _c.rpc(
        'request_resume_parse',
        params: {
          'p_storage_key': key,
          'p_mime_type': file.mime,
          'p_size_bytes': file.bytes.length,
        },
      );
      return id as String;
    } on ResumeException {
      rethrow;
    } catch (e) {
      throw ResumeException(mapResumeError(e));
    }
  }

  @override
  Future<ResumeSuggestion> fetch(String id) async {
    try {
      final row = await _c
          .from('profile_suggestions')
          .select('id, parse_status, error_code, suggested')
          .eq('id', id)
          .single();
      return ResumeSuggestion.fromRow(row);
    } catch (e) {
      throw ResumeException(mapResumeError(e));
    }
  }

  @override
  Future<void> decide(String id, {required bool accepted}) async {
    try {
      await _c.rpc(
        'decide_profile_suggestion',
        params: {'suggestion': id, 'accept': accepted},
      );
    } catch (e) {
      throw ResumeException(mapResumeError(e));
    }
  }
}

final resumeRepositoryProvider = Provider<ResumeRepository>(
  (ref) => SupabaseResumeRepository(ref.watch(supabaseClientProvider)),
);
