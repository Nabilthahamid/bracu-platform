import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/files/file_picker_service.dart';
import '../../../core/supabase/supabase_provider.dart';
import '../models/business_error.dart';
import '../models/business_models.dart';

/// Turns a server error into a [BusinessError]. The server speaks in plain keys:
/// `not_allowed`, `not_found`, `limit_reached`, `invalid_<field>`.
BusinessError mapBusinessError(Object error) {
  if (error is BusinessError) return error;
  if (error is PostgrestException) {
    final m = error.message;
    if (m == 'limit_reached') return const BusinessLimitReached();
    if (m == 'not_allowed' || error.code == '42501') {
      return const BusinessNotAllowed();
    }
    if (m == 'not_found' || error.code == 'P0002' || error.code == 'PGRST116') {
      return const BusinessNotFound();
    }
    if (m.startsWith('invalid_')) return BusinessInvalid(m.substring(8));
    if (error.code == '22023' ||
        error.code == '23514' ||
        error.code == '23505') {
      return const BusinessInvalid();
    }
    return BusinessUnknown(m);
  }
  if (error is StorageException) {
    return error.statusCode == '413'
        ? const BusinessInvalid('logo')
        : BusinessUnknown(error.message);
  }
  if (error is AuthRetryableFetchException) return const BusinessNetwork();
  final text = error.toString();
  if (text.contains('SocketException') || text.contains('ClientException')) {
    return const BusinessNetwork();
  }
  return BusinessUnknown(text);
}

/// The only code that talks to Supabase for the business showcase. Reads use the public view
/// and functions; every write is a SQL function, so the server decides who may do what.
abstract class BusinessRepository {
  Future<List<BusinessCategory>> categories();
  Future<List<BusinessListing>> search({
    String? categoryId,
    String text = '',
    String city = '',
    int page = 0,
  });
  Future<BusinessListing> listing(String id);
  Future<List<BusinessListing>> myListings();

  Future<UploadedLogo> uploadLogo(PickedFile file);
  Future<String> logoUrl(String key);
  Future<String> create(BusinessDraft draft);
  Future<void> update(BusinessDraft draft);
  Future<void> setHidden(String id, bool hidden);
  Future<void> delete(String id);

  Future<void> report(BusinessReport report);
  Future<void> recordClick(String id);

  Future<List<BusinessQueueItem>> queue();
  Future<void> review(String id, String action, {String? reason});
  Future<void> manageCategory(
    String action, {
    String? id,
    String? name,
    int? sort,
  });
}

class SupabaseBusinessRepository implements BusinessRepository {
  SupabaseBusinessRepository(this._c);
  final SupabaseClient _c;

  static const _bucket = 'business-logos';

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } catch (e) {
      throw mapBusinessError(e);
    }
  }

  List<Map<String, dynamic>> _rows(Object? data) =>
      (data as List).cast<Map<String, dynamic>>();

  static String? _s(String v) => v.trim().isEmpty ? null : v.trim();

  Map<String, dynamic> _fields(BusinessDraft d) => {
    'p_category': d.categoryId,
    'p_name': d.name.trim(),
    'p_short': d.shortDescription.trim(),
    'p_details': _s(d.details),
    'p_link': d.linkUrl.trim(),
    'p_logo': d.logoFileId,
    'p_city': _s(d.city),
    'p_email': _s(d.contactEmail),
    'p_phone': _s(d.contactPhone),
    'p_show_contact': d.showContact,
  };

  @override
  Future<List<BusinessCategory>> categories() => _guard(() async {
    final data = await _c
        .from('business_categories')
        .select()
        .order('sort_order')
        .order('name');
    return _rows(data).map(BusinessCategory.fromRow).toList();
  });

  @override
  Future<List<BusinessListing>> search({
    String? categoryId,
    String text = '',
    String city = '',
    int page = 0,
  }) => _guard(() async {
    final data = await _c.rpc(
      'search_listings',
      params: {
        'p_category': categoryId,
        'p_text': _s(text),
        'p_city': _s(city),
        'p_page': page,
      },
    );
    return _rows(data).map(BusinessListing.fromPublicRow).toList();
  });

  @override
  Future<BusinessListing> listing(String id) => _guard(() async {
    final row = await _c
        .from('business_listings_public')
        .select()
        .eq('id', id)
        .maybeSingle();
    if (row == null) throw const BusinessNotFound();
    return BusinessListing.fromPublicRow(row);
  });

  @override
  Future<List<BusinessListing>> myListings() => _guard(() async {
    final data = await _c.rpc('my_listings');
    return _rows(data).map(BusinessListing.fromMyRow).toList();
  });

  static String _randomId() {
    final r = Random.secure();
    return List.generate(
      12,
      (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
  }

  @override
  Future<UploadedLogo> uploadLogo(PickedFile file) => _guard(() async {
    final uid = _c.auth.currentUser?.id;
    if (uid == null) throw const BusinessNotAllowed();
    final dot = file.name.lastIndexOf('.');
    final ext = dot < 0 ? 'png' : file.name.substring(dot + 1).toLowerCase();
    // The first folder must be the person's id: the storage rules check it.
    final key = '$uid/logo-${_randomId()}.$ext';
    await _c.storage
        .from(_bucket)
        .uploadBinary(
          key,
          file.bytes,
          fileOptions: FileOptions(contentType: file.mime),
        );
    final id = await _c.rpc('register_business_logo', params: {'p_key': key});
    return UploadedLogo(fileId: id as String, key: key);
  });

  @override
  Future<String> logoUrl(String key) =>
      _guard(() => _c.storage.from(_bucket).createSignedUrl(key, 120));

  @override
  Future<String> create(BusinessDraft d) => _guard(() async {
    final id = await _c.rpc('create_listing', params: _fields(d));
    return id as String;
  });

  @override
  Future<void> update(BusinessDraft d) => _guard(
    () =>
        _c.rpc('update_listing', params: {'p_id': d.editingId, ..._fields(d)}),
  );

  @override
  Future<void> setHidden(String id, bool hidden) => _guard(
    () =>
        _c.rpc('set_listing_hidden', params: {'p_id': id, 'p_hidden': hidden}),
  );

  @override
  Future<void> delete(String id) =>
      _guard(() => _c.rpc('delete_listing', params: {'p_id': id}));

  @override
  Future<void> report(BusinessReport r) => _guard(
    () => _c.rpc(
      'report_listing',
      params: {
        'p_id': r.listingId,
        'p_reason': r.reason.db,
        'p_detail': _s(r.detail),
      },
    ),
  );

  @override
  Future<void> recordClick(String id) =>
      _guard(() => _c.rpc('record_click', params: {'p_id': id}));

  @override
  Future<List<BusinessQueueItem>> queue() => _guard(() async {
    final data = await _c.rpc('staff_business_queue');
    return _rows(data).map(BusinessQueueItem.fromRow).toList();
  });

  @override
  Future<void> review(String id, String action, {String? reason}) => _guard(
    () => _c.rpc(
      'staff_review_listing',
      params: {'p_id': id, 'p_action': action, 'p_reason': reason},
    ),
  );

  @override
  Future<void> manageCategory(
    String action, {
    String? id,
    String? name,
    int? sort,
  }) => _guard(
    () => _c.rpc(
      'staff_manage_category',
      params: {'p_action': action, 'p_id': id, 'p_name': name, 'p_sort': sort},
    ),
  );
}

final businessRepositoryProvider = Provider<BusinessRepository>(
  (ref) => SupabaseBusinessRepository(ref.watch(supabaseClientProvider)),
);
