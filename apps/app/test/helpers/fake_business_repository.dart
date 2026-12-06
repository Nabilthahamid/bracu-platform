import 'package:bracu_platform/core/files/file_picker_service.dart';
import 'package:bracu_platform/core/links/link_opener.dart';
import 'package:bracu_platform/features/business/models/business_error.dart';
import 'package:bracu_platform/features/business/models/business_models.dart';
import 'package:bracu_platform/features/business/repositories/business_repository.dart';

BusinessListing fakeListing(
  String id, {
  String name = 'Fake Shop',
  String url = 'https://example.test/shop',
  String role = 'student',
  String? email,
  String? phone,
  bool mine = false,
  BusinessStatus status = BusinessStatus.approved,
  String? rejectReason,
  bool hidden = false,
}) => BusinessListing(
  id: id,
  categoryId: 'c1',
  categoryName: 'Food and Catering',
  name: name,
  shortDescription: 'Home-cooked lunch boxes near campus.',
  linkUrl: url,
  city: 'Dhaka',
  ownerRole: role,
  ownerName: 'Fake Owner',
  contactEmail: email,
  contactPhone: phone,
  isMine: mine,
  status: status,
  rejectReason: rejectReason,
  isHidden: hidden,
);

/// Opens nothing; writes to a log shared with [FakeBusinessRepository] so tests can check order.
class FakeLinkOpener implements LinkOpener {
  FakeLinkOpener(this.log);
  final List<String> log;
  @override
  Future<bool> open(String url) async {
    log.add('open:$url');
    return true;
  }
}

class FakeBusinessRepository implements BusinessRepository {
  FakeBusinessRepository({List<String>? log}) : log = log ?? [];

  final List<String> log;
  List<BusinessCategory> cats = const [
    BusinessCategory(
      id: 'c1',
      name: 'Food and Catering',
      slug: 'food',
      sortOrder: 1,
    ),
    BusinessCategory(
      id: 'c2',
      name: 'Art and Design',
      slug: 'art',
      sortOrder: 2,
    ),
    BusinessCategory(
      id: 'c3',
      name: 'Old Category',
      slug: 'old',
      sortOrder: 3,
      isActive: false,
    ),
  ];
  List<BusinessListing> items = [];
  List<BusinessListing> mine = [];
  List<BusinessQueueItem> queueItems = [];
  BusinessError? failNextWith;
  bool failClick = false;
  BusinessDraft? lastDraft;
  int searchPages = 0;
  List<String> searches = [];

  List<String> get calls => log;

  void _maybeFail() {
    final f = failNextWith;
    if (f != null) {
      failNextWith = null;
      throw f;
    }
  }

  @override
  Future<List<BusinessCategory>> categories() async {
    _maybeFail();
    return cats;
  }

  @override
  Future<List<BusinessListing>> search({
    String? categoryId,
    String text = '',
    String city = '',
    int page = 0,
  }) async {
    log.add('search:${categoryId ?? '-'}:$text:$city:$page');
    _maybeFail();
    searchPages = page;
    return [
      for (final b in items)
        if ((categoryId == null || b.categoryId == categoryId) &&
            (text.isEmpty || b.name.toLowerCase().contains(text.toLowerCase())))
          b,
    ];
  }

  @override
  Future<BusinessListing> listing(String id) async {
    _maybeFail();
    return items.firstWhere(
      (b) => b.id == id,
      orElse: () => throw const BusinessNotFound(),
    );
  }

  @override
  Future<List<BusinessListing>> myListings() async {
    _maybeFail();
    return mine;
  }

  @override
  Future<UploadedLogo> uploadLogo(PickedFile file) async {
    log.add('upload:${file.name}');
    _maybeFail();
    return const UploadedLogo(fileId: 'f1', key: 'u1/logo.png');
  }

  @override
  Future<String> logoUrl(String key) async => 'https://signed.example/$key';

  @override
  Future<String> create(BusinessDraft draft) async {
    log.add('create');
    _maybeFail();
    lastDraft = draft;
    return 'new';
  }

  @override
  Future<void> update(BusinessDraft draft) async {
    log.add('update:${draft.editingId}');
    _maybeFail();
    lastDraft = draft;
  }

  @override
  Future<void> setHidden(String id, bool hidden) async {
    log.add('hide:$id:$hidden');
    _maybeFail();
    mine = [
      for (final b in mine) b.id == id ? b.copyWith(isHidden: hidden) : b,
    ];
  }

  @override
  Future<void> delete(String id) async {
    log.add('delete:$id');
    _maybeFail();
    mine = [
      for (final b in mine)
        if (b.id != id) b,
    ];
  }

  @override
  Future<void> report(BusinessReport report) async {
    log.add('report:${report.listingId}:${report.reason.db}');
    _maybeFail();
  }

  @override
  Future<void> recordClick(String id) async {
    log.add('click:$id');
    if (failClick) throw const BusinessNetwork();
    _maybeFail();
  }

  @override
  Future<List<BusinessQueueItem>> queue() async {
    log.add('queue');
    _maybeFail();
    return queueItems;
  }

  @override
  Future<void> review(String id, String action, {String? reason}) async {
    log.add('review:$id:$action:${reason ?? ''}');
    _maybeFail();
    if (action != 'hold') {
      queueItems = [
        for (final q in queueItems)
          if (q.id != id) q,
      ];
    }
  }

  @override
  Future<void> manageCategory(
    String action, {
    String? id,
    String? name,
    int? sort,
  }) async {
    log.add('cat:$action:${id ?? ''}:${name ?? ''}:${sort ?? ''}');
    _maybeFail();
    if (action == 'create') {
      cats = [
        ...cats,
        BusinessCategory(id: 'new', name: name!, slug: 'new', sortOrder: 9),
      ];
    }
    if (action == 'disable' || action == 'enable') {
      cats = [
        for (final c in cats)
          c.id == id ? c.copyWith(isActive: action == 'enable') : c,
      ];
    }
  }
}
