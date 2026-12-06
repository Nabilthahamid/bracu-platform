import 'package:bracu_platform/features/events/models/event_models.dart';
import 'package:bracu_platform/features/events/repositories/events_repository.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity_error.dart';

EventItem fakeEvent(
  String id, {
  String title = 'Career night',
  int going = 0,
  bool amGoing = false,
  int? capacity,
  bool cancelled = false,
  Duration startsIn = const Duration(days: 2),
}) => EventItem(
  id: id,
  title: title,
  description: 'A fake event',
  startsAt: DateTime.now().add(startsIn),
  endsAt: DateTime.now().add(startsIn + const Duration(hours: 2)),
  venue: 'Fake Hall',
  city: 'Dhaka',
  onlineUrl: amGoing ? 'https://example.test/join' : null,
  capacity: capacity,
  going: going,
  amGoing: amGoing,
  cancelled: cancelled,
);

class FakeEventsRepository implements EventsRepository {
  List<EventItem> items;
  List<Announcement> news = [];
  ImpactSummary summary = const ImpactSummary(
    activeMembers: 12,
    verifiedPlacements: 2,
    referralsByStatus: {'requested': 3},
  );
  OpportunityError? failNextWith;
  final calls = <String>[];

  FakeEventsRepository({List<EventItem>? items}) : items = items ?? [];

  void _maybeFail() {
    final f = failNextWith;
    if (f != null) {
      failNextWith = null;
      throw f;
    }
  }

  @override
  Future<List<EventItem>> events({bool past = false}) async {
    calls.add('events:$past');
    return List.of(items);
  }

  @override
  Future<void> rsvp(String id) async {
    calls.add('rsvp:$id');
    _maybeFail();
    items = [
      for (final e in items)
        e.id == id ? e.copyWith(amGoing: true, going: e.going + 1, onlineUrl: 'https://example.test/join') : e,
    ];
  }

  @override
  Future<void> cancelRsvp(String id) async {
    calls.add('cancelRsvp:$id');
    _maybeFail();
    items = [
      for (final e in items)
        e.id == id ? e.copyWith(amGoing: false, going: e.going - 1) : e,
    ];
  }

  @override
  Future<String> createEvent(EventDraft d) async {
    calls.add('create:${d.title}');
    _maybeFail();
    return 'new';
  }

  @override
  Future<void> cancelEvent(String id) async {
    calls.add('cancelEvent:$id');
    _maybeFail();
    items = [
      for (final e in items) e.id == id ? e.copyWith(cancelled: true) : e,
    ];
  }

  @override
  Future<List<Announcement>> announcements() async => List.of(news);

  @override
  Future<void> postAnnouncement(
    String title,
    String body, {
    DateTime? expires,
  }) async {
    calls.add('post:$title');
    _maybeFail();
    news = [
      Announcement(id: 'a${news.length + 1}', title: title, body: body),
      ...news,
    ];
  }

  @override
  Future<void> deleteAnnouncement(String id) async {
    calls.add('deleteAnn:$id');
    news = news.where((a) => a.id != id).toList();
  }

  @override
  Future<ImpactSummary> impact(int days) async {
    calls.add('impact:$days');
    _maybeFail();
    return summary.copyWith(days: days);
  }
}
