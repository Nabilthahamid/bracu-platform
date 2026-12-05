import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../opportunities/models/opportunity_error.dart';
import '../models/meeting_models.dart';
import '../repositories/meetings_repository.dart';

/// "My meetings": every move is one call to the server, then the list is read again.
class MeetingListController extends Notifier<MeetingListState> {
  @override
  MeetingListState build() => const MeetingListState();

  MeetingsRepository get _repo => ref.read(meetingsRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(error: null);
    try {
      final items = await _repo.meetings();
      final email = await _repo.emailReminders();
      if (!ref.mounted) return;
      state = state.copyWith(
        loading: false,
        items: items,
        emailReminders: email,
      );
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<bool> _act(String id, Future<void> Function() move) async {
    state = state.copyWith(busyId: id, error: null);
    try {
      await move();
      final items = await _repo.meetings();
      if (!ref.mounted) return true;
      state = state.copyWith(busyId: null, items: items);
      return true;
    } on OpportunityError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busyId: null, error: e);
      return false;
    }
  }

  Future<bool> accept(Meeting m, String offerId) =>
      _act(m.id, () => _repo.accept(offerId));
  Future<bool> declineOffer(Meeting m, String offerId) =>
      _act(m.id, () => _repo.declineOffer(offerId));
  Future<bool> withdrawOffer(Meeting m, String offerId) =>
      _act(m.id, () => _repo.withdrawOffer(offerId));
  Future<bool> decline(Meeting m) =>
      _act(m.id, () => _repo.declineMeeting(m.id));
  Future<bool> cancel(Meeting m) => _act(m.id, () => _repo.cancel(m.id));
  Future<bool> complete(Meeting m) => _act(m.id, () => _repo.complete(m.id));

  /// A counter-offer. Checked here first so an obvious mistake makes no call.
  Future<bool> propose(Meeting m, TimeOffer offer, {DateTime? now}) {
    if (!timeLooksValid(offer, now ?? DateTime.now())) {
      state = state.copyWith(error: const Invalid('time'));
      return Future.value(false);
    }
    return _act(m.id, () => _repo.propose(m.id, offer));
  }

  Future<void> setEmailReminders(bool enabled) async {
    final before = state.emailReminders;
    state = state.copyWith(emailReminders: enabled, error: null);
    try {
      await _repo.setEmailReminders(enabled);
    } on OpportunityError catch (e) {
      if (ref.mounted) state = state.copyWith(emailReminders: before, error: e);
    }
  }
}

/// The server's rule: at least 15 minutes ahead, at most 60 days, 15 to 120 minutes long.
bool timeLooksValid(TimeOffer o, DateTime now) =>
    !o.startsAt.isBefore(now.add(const Duration(minutes: 15))) &&
    !o.startsAt.isAfter(now.add(const Duration(days: 60))) &&
    o.durationMin >= 15 &&
    o.durationMin <= 120 &&
    o.note.trim().length <= 300;

final meetingListControllerProvider =
    NotifierProvider<MeetingListController, MeetingListState>(
      MeetingListController.new,
    );

/// The "ask for a meeting" form: pick an alumnus, a kind, a topic, and up to 3 times.
class MeetingRequestController extends Notifier<MeetingRequestState> {
  @override
  MeetingRequestState build() => const MeetingRequestState();

  MeetingsRepository get _repo => ref.read(meetingsRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final c = await _repo.candidates();
      if (!ref.mounted) return;
      state = state.copyWith(
        loading: false,
        candidates: c,
        draft: c.length == 1
            ? state.draft.copyWith(alumniId: c.single.userId)
            : state.draft,
      );
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  void edit(MeetingDraft Function(MeetingDraft) change) =>
      state = state.copyWith(draft: change(state.draft), issues: const []);

  void addTime(TimeOffer t) {
    if (state.draft.times.length >= 3) {
      state = state.copyWith(issues: const [MeetingIssue.tooManyTimes]);
      return;
    }
    edit((d) => d.copyWith(times: [...d.times, t]));
  }

  void removeTime(int index) => edit(
    (d) => d.copyWith(
      times: [
        for (var i = 0; i < d.times.length; i++)
          if (i != index) d.times[i],
      ],
    ),
  );

  static List<MeetingIssue> check(MeetingDraft d, {DateTime? now}) {
    final n = now ?? DateTime.now();
    final issues = <MeetingIssue>[];
    if (d.alumniId == null) issues.add(MeetingIssue.candidate);
    final topic = d.topic.trim();
    if (topic.length < 4 || topic.length > 200) issues.add(MeetingIssue.topic);
    if (d.message.trim().length > 500) issues.add(MeetingIssue.message);
    if (d.times.length > 3) {
      issues.add(MeetingIssue.tooManyTimes);
    } else if (d.times.any((t) => !timeLooksValid(t, n))) {
      issues.add(MeetingIssue.time);
    }
    return issues;
  }

  Future<bool> submit() async {
    final issues = check(state.draft);
    if (issues.isNotEmpty) {
      state = state.copyWith(issues: issues);
      return false;
    }
    state = state.copyWith(submitting: true, error: null, issues: const []);
    try {
      await _repo.request(state.draft);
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

final meetingRequestControllerProvider =
    NotifierProvider<MeetingRequestController, MeetingRequestState>(
      MeetingRequestController.new,
    );
