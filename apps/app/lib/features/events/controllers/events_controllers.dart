import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../opportunities/models/opportunity_error.dart';
import '../models/event_models.dart';
import '../repositories/events_repository.dart';

/// The events list: upcoming or past, with Going / Not going.
class EventListController extends Notifier<EventListState> {
  @override
  EventListState build() => const EventListState();

  EventsRepository get _repo => ref.read(eventsRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final items = await _repo.events(past: state.past);
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, items: items);
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<void> showPast(bool past) {
    state = state.copyWith(past: past);
    return load();
  }

  Future<bool> setGoing(String id, bool going) async {
    state = state.copyWith(busyId: id, error: null);
    try {
      going ? await _repo.rsvp(id) : await _repo.cancelRsvp(id);
      final items = await _repo.events(past: state.past);
      if (!ref.mounted) return true;
      state = state.copyWith(busyId: null, items: items);
      return true;
    } on OpportunityError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busyId: null, error: e);
      return false;
    }
  }

  /// Staff only (the server refuses everyone else).
  Future<bool> cancelEvent(String id) async {
    state = state.copyWith(busyId: id, error: null);
    try {
      await _repo.cancelEvent(id);
      final items = await _repo.events(past: state.past);
      if (!ref.mounted) return true;
      state = state.copyWith(busyId: null, items: items);
      return true;
    } on OpportunityError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busyId: null, error: e);
      return false;
    }
  }
}

final eventListControllerProvider =
    NotifierProvider<EventListController, EventListState>(
      EventListController.new,
    );

/// The staff form that creates an event. Checks the obvious mistakes before calling the server.
class EventFormController extends Notifier<EventFormState> {
  @override
  EventFormState build() => const EventFormState();

  static List<EventIssue> check(EventDraft d, {DateTime? now}) {
    final issues = <EventIssue>[];
    final title = d.title.trim();
    if (title.length < 4 || title.length > 200) {
      issues.add(EventIssue.title);
    }
    final s = d.startsAt, e = d.endsAt;
    if (s == null || e == null || !e.isAfter(s) || s.isBefore(now ?? DateTime.now())) {
      issues.add(EventIssue.time);
    }
    if (d.capacity != null && (d.capacity! < 1 || d.capacity! > 10000)) {
      issues.add(EventIssue.capacity);
    }
    final u = d.url.trim();
    if (u.isNotEmpty && !(u.startsWith('https://') || u.startsWith('http://'))) {
      issues.add(EventIssue.link);
    }
    return issues;
  }

  Future<bool> submit(EventDraft d) async {
    final issues = check(d);
    if (issues.isNotEmpty) {
      state = EventFormState(issues: issues);
      return false;
    }
    state = const EventFormState(saving: true);
    try {
      await ref.read(eventsRepositoryProvider).createEvent(d);
      if (!ref.mounted) return true;
      state = const EventFormState(saved: true);
      return true;
    } on OpportunityError catch (e) {
      if (!ref.mounted) return false;
      state = EventFormState(error: e);
      return false;
    }
  }
}

final eventFormControllerProvider =
    NotifierProvider<EventFormController, EventFormState>(
      EventFormController.new,
    );

/// The announcements feed; staff can also post and delete.
class AnnouncementController extends Notifier<AnnouncementState> {
  @override
  AnnouncementState build() => const AnnouncementState();

  EventsRepository get _repo => ref.read(eventsRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final items = await _repo.announcements();
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, items: items);
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<bool> post(String title, String body) async {
    state = state.copyWith(posted: false, error: null);
    if (title.trim().length < 3 || body.trim().isEmpty) {
      state = state.copyWith(error: const Invalid('title'));
      return false;
    }
    try {
      await _repo.postAnnouncement(title, body);
      final items = await _repo.announcements();
      if (!ref.mounted) return true;
      state = state.copyWith(items: items, posted: true);
      return true;
    } on OpportunityError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(error: e);
      return false;
    }
  }

  Future<bool> delete(String id) async {
    state = state.copyWith(error: null);
    try {
      await _repo.deleteAnnouncement(id);
      final items = await _repo.announcements();
      if (!ref.mounted) return true;
      state = state.copyWith(items: items);
      return true;
    } on OpportunityError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(error: e);
      return false;
    }
  }
}

final announcementControllerProvider =
    NotifierProvider<AnnouncementController, AnnouncementState>(
      AnnouncementController.new,
    );

/// The staff impact page.
class ImpactController extends Notifier<ImpactState> {
  @override
  ImpactState build() => const ImpactState();

  Future<void> load({int? days}) async {
    final d = days ?? state.days;
    state = state.copyWith(loading: true, days: d, error: null);
    try {
      final s = await ref.read(eventsRepositoryProvider).impact(d);
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, summary: s);
    } on OpportunityError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }
}

final impactControllerProvider =
    NotifierProvider<ImpactController, ImpactState>(ImpactController.new);
