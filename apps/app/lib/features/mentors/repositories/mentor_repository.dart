import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../../opportunities/models/opportunity_error.dart';
import '../../opportunities/repositories/opportunity_repository.dart';
import '../models/mentor_models.dart';

/// The only code that talks to Supabase for mentor matching. Every call is a SQL function, so the
/// server decides who may do what and is the only place a status changes.
abstract class MentorRepository {
  Future<List<Goal>> goals();
  Future<String> addGoal(GoalType type, String text, DateTime? date);
  Future<void> removeGoal(String goalId);
  Future<List<MentorSuggestion>> suggestions(String goalId);
  Future<String> request(String mentorId, String goalId, String message);
  Future<void> respond(String matchId, {required bool accept});
  Future<void> cancel(String matchId);
  Future<List<MentorMatch>> matches();
  Future<MentorSummary> summary();
}

class SupabaseMentorRepository implements MentorRepository {
  SupabaseMentorRepository(this._c);
  final SupabaseClient _c;

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } on PostgrestException catch (e) {
      if (e.message == 'mentor_full') throw const Invalid('mentor_full');
      throw mapOpportunityError(e);
    } catch (e) {
      throw mapOpportunityError(e);
    }
  }

  List<Map<String, dynamic>> _rows(Object? data) =>
      (data as List).cast<Map<String, dynamic>>();

  @override
  Future<List<Goal>> goals() => _guard(() async {
    final data = await _c.rpc('f2_my_goals');
    return _rows(data).map(Goal.fromRow).toList();
  });

  @override
  Future<String> addGoal(GoalType type, String text, DateTime? date) =>
      _guard(() async {
        final id = await _c.rpc(
          'f2_save_goal',
          params: {
            'p_type': type.db,
            'p_text': text.trim(),
            'p_date': date?.toIso8601String().substring(0, 10),
          },
        );
        return id as String;
      });

  @override
  Future<void> removeGoal(String goalId) =>
      _guard(() => _c.rpc('f2_remove_goal', params: {'p_goal': goalId}));

  @override
  Future<List<MentorSuggestion>> suggestions(String goalId) => _guard(() async {
    final data = await _c.rpc('f2_suggest_mentors', params: {'p_goal': goalId});
    return _rows(data).map(MentorSuggestion.fromRow).toList();
  });

  @override
  Future<String> request(String mentorId, String goalId, String message) =>
      _guard(() async {
        final id = await _c.rpc(
          'f2_request_mentor',
          params: {
            'p_mentor': mentorId,
            'p_goal': goalId,
            'p_message': message.trim().isEmpty ? null : message.trim(),
          },
        );
        return id as String;
      });

  @override
  Future<void> respond(String matchId, {required bool accept}) => _guard(
    () =>
        _c.rpc('f2_respond', params: {'p_match': matchId, 'p_accept': accept}),
  );

  @override
  Future<void> cancel(String matchId) =>
      _guard(() => _c.rpc('f2_cancel', params: {'p_match': matchId}));

  @override
  Future<List<MentorMatch>> matches() => _guard(() async {
    final data = await _c.rpc('f2_my_matches');
    return _rows(data).map(MentorMatch.fromRow).toList();
  });

  @override
  Future<MentorSummary> summary() => _guard(() async {
    final data = await _c.rpc('f2_mentor_summary');
    final rows = _rows(data);
    return rows.isEmpty
        ? const MentorSummary()
        : MentorSummary.fromRow(rows.first);
  });
}

final mentorRepositoryProvider = Provider<MentorRepository>(
  (ref) => SupabaseMentorRepository(ref.watch(supabaseClientProvider)),
);
