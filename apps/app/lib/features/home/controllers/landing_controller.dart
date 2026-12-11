import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/landing_models.dart';

/// State of the landing page: who is visiting, which journey step is open, event details.
class LandingController extends Notifier<LandingState> {
  @override
  LandingState build() => const LandingState();

  void pickAudience(Audience a) => state = state.copyWith(audience: a);

  /// Steps outside the list are ignored.
  void openStep(int i) {
    if (i < 0 || i >= journeySteps) return;
    state = state.copyWith(openStep: i);
  }

  void toggleEvent() => state = state.copyWith(eventOpen: !state.eventOpen);
}

final landingControllerProvider =
    NotifierProvider.autoDispose<LandingController, LandingState>(
      LandingController.new,
    );
