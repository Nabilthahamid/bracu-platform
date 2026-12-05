import 'package:bracu_platform/features/opportunities/models/opportunity.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity_draft.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity_error.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity_fit.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity_states.dart';
import 'package:bracu_platform/features/opportunities/models/queue_item.dart';
import 'package:bracu_platform/features/opportunities/repositories/opportunity_repository.dart';

Opportunity fakeOpp(
  String id, {
  String title = 'Backend developer',
  OpportunityType type = OpportunityType.job,
  PostStatus status = PostStatus.approved,
  bool mine = false,
  String? email,
  String? url = 'https://example.test/apply',
}) => Opportunity(
  id: id,
  type: type,
  title: title,
  organization: 'Fake Tech Ltd',
  description: 'A fake description that is long enough.',
  skills: const ['Python'],
  applyUrl: url,
  applyEmail: email,
  status: status,
  isMine: mine,
);

/// In-memory stand-in. Every call is logged in [calls].
class FakeOpportunityRepository implements OpportunityRepository {
  FakeOpportunityRepository({List<Opportunity>? items}) : items = items ?? [];

  List<Opportunity> items;
  List<Opportunity> mine = [];
  List<QueueItem> queueItems = [];
  OpportunityFit? fitResult = const OpportunityFit(
    haveSkills: ['Python'],
    missingSkills: ['SQL'],
    eligibilityOk: true,
    score: 50,
    reason: 'x',
  );
  bool allowed = true;
  String posting = 'verified_users';
  OpportunityError? failNextWith;
  final calls = <String>[];
  OpportunityFilters? lastFilters;
  int? lastOffset;
  OpportunityDraft? lastDraft;
  String? lastReason;

  void _maybeFail() {
    final f = failNextWith;
    if (f != null) {
      failNextWith = null;
      throw f;
    }
  }

  @override
  Future<List<Opportunity>> search(
    OpportunityFilters filters, {
    int limit = 20,
    int offset = 0,
  }) async {
    calls.add('search');
    _maybeFail();
    lastFilters = filters;
    lastOffset = offset;
    return items
        .where((o) => filters.type == null || o.type == filters.type)
        .where(
          (o) =>
              filters.query.isEmpty ||
              o.title.toLowerCase().contains(filters.query.toLowerCase()),
        )
        .where((o) => !filters.hasReferral || o.hasReferral)
        .skip(offset)
        .take(limit)
        .toList();
  }

  @override
  Future<Opportunity> byId(String id) async {
    _maybeFail();
    final found = items.where((o) => o.id == id);
    if (found.isEmpty) throw const NotFound();
    return found.first;
  }

  @override
  Future<OpportunityFit> fit(String id) async {
    calls.add('fit');
    final f = fitResult;
    if (f == null) throw const NotFound();
    return f;
  }

  @override
  Future<List<Opportunity>> myPosts() async {
    calls.add('myPosts');
    _maybeFail();
    return mine;
  }

  @override
  Future<String> create(OpportunityDraft draft) async {
    calls.add('create');
    _maybeFail();
    lastDraft = draft;
    return 'new1';
  }

  @override
  Future<void> update(String id, OpportunityDraft draft) async {
    calls.add('update:$id');
    _maybeFail();
    lastDraft = draft;
  }

  @override
  Future<void> close(String id) async {
    calls.add('close:$id');
    _maybeFail();
    mine = [
      for (final o in mine)
        o.id == id ? o.copyWith(status: PostStatus.closed) : o,
    ];
  }

  @override
  Future<void> report(String id, String reason, {String? detail}) async {
    calls.add('report:$id:$reason');
    _maybeFail();
  }

  @override
  Future<bool> canPost() async => allowed;

  @override
  Future<List<QueueItem>> queue() async {
    calls.add('queue');
    _maybeFail();
    return queueItems;
  }

  @override
  Future<void> review(String id, String action, {String? reason}) async {
    calls.add('review:$id:$action');
    _maybeFail();
    lastReason = reason;
    queueItems = queueItems.where((q) => q.id != id).toList();
  }

  @override
  Future<String> postingSetting() async => posting;

  @override
  Future<void> setPostingSetting(String value) async {
    calls.add('setPosting:$value');
    _maybeFail();
    posting = value;
  }
}
