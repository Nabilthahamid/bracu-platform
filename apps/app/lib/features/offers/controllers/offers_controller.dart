import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../opportunities/models/opportunity_error.dart';
import '../models/offer_settings.dart';
import '../repositories/offers_repository.dart';

/// "What I offer": switches for referrals, meetings, mentoring and so on.
class OffersController extends Notifier<OfferState> {
  @override
  OfferState build() => const OfferState();

  OffersRepository get _repo => ref.read(offersRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final s = await _repo.load();
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, settings: s);
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  void change(OfferSettings Function(OfferSettings) edit) =>
      state = state.copyWith(settings: edit(state.settings), saved: false);

  Future<bool> save() async {
    state = state.copyWith(saving: true, saved: false, error: null);
    try {
      await _repo.save(state.settings);
      if (!ref.mounted) return true;
      state = state.copyWith(saving: false, saved: true);
      return true;
    } on OpportunityError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(saving: false, error: e);
      return false;
    }
  }
}

final offersControllerProvider = NotifierProvider<OffersController, OfferState>(
  OffersController.new,
);
