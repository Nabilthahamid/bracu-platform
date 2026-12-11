import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/hub_state.dart';

class HubController extends Notifier<HubState> {
  @override
  HubState build() => const HubState();

  void pick(HubCategory c) => state = state.copyWith(category: c);

  void search(String q) => state = state.copyWith(query: q);

  void toggleFavourite(String key) {
    final next = {...state.favourites};
    if (!next.remove(key)) next.add(key);
    state = state.copyWith(favourites: next);
  }
}

final hubControllerProvider = NotifierProvider<HubController, HubState>(HubController.new);
