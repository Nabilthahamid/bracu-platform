import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../models/privacy_models.dart';
import '../repositories/privacy_repository.dart';

class PrivacyController extends Notifier<PrivacyState> {
  @override
  PrivacyState build() => const PrivacyState();

  PrivacyRepository get _repo => ref.read(privacyRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, failure: null);
    try {
      final consents = await _repo.latestConsents();
      final requests = await _repo.myRequests();
      state = state.copyWith(
        loading: false,
        consents: consents,
        requests: requests,
      );
    } on DataException catch (e) {
      state = state.copyWith(loading: false, failure: e.failure);
    }
  }

  Future<void> setConsent(ConsentPurpose purpose, bool granted) async {
    final before = state.consents;
    // Show the change at once, roll back if the server refuses it.
    state = state.copyWith(
      consents: {...before, purpose: granted},
      failure: null,
    );
    try {
      await _repo.setConsent(purpose, granted);
    } on DataException catch (e) {
      state = state.copyWith(consents: before, failure: e.failure);
    }
  }

  Future<void> sendRequest(RequestKind kind, String? detail) async {
    state = state.copyWith(requestSent: false, failure: null);
    try {
      final d = detail?.trim();
      await _repo.createRequest(kind, (d == null || d.isEmpty) ? null : d);
      final requests = await _repo.myRequests();
      state = state.copyWith(requests: requests, requestSent: true);
    } on DataException catch (e) {
      state = state.copyWith(failure: e.failure);
    }
  }
}

final privacyControllerProvider =
    NotifierProvider<PrivacyController, PrivacyState>(PrivacyController.new);
