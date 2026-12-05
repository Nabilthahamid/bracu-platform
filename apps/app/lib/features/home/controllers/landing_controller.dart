import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/landing_models.dart';

/// State of the landing page: which role is picked and which feature card is open.
class LandingController extends Notifier<LandingState> {
  @override
  LandingState build() => const LandingState();

  /// Picking a role changes the list, so a card that is no longer shown is closed.
  void pickAudience(Audience a) {
    final open = state.openFeature;
    final stillShown =
        open == null || featuresFor(a).any((f) => f.number == open);
    state = LandingState(audience: a, openFeature: stillShown ? open : null);
  }

  /// Tapping an open card closes it; tapping another opens that one.
  void toggleFeature(int number) {
    state = LandingState(
      audience: state.audience,
      openFeature: state.openFeature == number ? null : number,
    );
  }
}

final landingControllerProvider =
    NotifierProvider.autoDispose<LandingController, LandingState>(
      LandingController.new,
    );
