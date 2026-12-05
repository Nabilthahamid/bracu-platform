import 'package:bracu_platform/features/meetings/models/meeting_models.dart';
import 'package:bracu_platform/features/meetings/repositories/meetings_repository.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity_error.dart';

Meeting fakeMeeting(
  String id, {
  String myRole = 'student',
  MeetingStatus status = MeetingStatus.requested,
  List<MeetingOffer> offers = const [],
  DateTime? scheduledAt,
}) => Meeting(
  id: id,
  myRole: myRole,
  otherId: 'x1',
  otherName: 'Fake Alumna',
  topic: 'Backend career',
  status: status,
  scheduledAt: scheduledAt,
  offers: offers,
);

MeetingOffer fakeOffer(String id, {bool mine = false}) => MeetingOffer(
  id: id,
  mine: mine,
  startsAt: DateTime.now().add(const Duration(days: 2)),
);

class FakeMeetingsRepository implements MeetingsRepository {
  List<MeetingCandidate> candidateList = const [
    MeetingCandidate(userId: 'a1', fullName: 'Fake Alumna'),
  ];
  List<Meeting> items = [];
  bool email = true;
  OpportunityError? failNextWith;
  final calls = <String>[];
  MeetingDraft? lastDraft;

  void _maybeFail() {
    final f = failNextWith;
    if (f != null) {
      failNextWith = null;
      throw f;
    }
  }

  @override
  Future<List<MeetingCandidate>> candidates() async => candidateList;

  @override
  Future<String> request(MeetingDraft draft) async {
    calls.add('request:${draft.alumniId}');
    _maybeFail();
    lastDraft = draft;
    return 'm-new';
  }

  @override
  Future<List<Meeting>> meetings() async {
    _maybeFail();
    return items;
  }

  @override
  Future<void> propose(String meetingId, TimeOffer offer) async {
    calls.add('propose:$meetingId');
    _maybeFail();
  }

  @override
  Future<void> accept(String offerId) async {
    calls.add('accept:$offerId');
    _maybeFail();
    items = [
      for (final m in items)
        m.offers.any((o) => o.id == offerId)
            ? m.copyWith(
                status: MeetingStatus.scheduled,
                scheduledAt: DateTime.now().add(const Duration(days: 2)),
              )
            : m,
    ];
  }

  @override
  Future<void> declineOffer(String offerId) async {
    calls.add('declineOffer:$offerId');
    _maybeFail();
  }

  @override
  Future<void> withdrawOffer(String offerId) async {
    calls.add('withdraw:$offerId');
    _maybeFail();
  }

  @override
  Future<void> declineMeeting(String meetingId) async {
    calls.add('decline:$meetingId');
    _maybeFail();
    items = [
      for (final m in items)
        m.id == meetingId ? m.copyWith(status: MeetingStatus.declined) : m,
    ];
  }

  @override
  Future<void> cancel(String meetingId) async {
    calls.add('cancel:$meetingId');
    _maybeFail();
    items = [
      for (final m in items)
        m.id == meetingId ? m.copyWith(status: MeetingStatus.cancelled) : m,
    ];
  }

  @override
  Future<void> complete(String meetingId) async {
    calls.add('complete:$meetingId');
    _maybeFail();
  }

  @override
  Future<bool> emailReminders() async => email;

  @override
  Future<void> setEmailReminders(bool enabled) async {
    calls.add('email:$enabled');
    _maybeFail();
    email = enabled;
  }
}
