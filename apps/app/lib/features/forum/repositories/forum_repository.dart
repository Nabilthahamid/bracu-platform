import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../models/answer.dart';
import '../models/comment.dart';
import '../models/forum_error.dart';
import '../models/forum_report.dart';
import '../models/forum_states.dart';
import '../models/question.dart';
import '../models/tag.dart';

/// The only forum code that talks to Supabase. It reads the public views and calls the SQL
/// functions; it never reads the base tables (those hold the author of anonymous posts).
/// Every method either returns models or throws a [ForumError].
abstract class ForumRepository {
  Future<List<Tag>> tags({bool includeInactive = false});
  Future<List<Question>> searchQuestions({
    String? query,
    String? tagId,
    QuestionSort sort = QuestionSort.newest,
    int limit = 20,
    int offset = 0,
  });
  Future<Question> question(String id);
  Future<List<Answer>> answers(String questionId);
  Future<List<Comment>> comments(List<String> targetIds);

  Future<String> postQuestion({
    required String title,
    String? body,
    required List<String> tagIds,
    required bool isAnonymous,
  });
  Future<void> postAnswer(String questionId, String body);
  Future<void> postComment(String targetKind, String targetId, String body);

  /// [value] is 1, -1, or 0 to take a vote back. Returns the new score.
  Future<int> castVote(String targetKind, String targetId, int value);
  Future<void> acceptAnswer(String questionId, String answerId);
  Future<void> editContent(String kind, String id, String newBody);
  Future<void> deleteContent(String kind, String id);
  Future<void> reportContent(
    String targetKind,
    String targetId,
    String reason, {
    String? detail,
  });

  // Staff only. The server checks the role again on every call.
  Future<List<ForumReport>> reportQueue();
  Future<void> resolveReport(String reportId, String action, {String? note});
  Future<String?> revealAuthor(String questionId);
  Future<void> saveTag(String name, {bool isActive = true});
}

/// Turns a server error into a [ForumError]. Pure, so it can be unit tested.
ForumError mapForumError(Object error) {
  if (error is ForumError) return error;
  if (error is PostgrestException) {
    final m = error.message;
    if (m == 'rate_limited') return const RateLimited();
    if (m == 'not_allowed' || error.code == '42501') return const NotAllowed();
    if (m == 'not_found' || error.code == 'P0002' || error.code == 'PGRST116') {
      return const NotFound();
    }
    if (m.startsWith('invalid_')) return Invalid(m.substring(8));
    if (error.code == '22023' ||
        error.code == '23514' ||
        error.code == '23505') {
      return const Invalid();
    }
    return Unknown(m);
  }
  if (error is AuthRetryableFetchException) return const NetworkProblem();
  final text = error.toString();
  if (text.contains('SocketException') || text.contains('ClientException')) {
    return const NetworkProblem();
  }
  return Unknown(text);
}

class SupabaseForumRepository implements ForumRepository {
  SupabaseForumRepository(this._c);
  final SupabaseClient _c;

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } catch (e) {
      throw mapForumError(e);
    }
  }

  List<Map<String, dynamic>> _rows(Object? data) =>
      (data as List).cast<Map<String, dynamic>>();

  @override
  Future<List<Tag>> tags({bool includeInactive = false}) => _guard(() async {
    var q = _c.from('tags').select('id, name, is_active');
    if (!includeInactive) q = q.eq('is_active', true);
    final rows = await q.order('name');
    return rows.map(Tag.fromRow).toList();
  });

  @override
  Future<List<Question>> searchQuestions({
    String? query,
    String? tagId,
    QuestionSort sort = QuestionSort.newest,
    int limit = 20,
    int offset = 0,
  }) => _guard(() async {
    final data = await _c.rpc(
      'search_questions',
      params: {
        'p_query': query,
        'p_tag_id': tagId,
        'p_sort': sort.name,
        'p_limit': limit,
        'p_offset': offset,
      },
    );
    return _rows(data).map(Question.fromRow).toList();
  });

  @override
  Future<Question> question(String id) => _guard(() async {
    final row = await _c
        .from('questions_public')
        .select()
        .eq('id', id)
        .maybeSingle();
    if (row == null) throw const NotFound();
    return Question.fromRow(row);
  });

  @override
  Future<List<Answer>> answers(String questionId) => _guard(() async {
    final rows = await _c
        .from('answers_public')
        .select()
        .eq('question_id', questionId)
        .order('is_accepted', ascending: false)
        .order('score', ascending: false)
        .order('created_at');
    return rows.map(Answer.fromRow).toList();
  });

  @override
  Future<List<Comment>> comments(List<String> targetIds) => _guard(() async {
    if (targetIds.isEmpty) return <Comment>[];
    final rows = await _c
        .from('comments_public')
        .select()
        .inFilter('target_id', targetIds)
        .order('created_at');
    return rows.map(Comment.fromRow).toList();
  });

  @override
  Future<String> postQuestion({
    required String title,
    String? body,
    required List<String> tagIds,
    required bool isAnonymous,
  }) => _guard(() async {
    final id = await _c.rpc(
      'post_question',
      params: {
        'p_title': title,
        'p_body': body,
        'p_tag_ids': tagIds,
        'p_is_anonymous': isAnonymous,
      },
    );
    return id as String;
  });

  @override
  Future<void> postAnswer(String questionId, String body) => _guard(() async {
    await _c.rpc(
      'post_answer',
      params: {'p_question_id': questionId, 'p_body': body},
    );
  });

  @override
  Future<void> postComment(String targetKind, String targetId, String body) =>
      _guard(() async {
        await _c.rpc(
          'post_comment',
          params: {
            'p_target_kind': targetKind,
            'p_target_id': targetId,
            'p_body': body,
          },
        );
      });

  @override
  Future<int> castVote(String targetKind, String targetId, int value) =>
      _guard(() async {
        final score = await _c.rpc(
          'cast_vote',
          params: {
            'p_target_kind': targetKind,
            'p_target_id': targetId,
            'p_value': value,
          },
        );
        return (score as num).toInt();
      });

  @override
  Future<void> acceptAnswer(String questionId, String answerId) =>
      _guard(() async {
        await _c.rpc(
          'accept_answer',
          params: {'p_question_id': questionId, 'p_answer_id': answerId},
        );
      });

  @override
  Future<void> editContent(String kind, String id, String newBody) =>
      _guard(() async {
        await _c.rpc(
          'edit_content',
          params: {'p_kind': kind, 'p_id': id, 'p_new_body': newBody},
        );
      });

  @override
  Future<void> deleteContent(String kind, String id) => _guard(() async {
    await _c.rpc('delete_content', params: {'p_kind': kind, 'p_id': id});
  });

  @override
  Future<void> reportContent(
    String targetKind,
    String targetId,
    String reason, {
    String? detail,
  }) => _guard(() async {
    await _c.rpc(
      'report_content',
      params: {
        'p_target_kind': targetKind,
        'p_target_id': targetId,
        'p_reason': reason,
        'p_detail': detail,
      },
    );
  });

  @override
  Future<List<ForumReport>> reportQueue() => _guard(() async {
    final data = await _c.rpc('staff_report_queue');
    return _rows(data).map(ForumReport.fromRow).toList();
  });

  @override
  Future<void> resolveReport(String reportId, String action, {String? note}) =>
      _guard(() async {
        await _c.rpc(
          'staff_resolve_report',
          params: {'p_report_id': reportId, 'p_action': action, 'p_note': note},
        );
      });

  @override
  Future<String?> revealAuthor(String questionId) => _guard(() async {
    final data = await _c.rpc(
      'staff_reveal_author',
      params: {'p_question_id': questionId},
    );
    final rows = _rows(data);
    return rows.isEmpty ? null : rows.first['author_name'] as String?;
  });

  @override
  Future<void> saveTag(String name, {bool isActive = true}) => _guard(() async {
    await _c.rpc(
      'staff_manage_tag',
      params: {'p_name': name, 'p_is_active': isActive},
    );
  });
}

final forumRepositoryProvider = Provider<ForumRepository>(
  (ref) => SupabaseForumRepository(ref.watch(supabaseClientProvider)),
);
