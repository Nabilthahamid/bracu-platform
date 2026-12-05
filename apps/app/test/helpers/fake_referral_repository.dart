import 'package:bracu_platform/features/opportunities/models/opportunity_error.dart';
import 'package:bracu_platform/features/referrals/models/candidate.dart';
import 'package:bracu_platform/features/referrals/models/placement.dart';
import 'package:bracu_platform/features/referrals/models/referral_request.dart';
import 'package:bracu_platform/features/referrals/models/referral_status.dart';
import 'package:bracu_platform/features/referrals/repositories/referral_repository.dart';

ReferralRequest fakeReferral(
  String id, {
  ReferralStatus status = ReferralStatus.requested,
  String? resume = 'f1',
}) => ReferralRequest(
  id: id,
  opportunityId: 'o1',
  opportunityTitle: 'Backend developer',
  alumniName: 'Fake Alumna',
  studentName: 'Fake Student',
  studentSummary: 'BSc, Python',
  status: status,
  resumeFileId: status.isOpen ? resume : null,
);

class FakeReferralRepository implements ReferralRepository {
  List<Candidate> candidateList = const [
    Candidate(userId: 'a1', fullName: 'Fake Alumna'),
  ];
  List<ResumeFile> files = const [ResumeFile(id: 'f1', name: 'cv.pdf')];
  List<ReferralRequest> mine = [];
  List<ReferralRequest> inboxList = [];
  List<Placement> placements = [];
  OpportunityError? failNextWith;
  final calls = <String>[];
  String? lastMessage;
  String? lastNote;

  void _maybeFail() {
    final f = failNextWith;
    if (f != null) {
      failNextWith = null;
      throw f;
    }
  }

  @override
  Future<List<Candidate>> candidates(String opportunityId) async {
    calls.add('candidates');
    return candidateList;
  }

  @override
  Future<List<ResumeFile>> resumeFiles() async => files;

  @override
  Future<String> request({
    required String opportunityId,
    required String alumniId,
    required String resumeFileId,
    String? message,
  }) async {
    calls.add('request:$alumniId:$resumeFileId');
    _maybeFail();
    lastMessage = message;
    return 'r-new';
  }

  @override
  Future<List<ReferralRequest>> myReferrals() async {
    _maybeFail();
    return mine;
  }

  @override
  Future<List<ReferralRequest>> inbox() async {
    _maybeFail();
    return inboxList;
  }

  @override
  Future<void> transition(String id, ReferralStatus to, {String? note}) async {
    calls.add('transition:$id:${to.db}');
    _maybeFail();
    lastNote = note;
    mine = [
      for (final r in mine) r.id == id ? r.copyWith(status: to) : r,
    ];
    inboxList = [
      for (final r in inboxList)
        r.id == id
            ? r.copyWith(
                status: to,
                resumeFileId: to.isOpen ? r.resumeFileId : null,
              )
            : r,
    ];
  }

  @override
  Future<String> resumeLink(String referralId) async {
    calls.add('resumeLink:$referralId');
    _maybeFail();
    return 'https://signed.example/$referralId?t=60';
  }

  @override
  Future<List<Placement>> placementQueue() async {
    _maybeFail();
    return placements;
  }

  @override
  Future<void> createPlacement(String referralId) async {
    calls.add('createPlacement:$referralId');
    _maybeFail();
    placements = [
      const Placement(placementId: 'p1', studentName: 'Fake Student'),
      ...placements.where((p) => p.referralId != referralId),
    ];
  }

  @override
  Future<void> verifyPlacement(String placementId) async {
    calls.add('verifyPlacement:$placementId');
    _maybeFail();
    placements = placements.where((p) => p.placementId != placementId).toList();
  }
}
