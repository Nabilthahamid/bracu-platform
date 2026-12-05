import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../staff/controllers/staff_controller.dart';
import '../models/opportunity.dart';
import '../models/opportunity_draft.dart';
import '../models/opportunity_error.dart';
import '../models/opportunity_states.dart';
import '../repositories/opportunity_repository.dart';
import 'opportunity_validators.dart';

/// Overridable in tests so "now" is fixed.
final opportunityClockProvider = Provider<DateTime>((ref) => DateTime.now());

/// The post form: edit the draft, see every problem at once, preview, then submit. Submitting
/// sends the post to staff review; nothing shows to others before approval.
class PostOpportunityController extends Notifier<PostState> {
  @override
  PostState build() => const PostState();

  OpportunityRepository get _repo => ref.read(opportunityRepositoryProvider);

  /// Starts a blank form, or one filled from [editing].
  Future<void> start({Opportunity? editing}) async {
    state = PostState(
      draft: editing == null ? const OpportunityDraft() : OpportunityDraft.fromOpportunity(editing),
      editingId: editing?.id,
    );
    try {
      final can = await _repo.canPost();
      final roles = await ref.read(myRolesProvider.future);
      if (!ref.mounted) return;
      state = state.copyWith(
        canPost: can,
        isAlumni: roles.contains('alumni') || roles.contains('ocsar_staff') || roles.contains('admin'),
      );
    } on OpportunityError catch (e) {
      if (ref.mounted) state = state.copyWith(error: e);
    }
  }

  void setDraft(OpportunityDraft d) =>
      state = state.copyWith(draft: d, issues: const {}, error: null);

  /// Checks the form. Returns true when it is fine; otherwise [PostState.issues] lists all problems.
  bool check() {
    final issues = validateDraft(state.draft, ref.read(opportunityClockProvider));
    state = state.copyWith(issues: issues, showPreview: false);
    return issues.isEmpty;
  }

  void showPreview() {
    if (check()) state = state.copyWith(showPreview: true);
  }

  void backToForm() => state = state.copyWith(showPreview: false);

  Future<bool> submit() async {
    if (!check()) return false;
    state = state.copyWith(submitting: true, error: null);
    try {
      final id = state.editingId;
      if (id == null) {
        await _repo.create(state.draft);
      } else {
        await _repo.update(id, state.draft);
      }
      if (!ref.mounted) return true;
      state = state.copyWith(submitting: false, submitted: true);
      return true;
    } on OpportunityError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(submitting: false, error: e);
      return false;
    }
  }
}

final postOpportunityControllerProvider =
    NotifierProvider<PostOpportunityController, PostState>(PostOpportunityController.new);
