import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/files/file_picker_service.dart';
import '../../../core/links/link_opener.dart';
import '../models/business_error.dart';
import '../models/business_models.dart';
import '../repositories/business_repository.dart';

/// The category tiles on the Business home screen.
class CategoryListController extends Notifier<CategoryListState> {
  @override
  CategoryListState build() => const CategoryListState();

  BusinessRepository get _repo => ref.read(businessRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final c = await _repo.categories();
      if (!ref.mounted) return;
      state = state.copyWith(
        loading: false,
        categories: [
          for (final x in c)
            if (x.isActive) x,
        ],
      );
    } on BusinessError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }
}

final categoryListControllerProvider =
    NotifierProvider<CategoryListController, CategoryListState>(
      CategoryListController.new,
    );

/// A list of approved cards: the "New listings" row (scope `home`) or one category (scope is the
/// category id). Search text, city and paging live here. An answer that arrives after the
/// filters changed is dropped.
class BusinessListController extends Notifier<BusinessListState> {
  BusinessListController(this.scope);
  final String scope;
  int _token = 0;

  @override
  BusinessListState build() => BusinessListState(
    categoryId: (scope == 'home' || scope == 'all') ? null : scope,
  );

  BusinessRepository get _repo => ref.read(businessRepositoryProvider);

  Future<void> load() async {
    final token = ++_token;
    state = state.copyWith(loading: true, error: null, page: 0);
    try {
      final items = await _repo.search(
        categoryId: state.categoryId,
        text: state.query,
        city: state.city,
      );
      if (!ref.mounted || token != _token) return;
      state = state.copyWith(
        loading: false,
        items: items,
        hasMore: items.length >= 20,
      );
    } on BusinessError catch (e) {
      if (!ref.mounted || token != _token) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<void> loadMore() async {
    if (state.loading || state.loadingMore || !state.hasMore) return;
    final token = ++_token;
    final next = state.page + 1;
    state = state.copyWith(loadingMore: true, error: null);
    try {
      final items = await _repo.search(
        categoryId: state.categoryId,
        text: state.query,
        city: state.city,
        page: next,
      );
      if (!ref.mounted || token != _token) return;
      state = state.copyWith(
        loadingMore: false,
        page: next,
        items: [...state.items, ...items],
        hasMore: items.length >= 20,
      );
    } on BusinessError catch (e) {
      if (!ref.mounted || token != _token) return;
      state = state.copyWith(loadingMore: false, error: e);
    }
  }

  Future<void> setQuery(String q) {
    state = state.copyWith(query: q);
    return load();
  }

  Future<void> setCity(String c) {
    state = state.copyWith(city: c);
    return load();
  }
}

final businessListControllerProvider =
    NotifierProvider.family<BusinessListController, BusinessListState, String>(
      BusinessListController.new,
    );

/// One listing, for the detail sheet and the `/business/:id` link.
class BusinessDetailController extends Notifier<BusinessDetailState> {
  BusinessDetailController(this.listingId);
  final String listingId;

  @override
  BusinessDetailState build() => const BusinessDetailState();

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final l = await ref.read(businessRepositoryProvider).listing(listingId);
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, listing: l);
    } on BusinessError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }
}

final businessDetailControllerProvider =
    NotifierProvider.family<
      BusinessDetailController,
      BusinessDetailState,
      String
    >(BusinessDetailController.new);

/// The post / edit form: checks, a live preview, the logo upload, then the server call.
class PostBusinessController extends Notifier<PostBusinessState> {
  @override
  PostBusinessState build() => const PostBusinessState();

  BusinessRepository get _repo => ref.read(businessRepositoryProvider);

  Future<void> load({BusinessListing? editing}) async {
    state = PostBusinessState(
      draft: editing == null
          ? const BusinessDraft()
          : BusinessDraft.fromListing(editing),
    );
    try {
      final c = await _repo.categories();
      if (!ref.mounted) return;
      state = state.copyWith(
        loading: false,
        categories: [
          for (final x in c)
            if (x.isActive) x,
        ],
      );
    } on BusinessError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  void edit(BusinessDraft Function(BusinessDraft) change) =>
      state = state.copyWith(draft: change(state.draft), issues: const []);

  /// Choose a PNG or JPG, check its size, upload it. A refusal is shown, nothing else changes.
  Future<void> pickLogo() async {
    final PickedFile? file;
    try {
      file = await ref
          .read(filePickerServiceProvider)
          .pickDocument(extensions: const ['png', 'jpg', 'jpeg']);
    } catch (_) {
      state = state.copyWith(error: const BusinessUnknown());
      return;
    }
    if (file == null) return;
    if (file.mime != 'image/png' && file.mime != 'image/jpeg' ||
        file.bytes.length > maxLogoBytes) {
      state = state.copyWith(error: const BusinessInvalid('logo'));
      return;
    }
    state = state.copyWith(uploadingLogo: true, error: null);
    try {
      final up = await _repo.uploadLogo(file);
      if (!ref.mounted) return;
      state = state.copyWith(
        uploadingLogo: false,
        draft: state.draft.copyWith(
          logoFileId: up.fileId,
          logoKey: up.key,
          logoBytes: Uint8List.fromList(file.bytes),
        ),
      );
    } on BusinessError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(uploadingLogo: false, error: e);
    }
  }

  void removeLogo() =>
      edit((d) => d.copyWith(logoFileId: null, logoKey: null, logoBytes: null));

  /// The same rules as the server (which checks again). Pure, so it is easy to test.
  static List<BusinessIssue> check(BusinessDraft d) {
    final issues = <BusinessIssue>[];
    if (d.categoryId == null) issues.add(BusinessIssue.category);
    final name = d.name.trim().length;
    if (name < 2 || name > 120) issues.add(BusinessIssue.name);
    final sd = d.shortDescription.trim().length;
    if (sd < 10 || sd > 280) issues.add(BusinessIssue.shortDescription);
    if (d.details.length > 2000) issues.add(BusinessIssue.details);
    if (!businessLinkLooksValid(d.linkUrl)) issues.add(BusinessIssue.link);
    if (d.city.trim().length > 80) issues.add(BusinessIssue.city);
    final mail = d.contactEmail.trim();
    if (mail.isNotEmpty &&
        !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(mail)) {
      issues.add(BusinessIssue.email);
    }
    final phone = d.contactPhone.trim();
    if (phone.isNotEmpty && !RegExp(r'^[0-9+() -]{6,40}$').hasMatch(phone)) {
      issues.add(BusinessIssue.phone);
    }
    if (d.showContact && mail.isEmpty && phone.isEmpty) {
      issues.add(BusinessIssue.contact);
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
      if (state.draft.editingId == null) {
        await _repo.create(state.draft);
      } else {
        await _repo.update(state.draft);
      }
      if (!ref.mounted) return true;
      state = state.copyWith(submitting: false, submitted: true);
      return true;
    } on BusinessError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(submitting: false, error: e);
      return false;
    }
  }
}

const maxLogoBytes = 2 * 1024 * 1024;

const _shorteners = [
  'bit.ly',
  'tinyurl.com',
  't.co',
  'goo.gl',
  'cutt.ly',
  'is.gd',
];

/// The server's link rules, so the form can warn early (the server decides): https only, at most
/// 500 characters, a host with a dot, not an IP address, no user:pass@, no known shortener.
bool businessLinkLooksValid(String raw) {
  final u = raw.trim();
  if (u.isEmpty || u.length > 500 || RegExp(r'\s').hasMatch(u)) return false;
  if (!u.toLowerCase().startsWith('https://')) return false;
  final m = RegExp(r'^https://([^/?#]+)', caseSensitive: false).firstMatch(u);
  if (m == null) return false;
  var host = m.group(1)!.toLowerCase();
  if (host.contains('@') || host.startsWith('[')) return false;
  host = host.replaceFirst(RegExp(r':[0-9]*$'), '');
  if (!RegExp(
    r'^[a-z0-9]([a-z0-9-]*[a-z0-9])?(\.[a-z0-9]([a-z0-9-]*[a-z0-9])?)+$',
  ).hasMatch(host)) {
    return false;
  }
  if (RegExp(r'^[0-9.]+$').hasMatch(host)) return false;
  for (final s in _shorteners) {
    if (host == s || host.endsWith('.$s')) return false;
  }
  return true;
}

final postBusinessControllerProvider =
    NotifierProvider<PostBusinessController, PostBusinessState>(
      PostBusinessController.new,
    );

/// "My businesses": status, reject reason, hide, show, delete.
class MyBusinessesController extends Notifier<MyBusinessesState> {
  @override
  MyBusinessesState build() => const MyBusinessesState();

  BusinessRepository get _repo => ref.read(businessRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(error: null);
    try {
      final items = await _repo.myListings();
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, items: items);
    } on BusinessError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<bool> _act(String id, Future<void> Function() move) async {
    state = state.copyWith(busyId: id, error: null);
    try {
      await move();
      final items = await _repo.myListings();
      if (!ref.mounted) return true;
      state = state.copyWith(busyId: null, items: items);
      return true;
    } on BusinessError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busyId: null, error: e);
      return false;
    }
  }

  Future<bool> setHidden(String id, bool hidden) =>
      _act(id, () => _repo.setHidden(id, hidden));
  Future<bool> delete(String id) => _act(id, () => _repo.delete(id));
}

final myBusinessesControllerProvider =
    NotifierProvider<MyBusinessesController, MyBusinessesState>(
      MyBusinessesController.new,
    );

/// Report one listing. A second report from the same person is refused by the server.
class ReportBusinessController extends Notifier<ReportBusinessState> {
  @override
  ReportBusinessState build() => const ReportBusinessState();

  void reset() => state = const ReportBusinessState();

  Future<bool> send(BusinessReport r) async {
    state = const ReportBusinessState(sending: true);
    try {
      await ref.read(businessRepositoryProvider).report(r);
      if (!ref.mounted) return true;
      state = const ReportBusinessState(sent: true);
      return true;
    } on BusinessError catch (e) {
      if (!ref.mounted) return false;
      state = ReportBusinessState(error: e);
      return false;
    }
  }
}

final reportBusinessControllerProvider =
    NotifierProvider<ReportBusinessController, ReportBusinessState>(
      ReportBusinessController.new,
    );

/// Leaving the app. The first time in a session a person must confirm the notice; only then
/// does the click get counted and the link open (outside the app, through the shared
/// [LinkOpener]). A failed click count never stops the visitor from reaching the page.
class OpenBusinessController extends Notifier<bool> {
  /// The state is "the notice was confirmed in this session".
  @override
  bool build() => false;

  bool get needsNotice => !state;

  /// Returns true when the link was opened. [confirmed] is true only from the notice's Open.
  Future<bool> openBusiness(
    BusinessListing listing, {
    bool confirmed = false,
  }) async {
    if (!state && !confirmed) return false;
    state = true;
    try {
      await ref.read(businessRepositoryProvider).recordClick(listing.id);
    } on BusinessError {
      // The count is a nicety; the link still opens.
    }
    return ref.read(linkOpenerProvider).open(listing.linkUrl);
  }
}

final openBusinessControllerProvider =
    NotifierProvider<OpenBusinessController, bool>(OpenBusinessController.new);

/// The staff queue: flagged first. Approve, reject (reason needed) or hold; "check link" opens the
/// site outside the app so staff can look at it.
class BusinessModerationController extends Notifier<BusinessModerationState> {
  @override
  BusinessModerationState build() => const BusinessModerationState();

  BusinessRepository get _repo => ref.read(businessRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(error: null);
    try {
      final items = await _repo.queue();
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, items: items);
    } on BusinessError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<bool> review(String id, String action, {String? reason}) async {
    if (action == 'reject' && (reason ?? '').trim().length < 3) {
      state = state.copyWith(error: const BusinessInvalid('reason'));
      return false;
    }
    state = state.copyWith(busyId: id, error: null);
    try {
      await _repo.review(id, action, reason: reason?.trim());
      final items = await _repo.queue();
      if (!ref.mounted) return true;
      state = state.copyWith(busyId: null, items: items);
      return true;
    } on BusinessError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(busyId: null, error: e);
      return false;
    }
  }

  Future<bool> checkLink(BusinessQueueItem item) =>
      ref.read(linkOpenerProvider).open(item.linkUrl);
}

final businessModerationControllerProvider =
    NotifierProvider<BusinessModerationController, BusinessModerationState>(
      BusinessModerationController.new,
    );

/// Staff: add, rename, reorder, disable or enable a category.
class CategoryAdminController extends Notifier<CategoryAdminState> {
  @override
  CategoryAdminState build() => const CategoryAdminState();

  BusinessRepository get _repo => ref.read(businessRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(error: null);
    try {
      final c = await _repo.categories();
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, categories: c);
    } on BusinessError catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<bool> _act(Future<void> Function() move) async {
    state = state.copyWith(error: null);
    try {
      await move();
      final c = await _repo.categories();
      if (!ref.mounted) return true;
      state = state.copyWith(categories: c);
      return true;
    } on BusinessError catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(error: e);
      return false;
    }
  }

  Future<bool> create(String name) =>
      _act(() => _repo.manageCategory('create', name: name.trim()));
  Future<bool> rename(String id, String name) =>
      _act(() => _repo.manageCategory('rename', id: id, name: name.trim()));
  Future<bool> reorder(String id, int sort) =>
      _act(() => _repo.manageCategory('reorder', id: id, sort: sort));

  /// Swap places with the neighbour above (delta -1) or below (delta 1).
  Future<bool> move(String id, int delta) async {
    final list = [...state.categories]
      ..sort((a, b) {
        final c = a.sortOrder.compareTo(b.sortOrder);
        return c != 0 ? c : a.name.compareTo(b.name);
      });
    final i = list.indexWhere((c) => c.id == id);
    final j = i + delta;
    if (i < 0 || j < 0 || j >= list.length) return false;
    final mine = list[i];
    final other = list[j];
    final tie = mine.sortOrder == other.sortOrder;
    final mineSort = tie ? other.sortOrder + delta : other.sortOrder;
    final otherSort = mine.sortOrder;
    return _act(() async {
      await _repo.manageCategory(
        'reorder',
        id: mine.id,
        sort: mineSort.clamp(0, 1000),
      );
      await _repo.manageCategory(
        'reorder',
        id: other.id,
        sort: otherSort.clamp(0, 1000),
      );
    });
  }

  Future<bool> setActive(String id, bool active) =>
      _act(() => _repo.manageCategory(active ? 'enable' : 'disable', id: id));
  Future<bool> delete(String id) =>
      _act(() => _repo.manageCategory('delete', id: id));
}

final categoryAdminControllerProvider =
    NotifierProvider<CategoryAdminController, CategoryAdminState>(
      CategoryAdminController.new,
    );

/// A logo picture's short-lived signed link (two minutes). Asked for again each time a card
/// is built after the provider was dropped, so a link never lives long.
final businessLogoUrlProvider = FutureProvider.autoDispose
    .family<String?, String?>((ref, key) async {
      if (key == null || key.isEmpty) return null;
      try {
        return await ref.read(businessRepositoryProvider).logoUrl(key);
      } on BusinessError {
        return null;
      }
    });
