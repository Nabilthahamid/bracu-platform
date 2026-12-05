import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../models/verification_models.dart';
import '../repositories/verification_repository.dart';

class VerificationController extends Notifier<VerificationState> {
  @override
  VerificationState build() => const VerificationState();

  VerificationRepository get _repo => ref.read(verificationRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, failure: null);
    try {
      final records = await _repo.myVerifications();
      state = state.copyWith(loading: false, records: records);
    } on DataException catch (e) {
      state = state.copyWith(loading: false, failure: e.failure);
    }
  }

  Future<void> claim(String token) async {
    final t = token.trim();
    if (t.isEmpty) {
      state = state.copyWith(claimFailure: ClaimFailure.empty, claimed: false);
      return;
    }
    state = state.copyWith(claiming: true, claimed: false, claimFailure: null);
    try {
      await _repo.claimRecord(t);
      state = state.copyWith(claiming: false, claimed: true);
      await load();
    } on ClaimException catch (e) {
      state = state.copyWith(claiming: false, claimFailure: e.failure);
    }
  }
}

final verificationControllerProvider =
    NotifierProvider<VerificationController, VerificationState>(
      VerificationController.new,
    );
