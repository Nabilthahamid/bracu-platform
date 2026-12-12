import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/ask_models.dart';
import '../repositories/ask_repository.dart';

// ---------------------------------------------------------------- the asker, one question
class AskCardState {
  const AskCardState({this.status, this.busy = false, this.error});

  /// null until loaded; the card stays hidden until then.
  final AskStatus? status;
  final bool busy;
  final AskError? error;
}

class AskCardController extends Notifier<AskCardState> {
  AskCardController(this.questionId);
  final String questionId;

  @override
  AskCardState build() => const AskCardState();

  Future<void> load() async {
    try {
      final s = await ref.read(askRepositoryProvider).status(questionId);
      if (ref.mounted) state = AskCardState(status: s);
    } catch (e) {
      // The card is an extra on the question page: a failed load only keeps it hidden.
      if (ref.mounted) state = AskCardState(status: state.status, error: mapAskError(e));
    }
  }

  Future<bool> send() async {
    if (state.busy) return false;
    state = AskCardState(status: state.status, busy: true);
    try {
      await ref.read(askRepositoryProvider).ask(questionId);
      if (!ref.mounted) return false;
      await load();
      return true;
    } on AskError catch (e) {
      if (ref.mounted) state = AskCardState(status: state.status, error: e);
      return false;
    }
  }
}

final askCardControllerProvider = NotifierProvider.family<AskCardController, AskCardState, String>(AskCardController.new);

// ---------------------------------------------------------------- the alumnus: inbox and settings
class AskInboxState {
  const AskInboxState({this.loading = false, this.offers = const [], this.settings, this.error, this.busy = false});
  final bool loading;
  final List<AskOffer> offers;
  final AskSettings? settings;
  final AskError? error;
  final bool busy;
}

class AskInboxController extends Notifier<AskInboxState> {
  @override
  AskInboxState build() => const AskInboxState();

  AskRepository get _repo => ref.read(askRepositoryProvider);

  Future<void> load() async {
    state = AskInboxState(loading: true, offers: state.offers, settings: state.settings);
    try {
      final s = await _repo.settings();
      final o = await _repo.inbox();
      if (ref.mounted) state = AskInboxState(settings: s, offers: o);
    } on AskError catch (e) {
      if (ref.mounted) state = AskInboxState(settings: state.settings, offers: state.offers, error: e);
    }
  }

  Future<bool> respond(String routeId, bool accept) async {
    if (state.busy) return false;
    state = AskInboxState(offers: state.offers, settings: state.settings, busy: true);
    try {
      await _repo.respond(routeId, accept);
      if (!ref.mounted) return false;
      await load();
      return true;
    } on AskError catch (e) {
      if (ref.mounted) state = AskInboxState(offers: state.offers, settings: state.settings, error: e);
      return false;
    }
  }

  /// Switches show the new value at once and go back if the server refuses.
  Future<bool> save(AskSettings next) async {
    final before = state.settings;
    if (before == null || next.weeklyLimit < 1 || next.weeklyLimit > 10) return false;
    state = AskInboxState(offers: state.offers, settings: next, busy: true);
    try {
      await _repo.saveSettings(next);
      if (ref.mounted) state = AskInboxState(offers: state.offers, settings: next);
      return true;
    } on AskError catch (e) {
      if (ref.mounted) state = AskInboxState(offers: state.offers, settings: before, error: e);
      return false;
    }
  }
}

final askInboxControllerProvider = NotifierProvider<AskInboxController, AskInboxState>(AskInboxController.new);
