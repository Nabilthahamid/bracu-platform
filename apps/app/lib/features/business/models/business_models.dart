import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'business_error.dart';

part 'business_models.freezed.dart';

DateTime? _t(Object? v) => v == null ? null : DateTime.parse(v as String);

enum BusinessStatus {
  pending,
  approved,
  rejected,
  flagged;

  static BusinessStatus fromDb(String? v) => BusinessStatus.values.firstWhere(
    (s) => s.name == v,
    orElse: () => BusinessStatus.pending,
  );
}

/// Why a member reports a listing. [db] is the server's word.
enum BusinessReportReason {
  scam('scam'),
  offensive('offensive'),
  wrongLink('wrong_link'),
  notABusiness('not_a_business'),
  other('other');

  const BusinessReportReason(this.db);
  final String db;
}

/// The host of a link, as shown in plain text in the "leaving the app" notice.
String linkHost(String url) {
  final uri = Uri.tryParse(url);
  return (uri != null && uri.host.isNotEmpty) ? uri.host : url;
}

@freezed
abstract class BusinessCategory with _$BusinessCategory {
  const factory BusinessCategory({
    required String id,
    required String name,
    required String slug,
    @Default(0) int sortOrder,
    @Default(true) bool isActive,
  }) = _BusinessCategory;

  static BusinessCategory fromRow(Map<String, dynamic> r) => BusinessCategory(
    id: r['id'] as String,
    name: r['name'] as String,
    slug: r['slug'] as String,
    sortOrder: (r['sort_order'] as num?)?.toInt() ?? 0,
    isActive: r['is_active'] as bool? ?? true,
  );
}

/// One card. Rows from the public view fill the first group; `my_listings()` rows also fill
/// the owner group (status, reject reason, hidden, clicks).
@freezed
abstract class BusinessListing with _$BusinessListing {
  const BusinessListing._();
  const factory BusinessListing({
    required String id,
    required String categoryId,
    @Default('') String categoryName,
    required String name,
    required String shortDescription,
    String? details,
    required String linkUrl,

    /// A storage path only; the picture needs a short-lived signed link.
    String? logoKey,
    String? city,
    String? contactEmail,
    String? contactPhone,

    /// 'student' or 'alumnus'. Empty for the owner's own rows.
    @Default('') String ownerRole,
    @Default('') String ownerName,
    DateTime? createdAt,
    @Default(false) bool isMine,
    @Default(false) bool showContact,
    @Default(BusinessStatus.approved) BusinessStatus status,
    String? rejectReason,
    @Default(false) bool isHidden,
    @Default(0) int clickCount,
  }) = _BusinessListing;

  static BusinessListing fromPublicRow(Map<String, dynamic> r) =>
      BusinessListing(
        id: r['id'] as String,
        categoryId: r['category_id'] as String,
        categoryName: r['category_name'] as String? ?? '',
        name: r['name'] as String,
        shortDescription: r['short_description'] as String,
        details: r['details'] as String?,
        linkUrl: r['link_url'] as String,
        logoKey: r['logo_key'] as String?,
        city: r['city'] as String?,
        contactEmail: r['contact_email'] as String?,
        contactPhone: r['contact_phone'] as String?,
        ownerRole: r['owner_role'] as String? ?? '',
        ownerName: r['owner_name'] as String? ?? '',
        createdAt: _t(r['created_at']),
        isMine: r['is_mine'] as bool? ?? false,
      );

  static BusinessListing fromMyRow(Map<String, dynamic> r) => BusinessListing(
    id: r['id'] as String,
    categoryId: r['category_id'] as String,
    categoryName: r['category_name'] as String? ?? '',
    name: r['name'] as String,
    shortDescription: r['short_description'] as String,
    details: r['details'] as String?,
    linkUrl: r['link_url'] as String,
    logoKey: r['logo_key'] as String?,
    city: r['city'] as String?,
    contactEmail: r['contact_email'] as String?,
    contactPhone: r['contact_phone'] as String?,
    createdAt: _t(r['created_at']),
    isMine: true,
    showContact: r['show_contact'] as bool? ?? false,
    status: BusinessStatus.fromDb(r['moderation'] as String?),
    rejectReason: r['reject_reason'] as String?,
    isHidden: r['is_hidden'] as bool? ?? false,
    clickCount: (r['click_count'] as num?)?.toInt() ?? 0,
  );

  bool get ownerIsAlumnus => ownerRole == 'alumnus';
  String get host => linkHost(linkUrl);
  bool get hasContact =>
      (contactEmail ?? '').isNotEmpty || (contactPhone ?? '').isNotEmpty;
}

/// A row of the staff queue: pending first-time listings and flagged ones.
@freezed
abstract class BusinessQueueItem with _$BusinessQueueItem {
  const factory BusinessQueueItem({
    required String id,
    required String name,
    required String shortDescription,
    required String linkUrl,
    @Default('') String linkHost,
    @Default('') String categoryName,
    @Default('') String ownerName,
    @Default(BusinessStatus.pending) BusinessStatus status,
    @Default(0) int reportCount,
    @Default([]) List<String> reasons,
  }) = _BusinessQueueItem;

  static BusinessQueueItem fromRow(Map<String, dynamic> r) => BusinessQueueItem(
    id: r['id'] as String,
    name: r['name'] as String,
    shortDescription: r['short_description'] as String,
    linkUrl: r['link_url'] as String,
    linkHost: r['link_host'] as String? ?? '',
    categoryName: r['category_name'] as String? ?? '',
    ownerName: r['owner_name'] as String? ?? '',
    status: BusinessStatus.fromDb(r['moderation'] as String?),
    reportCount: (r['report_count'] as num?)?.toInt() ?? 0,
    reasons: ((r['reasons'] as List?) ?? const []).whereType<String>().toList(),
  );
}

/// A report a member sends about a listing.
@freezed
abstract class BusinessReport with _$BusinessReport {
  const factory BusinessReport({
    required String listingId,
    required BusinessReportReason reason,
    @Default('') String detail,
  }) = _BusinessReport;
}

/// The form. [logoBytes] is only for the live preview; it is never sent with the form.
@freezed
abstract class BusinessDraft with _$BusinessDraft {
  const factory BusinessDraft({
    String? editingId,
    String? categoryId,
    @Default('') String name,
    @Default('') String shortDescription,
    @Default('') String details,
    @Default('') String linkUrl,
    String? logoFileId,
    String? logoKey,
    Uint8List? logoBytes,
    @Default('') String city,
    @Default('') String contactEmail,
    @Default('') String contactPhone,
    @Default(false) bool showContact,
  }) = _BusinessDraft;

  static BusinessDraft fromListing(BusinessListing l) => BusinessDraft(
    editingId: l.id,
    categoryId: l.categoryId,
    name: l.name,
    shortDescription: l.shortDescription,
    details: l.details ?? '',
    linkUrl: l.linkUrl,
    logoKey: l.logoKey,
    city: l.city ?? '',
    contactEmail: l.contactEmail ?? '',
    contactPhone: l.contactPhone ?? '',
    showContact: l.showContact,
  );
}

/// What the form checks before it calls the server. The server checks again.
enum BusinessIssue {
  category,
  name,
  shortDescription,
  details,
  link,
  city,
  email,
  phone,
  contact,
}

@freezed
abstract class CategoryListState with _$CategoryListState {
  const factory CategoryListState({
    @Default(true) bool loading,
    @Default([]) List<BusinessCategory> categories,
    BusinessError? error,
  }) = _CategoryListState;
}

@freezed
abstract class BusinessListState with _$BusinessListState {
  const factory BusinessListState({
    @Default(true) bool loading,
    @Default(false) bool loadingMore,
    @Default([]) List<BusinessListing> items,
    String? categoryId,
    @Default('') String query,
    @Default('') String city,
    @Default(0) int page,
    @Default(false) bool hasMore,
    BusinessError? error,
  }) = _BusinessListState;
}

@freezed
abstract class BusinessDetailState with _$BusinessDetailState {
  const factory BusinessDetailState({
    @Default(true) bool loading,
    BusinessListing? listing,
    BusinessError? error,
  }) = _BusinessDetailState;
}

@freezed
abstract class PostBusinessState with _$PostBusinessState {
  const factory PostBusinessState({
    @Default(true) bool loading,
    @Default(false) bool submitting,
    @Default(false) bool uploadingLogo,
    @Default(false) bool submitted,
    @Default([]) List<BusinessCategory> categories,
    @Default(BusinessDraft()) BusinessDraft draft,
    @Default([]) List<BusinessIssue> issues,
    BusinessError? error,
  }) = _PostBusinessState;
}

@freezed
abstract class MyBusinessesState with _$MyBusinessesState {
  const factory MyBusinessesState({
    @Default(true) bool loading,
    @Default([]) List<BusinessListing> items,
    String? busyId,
    BusinessError? error,
  }) = _MyBusinessesState;
}

@freezed
abstract class ReportBusinessState with _$ReportBusinessState {
  const factory ReportBusinessState({
    @Default(false) bool sending,
    @Default(false) bool sent,
    BusinessError? error,
  }) = _ReportBusinessState;
}

@freezed
abstract class BusinessModerationState with _$BusinessModerationState {
  const factory BusinessModerationState({
    @Default(true) bool loading,
    @Default([]) List<BusinessQueueItem> items,
    String? busyId,
    BusinessError? error,
  }) = _BusinessModerationState;
}

@freezed
abstract class CategoryAdminState with _$CategoryAdminState {
  const factory CategoryAdminState({
    @Default(true) bool loading,
    @Default([]) List<BusinessCategory> categories,
    BusinessError? error,
  }) = _CategoryAdminState;
}

/// A logo after it was uploaded and registered: the file row and its storage path.
class UploadedLogo {
  const UploadedLogo({required this.fileId, required this.key});
  final String fileId;
  final String key;
}
