// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'business_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BusinessCategory {

 String get id; String get name; String get slug; int get sortOrder; bool get isActive;
/// Create a copy of BusinessCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessCategoryCopyWith<BusinessCategory> get copyWith => _$BusinessCategoryCopyWithImpl<BusinessCategory>(this as BusinessCategory, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BusinessCategory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessCategory&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive));
}


@override
int get hashCode {
  final _this = this as BusinessCategory;
  return Object.hash(runtimeType,_this.id,_this.name,_this.slug,_this.sortOrder,_this.isActive);
}

@override
String toString() {
  final _this = this as BusinessCategory;
  return 'BusinessCategory(id: ${_this.id}, name: ${_this.name}, slug: ${_this.slug}, sortOrder: ${_this.sortOrder}, isActive: ${_this.isActive})';
}


}

/// @nodoc
abstract mixin class $BusinessCategoryCopyWith<$Res>  {
  factory $BusinessCategoryCopyWith(BusinessCategory value, $Res Function(BusinessCategory) _then) = _$BusinessCategoryCopyWithImpl;
@useResult
$Res call({
 String id, String name, String slug, int sortOrder, bool isActive
});




}
/// @nodoc
class _$BusinessCategoryCopyWithImpl<$Res>
    implements $BusinessCategoryCopyWith<$Res> {
  _$BusinessCategoryCopyWithImpl(this._self, this._then);

  final BusinessCategory _self;
  final $Res Function(BusinessCategory) _then;

/// Create a copy of BusinessCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? sortOrder = null,Object? isActive = null,}) {
  return _then(BusinessCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessCategory].
extension BusinessCategoryPatterns on BusinessCategory {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessCategory() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessCategory value)  $default,){
final _that = this;
switch (_that) {
case _BusinessCategory():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessCategory value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessCategory() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String slug,  int sortOrder,  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessCategory() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.sortOrder,_that.isActive);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String slug,  int sortOrder,  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _BusinessCategory():
return $default(_that.id,_that.name,_that.slug,_that.sortOrder,_that.isActive);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String slug,  int sortOrder,  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _BusinessCategory() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.sortOrder,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc


class _BusinessCategory implements BusinessCategory {
  const _BusinessCategory({required this.id, required this.name, required this.slug, this.sortOrder = 0, this.isActive = true});
  

@override final  String id;
@override final  String name;
@override final  String slug;
@override@JsonKey() final  int sortOrder;
@override@JsonKey() final  bool isActive;

/// Create a copy of BusinessCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessCategoryCopyWith<_BusinessCategory> get copyWith => __$BusinessCategoryCopyWithImpl<_BusinessCategory>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessCategory&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,slug,sortOrder,isActive);
}

@override
String toString() {
    return 'BusinessCategory(id: $id, name: $name, slug: $slug, sortOrder: $sortOrder, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$BusinessCategoryCopyWith<$Res> implements $BusinessCategoryCopyWith<$Res> {
  factory _$BusinessCategoryCopyWith(_BusinessCategory value, $Res Function(_BusinessCategory) _then) = __$BusinessCategoryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String slug, int sortOrder, bool isActive
});




}
/// @nodoc
class __$BusinessCategoryCopyWithImpl<$Res>
    implements _$BusinessCategoryCopyWith<$Res> {
  __$BusinessCategoryCopyWithImpl(this._self, this._then);

  final _BusinessCategory _self;
  final $Res Function(_BusinessCategory) _then;

/// Create a copy of BusinessCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? sortOrder = null,Object? isActive = null,}) {
  return _then(_BusinessCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$BusinessListing {

 String get id; String get categoryId; String get categoryName; String get name; String get shortDescription; String? get details; String get linkUrl;/// A storage path only; the picture needs a short-lived signed link.
 String? get logoKey; String? get city; String? get contactEmail; String? get contactPhone;/// 'student' or 'alumnus'. Empty for the owner's own rows.
 String get ownerRole; String get ownerName; DateTime? get createdAt; bool get isMine; bool get showContact; BusinessStatus get status; String? get rejectReason; bool get isHidden; int get clickCount;
/// Create a copy of BusinessListing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessListingCopyWith<BusinessListing> get copyWith => _$BusinessListingCopyWithImpl<BusinessListing>(this as BusinessListing, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BusinessListing;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessListing&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.shortDescription, _this.shortDescription) || other.shortDescription == _this.shortDescription)&&(identical(other.details, _this.details) || other.details == _this.details)&&(identical(other.linkUrl, _this.linkUrl) || other.linkUrl == _this.linkUrl)&&(identical(other.logoKey, _this.logoKey) || other.logoKey == _this.logoKey)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.contactEmail, _this.contactEmail) || other.contactEmail == _this.contactEmail)&&(identical(other.contactPhone, _this.contactPhone) || other.contactPhone == _this.contactPhone)&&(identical(other.ownerRole, _this.ownerRole) || other.ownerRole == _this.ownerRole)&&(identical(other.ownerName, _this.ownerName) || other.ownerName == _this.ownerName)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.isMine, _this.isMine) || other.isMine == _this.isMine)&&(identical(other.showContact, _this.showContact) || other.showContact == _this.showContact)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.rejectReason, _this.rejectReason) || other.rejectReason == _this.rejectReason)&&(identical(other.isHidden, _this.isHidden) || other.isHidden == _this.isHidden)&&(identical(other.clickCount, _this.clickCount) || other.clickCount == _this.clickCount));
}


@override
int get hashCode {
  final _this = this as BusinessListing;
  return Object.hashAll([runtimeType,_this.id,_this.categoryId,_this.categoryName,_this.name,_this.shortDescription,_this.details,_this.linkUrl,_this.logoKey,_this.city,_this.contactEmail,_this.contactPhone,_this.ownerRole,_this.ownerName,_this.createdAt,_this.isMine,_this.showContact,_this.status,_this.rejectReason,_this.isHidden,_this.clickCount]);
}

@override
String toString() {
  final _this = this as BusinessListing;
  return 'BusinessListing(id: ${_this.id}, categoryId: ${_this.categoryId}, categoryName: ${_this.categoryName}, name: ${_this.name}, shortDescription: ${_this.shortDescription}, details: ${_this.details}, linkUrl: ${_this.linkUrl}, logoKey: ${_this.logoKey}, city: ${_this.city}, contactEmail: ${_this.contactEmail}, contactPhone: ${_this.contactPhone}, ownerRole: ${_this.ownerRole}, ownerName: ${_this.ownerName}, createdAt: ${_this.createdAt}, isMine: ${_this.isMine}, showContact: ${_this.showContact}, status: ${_this.status}, rejectReason: ${_this.rejectReason}, isHidden: ${_this.isHidden}, clickCount: ${_this.clickCount})';
}


}

/// @nodoc
abstract mixin class $BusinessListingCopyWith<$Res>  {
  factory $BusinessListingCopyWith(BusinessListing value, $Res Function(BusinessListing) _then) = _$BusinessListingCopyWithImpl;
@useResult
$Res call({
 String id, String categoryId, String categoryName, String name, String shortDescription, String? details, String linkUrl, String? logoKey, String? city, String? contactEmail, String? contactPhone, String ownerRole, String ownerName, DateTime? createdAt, bool isMine, bool showContact, BusinessStatus status, String? rejectReason, bool isHidden, int clickCount
});




}
/// @nodoc
class _$BusinessListingCopyWithImpl<$Res>
    implements $BusinessListingCopyWith<$Res> {
  _$BusinessListingCopyWithImpl(this._self, this._then);

  final BusinessListing _self;
  final $Res Function(BusinessListing) _then;

/// Create a copy of BusinessListing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? categoryId = null,Object? categoryName = null,Object? name = null,Object? shortDescription = null,Object? details = freezed,Object? linkUrl = null,Object? logoKey = freezed,Object? city = freezed,Object? contactEmail = freezed,Object? contactPhone = freezed,Object? ownerRole = null,Object? ownerName = null,Object? createdAt = freezed,Object? isMine = null,Object? showContact = null,Object? status = null,Object? rejectReason = freezed,Object? isHidden = null,Object? clickCount = null,}) {
  return _then(BusinessListing(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortDescription: null == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,linkUrl: null == linkUrl ? _self.linkUrl : linkUrl // ignore: cast_nullable_to_non_nullable
as String,logoKey: freezed == logoKey ? _self.logoKey : logoKey // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,contactEmail: freezed == contactEmail ? _self.contactEmail : contactEmail // ignore: cast_nullable_to_non_nullable
as String?,contactPhone: freezed == contactPhone ? _self.contactPhone : contactPhone // ignore: cast_nullable_to_non_nullable
as String?,ownerRole: null == ownerRole ? _self.ownerRole : ownerRole // ignore: cast_nullable_to_non_nullable
as String,ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,showContact: null == showContact ? _self.showContact : showContact // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BusinessStatus,rejectReason: freezed == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as String?,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,clickCount: null == clickCount ? _self.clickCount : clickCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessListing].
extension BusinessListingPatterns on BusinessListing {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessListing value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessListing() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessListing value)  $default,){
final _that = this;
switch (_that) {
case _BusinessListing():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessListing value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessListing() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String categoryId,  String categoryName,  String name,  String shortDescription,  String? details,  String linkUrl,  String? logoKey,  String? city,  String? contactEmail,  String? contactPhone,  String ownerRole,  String ownerName,  DateTime? createdAt,  bool isMine,  bool showContact,  BusinessStatus status,  String? rejectReason,  bool isHidden,  int clickCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessListing() when $default != null:
return $default(_that.id,_that.categoryId,_that.categoryName,_that.name,_that.shortDescription,_that.details,_that.linkUrl,_that.logoKey,_that.city,_that.contactEmail,_that.contactPhone,_that.ownerRole,_that.ownerName,_that.createdAt,_that.isMine,_that.showContact,_that.status,_that.rejectReason,_that.isHidden,_that.clickCount);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String categoryId,  String categoryName,  String name,  String shortDescription,  String? details,  String linkUrl,  String? logoKey,  String? city,  String? contactEmail,  String? contactPhone,  String ownerRole,  String ownerName,  DateTime? createdAt,  bool isMine,  bool showContact,  BusinessStatus status,  String? rejectReason,  bool isHidden,  int clickCount)  $default,) {final _that = this;
switch (_that) {
case _BusinessListing():
return $default(_that.id,_that.categoryId,_that.categoryName,_that.name,_that.shortDescription,_that.details,_that.linkUrl,_that.logoKey,_that.city,_that.contactEmail,_that.contactPhone,_that.ownerRole,_that.ownerName,_that.createdAt,_that.isMine,_that.showContact,_that.status,_that.rejectReason,_that.isHidden,_that.clickCount);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String categoryId,  String categoryName,  String name,  String shortDescription,  String? details,  String linkUrl,  String? logoKey,  String? city,  String? contactEmail,  String? contactPhone,  String ownerRole,  String ownerName,  DateTime? createdAt,  bool isMine,  bool showContact,  BusinessStatus status,  String? rejectReason,  bool isHidden,  int clickCount)?  $default,) {final _that = this;
switch (_that) {
case _BusinessListing() when $default != null:
return $default(_that.id,_that.categoryId,_that.categoryName,_that.name,_that.shortDescription,_that.details,_that.linkUrl,_that.logoKey,_that.city,_that.contactEmail,_that.contactPhone,_that.ownerRole,_that.ownerName,_that.createdAt,_that.isMine,_that.showContact,_that.status,_that.rejectReason,_that.isHidden,_that.clickCount);case _:
  return null;

}
}

}

/// @nodoc


class _BusinessListing extends BusinessListing {
  const _BusinessListing({required this.id, required this.categoryId, this.categoryName = '', required this.name, required this.shortDescription, this.details, required this.linkUrl, this.logoKey, this.city, this.contactEmail, this.contactPhone, this.ownerRole = '', this.ownerName = '', this.createdAt, this.isMine = false, this.showContact = false, this.status = BusinessStatus.approved, this.rejectReason, this.isHidden = false, this.clickCount = 0}): super._();
  

@override final  String id;
@override final  String categoryId;
@override@JsonKey() final  String categoryName;
@override final  String name;
@override final  String shortDescription;
@override final  String? details;
@override final  String linkUrl;
/// A storage path only; the picture needs a short-lived signed link.
@override final  String? logoKey;
@override final  String? city;
@override final  String? contactEmail;
@override final  String? contactPhone;
/// 'student' or 'alumnus'. Empty for the owner's own rows.
@override@JsonKey() final  String ownerRole;
@override@JsonKey() final  String ownerName;
@override final  DateTime? createdAt;
@override@JsonKey() final  bool isMine;
@override@JsonKey() final  bool showContact;
@override@JsonKey() final  BusinessStatus status;
@override final  String? rejectReason;
@override@JsonKey() final  bool isHidden;
@override@JsonKey() final  int clickCount;

/// Create a copy of BusinessListing
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessListingCopyWith<_BusinessListing> get copyWith => __$BusinessListingCopyWithImpl<_BusinessListing>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessListing&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.name, name) || other.name == name)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.details, details) || other.details == details)&&(identical(other.linkUrl, linkUrl) || other.linkUrl == linkUrl)&&(identical(other.logoKey, logoKey) || other.logoKey == logoKey)&&(identical(other.city, city) || other.city == city)&&(identical(other.contactEmail, contactEmail) || other.contactEmail == contactEmail)&&(identical(other.contactPhone, contactPhone) || other.contactPhone == contactPhone)&&(identical(other.ownerRole, ownerRole) || other.ownerRole == ownerRole)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isMine, isMine) || other.isMine == isMine)&&(identical(other.showContact, showContact) || other.showContact == showContact)&&(identical(other.status, status) || other.status == status)&&(identical(other.rejectReason, rejectReason) || other.rejectReason == rejectReason)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden)&&(identical(other.clickCount, clickCount) || other.clickCount == clickCount));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,id,categoryId,categoryName,name,shortDescription,details,linkUrl,logoKey,city,contactEmail,contactPhone,ownerRole,ownerName,createdAt,isMine,showContact,status,rejectReason,isHidden,clickCount]);
}

@override
String toString() {
    return 'BusinessListing(id: $id, categoryId: $categoryId, categoryName: $categoryName, name: $name, shortDescription: $shortDescription, details: $details, linkUrl: $linkUrl, logoKey: $logoKey, city: $city, contactEmail: $contactEmail, contactPhone: $contactPhone, ownerRole: $ownerRole, ownerName: $ownerName, createdAt: $createdAt, isMine: $isMine, showContact: $showContact, status: $status, rejectReason: $rejectReason, isHidden: $isHidden, clickCount: $clickCount)';
}


}

/// @nodoc
abstract mixin class _$BusinessListingCopyWith<$Res> implements $BusinessListingCopyWith<$Res> {
  factory _$BusinessListingCopyWith(_BusinessListing value, $Res Function(_BusinessListing) _then) = __$BusinessListingCopyWithImpl;
@override @useResult
$Res call({
 String id, String categoryId, String categoryName, String name, String shortDescription, String? details, String linkUrl, String? logoKey, String? city, String? contactEmail, String? contactPhone, String ownerRole, String ownerName, DateTime? createdAt, bool isMine, bool showContact, BusinessStatus status, String? rejectReason, bool isHidden, int clickCount
});




}
/// @nodoc
class __$BusinessListingCopyWithImpl<$Res>
    implements _$BusinessListingCopyWith<$Res> {
  __$BusinessListingCopyWithImpl(this._self, this._then);

  final _BusinessListing _self;
  final $Res Function(_BusinessListing) _then;

/// Create a copy of BusinessListing
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? categoryId = null,Object? categoryName = null,Object? name = null,Object? shortDescription = null,Object? details = freezed,Object? linkUrl = null,Object? logoKey = freezed,Object? city = freezed,Object? contactEmail = freezed,Object? contactPhone = freezed,Object? ownerRole = null,Object? ownerName = null,Object? createdAt = freezed,Object? isMine = null,Object? showContact = null,Object? status = null,Object? rejectReason = freezed,Object? isHidden = null,Object? clickCount = null,}) {
  return _then(_BusinessListing(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortDescription: null == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,linkUrl: null == linkUrl ? _self.linkUrl : linkUrl // ignore: cast_nullable_to_non_nullable
as String,logoKey: freezed == logoKey ? _self.logoKey : logoKey // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,contactEmail: freezed == contactEmail ? _self.contactEmail : contactEmail // ignore: cast_nullable_to_non_nullable
as String?,contactPhone: freezed == contactPhone ? _self.contactPhone : contactPhone // ignore: cast_nullable_to_non_nullable
as String?,ownerRole: null == ownerRole ? _self.ownerRole : ownerRole // ignore: cast_nullable_to_non_nullable
as String,ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,showContact: null == showContact ? _self.showContact : showContact // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BusinessStatus,rejectReason: freezed == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as String?,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,clickCount: null == clickCount ? _self.clickCount : clickCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$BusinessQueueItem {

 String get id; String get name; String get shortDescription; String get linkUrl; String get linkHost; String get categoryName; String get ownerName; BusinessStatus get status; int get reportCount; List<String> get reasons;
/// Create a copy of BusinessQueueItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessQueueItemCopyWith<BusinessQueueItem> get copyWith => _$BusinessQueueItemCopyWithImpl<BusinessQueueItem>(this as BusinessQueueItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BusinessQueueItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessQueueItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.shortDescription, _this.shortDescription) || other.shortDescription == _this.shortDescription)&&(identical(other.linkUrl, _this.linkUrl) || other.linkUrl == _this.linkUrl)&&(identical(other.linkHost, _this.linkHost) || other.linkHost == _this.linkHost)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName)&&(identical(other.ownerName, _this.ownerName) || other.ownerName == _this.ownerName)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.reportCount, _this.reportCount) || other.reportCount == _this.reportCount)&&const DeepCollectionEquality().equals(other.reasons, _this.reasons));
}


@override
int get hashCode {
  final _this = this as BusinessQueueItem;
  return Object.hash(runtimeType,_this.id,_this.name,_this.shortDescription,_this.linkUrl,_this.linkHost,_this.categoryName,_this.ownerName,_this.status,_this.reportCount,const DeepCollectionEquality().hash(_this.reasons));
}

@override
String toString() {
  final _this = this as BusinessQueueItem;
  return 'BusinessQueueItem(id: ${_this.id}, name: ${_this.name}, shortDescription: ${_this.shortDescription}, linkUrl: ${_this.linkUrl}, linkHost: ${_this.linkHost}, categoryName: ${_this.categoryName}, ownerName: ${_this.ownerName}, status: ${_this.status}, reportCount: ${_this.reportCount}, reasons: ${_this.reasons})';
}


}

/// @nodoc
abstract mixin class $BusinessQueueItemCopyWith<$Res>  {
  factory $BusinessQueueItemCopyWith(BusinessQueueItem value, $Res Function(BusinessQueueItem) _then) = _$BusinessQueueItemCopyWithImpl;
@useResult
$Res call({
 String id, String name, String shortDescription, String linkUrl, String linkHost, String categoryName, String ownerName, BusinessStatus status, int reportCount, List<String> reasons
});




}
/// @nodoc
class _$BusinessQueueItemCopyWithImpl<$Res>
    implements $BusinessQueueItemCopyWith<$Res> {
  _$BusinessQueueItemCopyWithImpl(this._self, this._then);

  final BusinessQueueItem _self;
  final $Res Function(BusinessQueueItem) _then;

/// Create a copy of BusinessQueueItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? shortDescription = null,Object? linkUrl = null,Object? linkHost = null,Object? categoryName = null,Object? ownerName = null,Object? status = null,Object? reportCount = null,Object? reasons = null,}) {
  return _then(BusinessQueueItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortDescription: null == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String,linkUrl: null == linkUrl ? _self.linkUrl : linkUrl // ignore: cast_nullable_to_non_nullable
as String,linkHost: null == linkHost ? _self.linkHost : linkHost // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BusinessStatus,reportCount: null == reportCount ? _self.reportCount : reportCount // ignore: cast_nullable_to_non_nullable
as int,reasons: null == reasons ? _self.reasons : reasons // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessQueueItem].
extension BusinessQueueItemPatterns on BusinessQueueItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessQueueItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessQueueItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessQueueItem value)  $default,){
final _that = this;
switch (_that) {
case _BusinessQueueItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessQueueItem value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessQueueItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String shortDescription,  String linkUrl,  String linkHost,  String categoryName,  String ownerName,  BusinessStatus status,  int reportCount,  List<String> reasons)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessQueueItem() when $default != null:
return $default(_that.id,_that.name,_that.shortDescription,_that.linkUrl,_that.linkHost,_that.categoryName,_that.ownerName,_that.status,_that.reportCount,_that.reasons);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String shortDescription,  String linkUrl,  String linkHost,  String categoryName,  String ownerName,  BusinessStatus status,  int reportCount,  List<String> reasons)  $default,) {final _that = this;
switch (_that) {
case _BusinessQueueItem():
return $default(_that.id,_that.name,_that.shortDescription,_that.linkUrl,_that.linkHost,_that.categoryName,_that.ownerName,_that.status,_that.reportCount,_that.reasons);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String shortDescription,  String linkUrl,  String linkHost,  String categoryName,  String ownerName,  BusinessStatus status,  int reportCount,  List<String> reasons)?  $default,) {final _that = this;
switch (_that) {
case _BusinessQueueItem() when $default != null:
return $default(_that.id,_that.name,_that.shortDescription,_that.linkUrl,_that.linkHost,_that.categoryName,_that.ownerName,_that.status,_that.reportCount,_that.reasons);case _:
  return null;

}
}

}

/// @nodoc


class _BusinessQueueItem implements BusinessQueueItem {
  const _BusinessQueueItem({required this.id, required this.name, required this.shortDescription, required this.linkUrl, this.linkHost = '', this.categoryName = '', this.ownerName = '', this.status = BusinessStatus.pending, this.reportCount = 0,  List<String> reasons = const []}): _reasons = reasons;
  

@override final  String id;
@override final  String name;
@override final  String shortDescription;
@override final  String linkUrl;
@override@JsonKey() final  String linkHost;
@override@JsonKey() final  String categoryName;
@override@JsonKey() final  String ownerName;
@override@JsonKey() final  BusinessStatus status;
@override@JsonKey() final  int reportCount;
 final  List<String> _reasons;
@override@JsonKey() List<String> get reasons {
  if (_reasons is EqualUnmodifiableListView) return _reasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reasons);
}


/// Create a copy of BusinessQueueItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessQueueItemCopyWith<_BusinessQueueItem> get copyWith => __$BusinessQueueItemCopyWithImpl<_BusinessQueueItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessQueueItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.linkUrl, linkUrl) || other.linkUrl == linkUrl)&&(identical(other.linkHost, linkHost) || other.linkHost == linkHost)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.status, status) || other.status == status)&&(identical(other.reportCount, reportCount) || other.reportCount == reportCount)&&const DeepCollectionEquality().equals(other.reasons, _reasons));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,shortDescription,linkUrl,linkHost,categoryName,ownerName,status,reportCount,const DeepCollectionEquality().hash(_reasons));
}

@override
String toString() {
    return 'BusinessQueueItem(id: $id, name: $name, shortDescription: $shortDescription, linkUrl: $linkUrl, linkHost: $linkHost, categoryName: $categoryName, ownerName: $ownerName, status: $status, reportCount: $reportCount, reasons: $reasons)';
}


}

/// @nodoc
abstract mixin class _$BusinessQueueItemCopyWith<$Res> implements $BusinessQueueItemCopyWith<$Res> {
  factory _$BusinessQueueItemCopyWith(_BusinessQueueItem value, $Res Function(_BusinessQueueItem) _then) = __$BusinessQueueItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String shortDescription, String linkUrl, String linkHost, String categoryName, String ownerName, BusinessStatus status, int reportCount, List<String> reasons
});




}
/// @nodoc
class __$BusinessQueueItemCopyWithImpl<$Res>
    implements _$BusinessQueueItemCopyWith<$Res> {
  __$BusinessQueueItemCopyWithImpl(this._self, this._then);

  final _BusinessQueueItem _self;
  final $Res Function(_BusinessQueueItem) _then;

/// Create a copy of BusinessQueueItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? shortDescription = null,Object? linkUrl = null,Object? linkHost = null,Object? categoryName = null,Object? ownerName = null,Object? status = null,Object? reportCount = null,Object? reasons = null,}) {
  return _then(_BusinessQueueItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortDescription: null == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String,linkUrl: null == linkUrl ? _self.linkUrl : linkUrl // ignore: cast_nullable_to_non_nullable
as String,linkHost: null == linkHost ? _self.linkHost : linkHost // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BusinessStatus,reportCount: null == reportCount ? _self.reportCount : reportCount // ignore: cast_nullable_to_non_nullable
as int,reasons: null == reasons ? _self._reasons : reasons // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$BusinessReport {

 String get listingId; BusinessReportReason get reason; String get detail;
/// Create a copy of BusinessReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessReportCopyWith<BusinessReport> get copyWith => _$BusinessReportCopyWithImpl<BusinessReport>(this as BusinessReport, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BusinessReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessReport&&(identical(other.listingId, _this.listingId) || other.listingId == _this.listingId)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.detail, _this.detail) || other.detail == _this.detail));
}


@override
int get hashCode {
  final _this = this as BusinessReport;
  return Object.hash(runtimeType,_this.listingId,_this.reason,_this.detail);
}

@override
String toString() {
  final _this = this as BusinessReport;
  return 'BusinessReport(listingId: ${_this.listingId}, reason: ${_this.reason}, detail: ${_this.detail})';
}


}

/// @nodoc
abstract mixin class $BusinessReportCopyWith<$Res>  {
  factory $BusinessReportCopyWith(BusinessReport value, $Res Function(BusinessReport) _then) = _$BusinessReportCopyWithImpl;
@useResult
$Res call({
 String listingId, BusinessReportReason reason, String detail
});




}
/// @nodoc
class _$BusinessReportCopyWithImpl<$Res>
    implements $BusinessReportCopyWith<$Res> {
  _$BusinessReportCopyWithImpl(this._self, this._then);

  final BusinessReport _self;
  final $Res Function(BusinessReport) _then;

/// Create a copy of BusinessReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? listingId = null,Object? reason = null,Object? detail = null,}) {
  return _then(BusinessReport(
listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as BusinessReportReason,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessReport].
extension BusinessReportPatterns on BusinessReport {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessReport() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessReport value)  $default,){
final _that = this;
switch (_that) {
case _BusinessReport():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessReport value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessReport() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String listingId,  BusinessReportReason reason,  String detail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessReport() when $default != null:
return $default(_that.listingId,_that.reason,_that.detail);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String listingId,  BusinessReportReason reason,  String detail)  $default,) {final _that = this;
switch (_that) {
case _BusinessReport():
return $default(_that.listingId,_that.reason,_that.detail);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String listingId,  BusinessReportReason reason,  String detail)?  $default,) {final _that = this;
switch (_that) {
case _BusinessReport() when $default != null:
return $default(_that.listingId,_that.reason,_that.detail);case _:
  return null;

}
}

}

/// @nodoc


class _BusinessReport implements BusinessReport {
  const _BusinessReport({required this.listingId, required this.reason, this.detail = ''});
  

@override final  String listingId;
@override final  BusinessReportReason reason;
@override@JsonKey() final  String detail;

/// Create a copy of BusinessReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessReportCopyWith<_BusinessReport> get copyWith => __$BusinessReportCopyWithImpl<_BusinessReport>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessReport&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.detail, detail) || other.detail == detail));
}


@override
int get hashCode {
    return Object.hash(runtimeType,listingId,reason,detail);
}

@override
String toString() {
    return 'BusinessReport(listingId: $listingId, reason: $reason, detail: $detail)';
}


}

/// @nodoc
abstract mixin class _$BusinessReportCopyWith<$Res> implements $BusinessReportCopyWith<$Res> {
  factory _$BusinessReportCopyWith(_BusinessReport value, $Res Function(_BusinessReport) _then) = __$BusinessReportCopyWithImpl;
@override @useResult
$Res call({
 String listingId, BusinessReportReason reason, String detail
});




}
/// @nodoc
class __$BusinessReportCopyWithImpl<$Res>
    implements _$BusinessReportCopyWith<$Res> {
  __$BusinessReportCopyWithImpl(this._self, this._then);

  final _BusinessReport _self;
  final $Res Function(_BusinessReport) _then;

/// Create a copy of BusinessReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? listingId = null,Object? reason = null,Object? detail = null,}) {
  return _then(_BusinessReport(
listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as BusinessReportReason,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$BusinessDraft {

 String? get editingId; String? get categoryId; String get name; String get shortDescription; String get details; String get linkUrl; String? get logoFileId; String? get logoKey; Uint8List? get logoBytes; String get city; String get contactEmail; String get contactPhone; bool get showContact;
/// Create a copy of BusinessDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessDraftCopyWith<BusinessDraft> get copyWith => _$BusinessDraftCopyWithImpl<BusinessDraft>(this as BusinessDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BusinessDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessDraft&&(identical(other.editingId, _this.editingId) || other.editingId == _this.editingId)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.shortDescription, _this.shortDescription) || other.shortDescription == _this.shortDescription)&&(identical(other.details, _this.details) || other.details == _this.details)&&(identical(other.linkUrl, _this.linkUrl) || other.linkUrl == _this.linkUrl)&&(identical(other.logoFileId, _this.logoFileId) || other.logoFileId == _this.logoFileId)&&(identical(other.logoKey, _this.logoKey) || other.logoKey == _this.logoKey)&&const DeepCollectionEquality().equals(other.logoBytes, _this.logoBytes)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.contactEmail, _this.contactEmail) || other.contactEmail == _this.contactEmail)&&(identical(other.contactPhone, _this.contactPhone) || other.contactPhone == _this.contactPhone)&&(identical(other.showContact, _this.showContact) || other.showContact == _this.showContact));
}


@override
int get hashCode {
  final _this = this as BusinessDraft;
  return Object.hash(runtimeType,_this.editingId,_this.categoryId,_this.name,_this.shortDescription,_this.details,_this.linkUrl,_this.logoFileId,_this.logoKey,const DeepCollectionEquality().hash(_this.logoBytes),_this.city,_this.contactEmail,_this.contactPhone,_this.showContact);
}

@override
String toString() {
  final _this = this as BusinessDraft;
  return 'BusinessDraft(editingId: ${_this.editingId}, categoryId: ${_this.categoryId}, name: ${_this.name}, shortDescription: ${_this.shortDescription}, details: ${_this.details}, linkUrl: ${_this.linkUrl}, logoFileId: ${_this.logoFileId}, logoKey: ${_this.logoKey}, logoBytes: ${_this.logoBytes}, city: ${_this.city}, contactEmail: ${_this.contactEmail}, contactPhone: ${_this.contactPhone}, showContact: ${_this.showContact})';
}


}

/// @nodoc
abstract mixin class $BusinessDraftCopyWith<$Res>  {
  factory $BusinessDraftCopyWith(BusinessDraft value, $Res Function(BusinessDraft) _then) = _$BusinessDraftCopyWithImpl;
@useResult
$Res call({
 String? editingId, String? categoryId, String name, String shortDescription, String details, String linkUrl, String? logoFileId, String? logoKey, Uint8List? logoBytes, String city, String contactEmail, String contactPhone, bool showContact
});




}
/// @nodoc
class _$BusinessDraftCopyWithImpl<$Res>
    implements $BusinessDraftCopyWith<$Res> {
  _$BusinessDraftCopyWithImpl(this._self, this._then);

  final BusinessDraft _self;
  final $Res Function(BusinessDraft) _then;

/// Create a copy of BusinessDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? editingId = freezed,Object? categoryId = freezed,Object? name = null,Object? shortDescription = null,Object? details = null,Object? linkUrl = null,Object? logoFileId = freezed,Object? logoKey = freezed,Object? logoBytes = freezed,Object? city = null,Object? contactEmail = null,Object? contactPhone = null,Object? showContact = null,}) {
  return _then(BusinessDraft(
editingId: freezed == editingId ? _self.editingId : editingId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortDescription: null == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String,details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,linkUrl: null == linkUrl ? _self.linkUrl : linkUrl // ignore: cast_nullable_to_non_nullable
as String,logoFileId: freezed == logoFileId ? _self.logoFileId : logoFileId // ignore: cast_nullable_to_non_nullable
as String?,logoKey: freezed == logoKey ? _self.logoKey : logoKey // ignore: cast_nullable_to_non_nullable
as String?,logoBytes: freezed == logoBytes ? _self.logoBytes : logoBytes // ignore: cast_nullable_to_non_nullable
as Uint8List?,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,contactEmail: null == contactEmail ? _self.contactEmail : contactEmail // ignore: cast_nullable_to_non_nullable
as String,contactPhone: null == contactPhone ? _self.contactPhone : contactPhone // ignore: cast_nullable_to_non_nullable
as String,showContact: null == showContact ? _self.showContact : showContact // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessDraft].
extension BusinessDraftPatterns on BusinessDraft {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessDraft() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessDraft value)  $default,){
final _that = this;
switch (_that) {
case _BusinessDraft():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessDraft value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessDraft() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? editingId,  String? categoryId,  String name,  String shortDescription,  String details,  String linkUrl,  String? logoFileId,  String? logoKey,  Uint8List? logoBytes,  String city,  String contactEmail,  String contactPhone,  bool showContact)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessDraft() when $default != null:
return $default(_that.editingId,_that.categoryId,_that.name,_that.shortDescription,_that.details,_that.linkUrl,_that.logoFileId,_that.logoKey,_that.logoBytes,_that.city,_that.contactEmail,_that.contactPhone,_that.showContact);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? editingId,  String? categoryId,  String name,  String shortDescription,  String details,  String linkUrl,  String? logoFileId,  String? logoKey,  Uint8List? logoBytes,  String city,  String contactEmail,  String contactPhone,  bool showContact)  $default,) {final _that = this;
switch (_that) {
case _BusinessDraft():
return $default(_that.editingId,_that.categoryId,_that.name,_that.shortDescription,_that.details,_that.linkUrl,_that.logoFileId,_that.logoKey,_that.logoBytes,_that.city,_that.contactEmail,_that.contactPhone,_that.showContact);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? editingId,  String? categoryId,  String name,  String shortDescription,  String details,  String linkUrl,  String? logoFileId,  String? logoKey,  Uint8List? logoBytes,  String city,  String contactEmail,  String contactPhone,  bool showContact)?  $default,) {final _that = this;
switch (_that) {
case _BusinessDraft() when $default != null:
return $default(_that.editingId,_that.categoryId,_that.name,_that.shortDescription,_that.details,_that.linkUrl,_that.logoFileId,_that.logoKey,_that.logoBytes,_that.city,_that.contactEmail,_that.contactPhone,_that.showContact);case _:
  return null;

}
}

}

/// @nodoc


class _BusinessDraft implements BusinessDraft {
  const _BusinessDraft({this.editingId, this.categoryId, this.name = '', this.shortDescription = '', this.details = '', this.linkUrl = '', this.logoFileId, this.logoKey, this.logoBytes, this.city = '', this.contactEmail = '', this.contactPhone = '', this.showContact = false});
  

@override final  String? editingId;
@override final  String? categoryId;
@override@JsonKey() final  String name;
@override@JsonKey() final  String shortDescription;
@override@JsonKey() final  String details;
@override@JsonKey() final  String linkUrl;
@override final  String? logoFileId;
@override final  String? logoKey;
@override final  Uint8List? logoBytes;
@override@JsonKey() final  String city;
@override@JsonKey() final  String contactEmail;
@override@JsonKey() final  String contactPhone;
@override@JsonKey() final  bool showContact;

/// Create a copy of BusinessDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessDraftCopyWith<_BusinessDraft> get copyWith => __$BusinessDraftCopyWithImpl<_BusinessDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessDraft&&(identical(other.editingId, editingId) || other.editingId == editingId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.details, details) || other.details == details)&&(identical(other.linkUrl, linkUrl) || other.linkUrl == linkUrl)&&(identical(other.logoFileId, logoFileId) || other.logoFileId == logoFileId)&&(identical(other.logoKey, logoKey) || other.logoKey == logoKey)&&const DeepCollectionEquality().equals(other.logoBytes, logoBytes)&&(identical(other.city, city) || other.city == city)&&(identical(other.contactEmail, contactEmail) || other.contactEmail == contactEmail)&&(identical(other.contactPhone, contactPhone) || other.contactPhone == contactPhone)&&(identical(other.showContact, showContact) || other.showContact == showContact));
}


@override
int get hashCode {
    return Object.hash(runtimeType,editingId,categoryId,name,shortDescription,details,linkUrl,logoFileId,logoKey,const DeepCollectionEquality().hash(logoBytes),city,contactEmail,contactPhone,showContact);
}

@override
String toString() {
    return 'BusinessDraft(editingId: $editingId, categoryId: $categoryId, name: $name, shortDescription: $shortDescription, details: $details, linkUrl: $linkUrl, logoFileId: $logoFileId, logoKey: $logoKey, logoBytes: $logoBytes, city: $city, contactEmail: $contactEmail, contactPhone: $contactPhone, showContact: $showContact)';
}


}

/// @nodoc
abstract mixin class _$BusinessDraftCopyWith<$Res> implements $BusinessDraftCopyWith<$Res> {
  factory _$BusinessDraftCopyWith(_BusinessDraft value, $Res Function(_BusinessDraft) _then) = __$BusinessDraftCopyWithImpl;
@override @useResult
$Res call({
 String? editingId, String? categoryId, String name, String shortDescription, String details, String linkUrl, String? logoFileId, String? logoKey, Uint8List? logoBytes, String city, String contactEmail, String contactPhone, bool showContact
});




}
/// @nodoc
class __$BusinessDraftCopyWithImpl<$Res>
    implements _$BusinessDraftCopyWith<$Res> {
  __$BusinessDraftCopyWithImpl(this._self, this._then);

  final _BusinessDraft _self;
  final $Res Function(_BusinessDraft) _then;

/// Create a copy of BusinessDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? editingId = freezed,Object? categoryId = freezed,Object? name = null,Object? shortDescription = null,Object? details = null,Object? linkUrl = null,Object? logoFileId = freezed,Object? logoKey = freezed,Object? logoBytes = freezed,Object? city = null,Object? contactEmail = null,Object? contactPhone = null,Object? showContact = null,}) {
  return _then(_BusinessDraft(
editingId: freezed == editingId ? _self.editingId : editingId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortDescription: null == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String,details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,linkUrl: null == linkUrl ? _self.linkUrl : linkUrl // ignore: cast_nullable_to_non_nullable
as String,logoFileId: freezed == logoFileId ? _self.logoFileId : logoFileId // ignore: cast_nullable_to_non_nullable
as String?,logoKey: freezed == logoKey ? _self.logoKey : logoKey // ignore: cast_nullable_to_non_nullable
as String?,logoBytes: freezed == logoBytes ? _self.logoBytes : logoBytes // ignore: cast_nullable_to_non_nullable
as Uint8List?,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,contactEmail: null == contactEmail ? _self.contactEmail : contactEmail // ignore: cast_nullable_to_non_nullable
as String,contactPhone: null == contactPhone ? _self.contactPhone : contactPhone // ignore: cast_nullable_to_non_nullable
as String,showContact: null == showContact ? _self.showContact : showContact // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$CategoryListState {

 bool get loading; List<BusinessCategory> get categories; BusinessError? get error;
/// Create a copy of CategoryListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryListStateCopyWith<CategoryListState> get copyWith => _$CategoryListStateCopyWithImpl<CategoryListState>(this as CategoryListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategoryListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryListState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as CategoryListState;
  return Object.hash(runtimeType,_this.loading,const DeepCollectionEquality().hash(_this.categories),_this.error);
}

@override
String toString() {
  final _this = this as CategoryListState;
  return 'CategoryListState(loading: ${_this.loading}, categories: ${_this.categories}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $CategoryListStateCopyWith<$Res>  {
  factory $CategoryListStateCopyWith(CategoryListState value, $Res Function(CategoryListState) _then) = _$CategoryListStateCopyWithImpl;
@useResult
$Res call({
 bool loading, List<BusinessCategory> categories, BusinessError? error
});




}
/// @nodoc
class _$CategoryListStateCopyWithImpl<$Res>
    implements $CategoryListStateCopyWith<$Res> {
  _$CategoryListStateCopyWithImpl(this._self, this._then);

  final CategoryListState _self;
  final $Res Function(CategoryListState) _then;

/// Create a copy of CategoryListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? categories = null,Object? error = freezed,}) {
  return _then(CategoryListState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<BusinessCategory>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BusinessError?,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryListState].
extension CategoryListStatePatterns on CategoryListState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryListState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryListState value)  $default,){
final _that = this;
switch (_that) {
case _CategoryListState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryListState value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryListState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  List<BusinessCategory> categories,  BusinessError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryListState() when $default != null:
return $default(_that.loading,_that.categories,_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  List<BusinessCategory> categories,  BusinessError? error)  $default,) {final _that = this;
switch (_that) {
case _CategoryListState():
return $default(_that.loading,_that.categories,_that.error);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  List<BusinessCategory> categories,  BusinessError? error)?  $default,) {final _that = this;
switch (_that) {
case _CategoryListState() when $default != null:
return $default(_that.loading,_that.categories,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryListState implements CategoryListState {
  const _CategoryListState({this.loading = true,  List<BusinessCategory> categories = const [], this.error}): _categories = categories;
  

@override@JsonKey() final  bool loading;
 final  List<BusinessCategory> _categories;
@override@JsonKey() List<BusinessCategory> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override final  BusinessError? error;

/// Create a copy of CategoryListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryListStateCopyWith<_CategoryListState> get copyWith => __$CategoryListStateCopyWithImpl<_CategoryListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryListState&&(identical(other.loading, loading) || other.loading == loading)&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,const DeepCollectionEquality().hash(_categories),error);
}

@override
String toString() {
    return 'CategoryListState(loading: $loading, categories: $categories, error: $error)';
}


}

/// @nodoc
abstract mixin class _$CategoryListStateCopyWith<$Res> implements $CategoryListStateCopyWith<$Res> {
  factory _$CategoryListStateCopyWith(_CategoryListState value, $Res Function(_CategoryListState) _then) = __$CategoryListStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, List<BusinessCategory> categories, BusinessError? error
});




}
/// @nodoc
class __$CategoryListStateCopyWithImpl<$Res>
    implements _$CategoryListStateCopyWith<$Res> {
  __$CategoryListStateCopyWithImpl(this._self, this._then);

  final _CategoryListState _self;
  final $Res Function(_CategoryListState) _then;

/// Create a copy of CategoryListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? categories = null,Object? error = freezed,}) {
  return _then(_CategoryListState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<BusinessCategory>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BusinessError?,
  ));
}


}

/// @nodoc
mixin _$BusinessListState {

 bool get loading; bool get loadingMore; List<BusinessListing> get items; String? get categoryId; String get query; String get city; int get page; bool get hasMore; BusinessError? get error;
/// Create a copy of BusinessListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessListStateCopyWith<BusinessListState> get copyWith => _$BusinessListStateCopyWithImpl<BusinessListState>(this as BusinessListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BusinessListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessListState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.loadingMore, _this.loadingMore) || other.loadingMore == _this.loadingMore)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as BusinessListState;
  return Object.hash(runtimeType,_this.loading,_this.loadingMore,const DeepCollectionEquality().hash(_this.items),_this.categoryId,_this.query,_this.city,_this.page,_this.hasMore,_this.error);
}

@override
String toString() {
  final _this = this as BusinessListState;
  return 'BusinessListState(loading: ${_this.loading}, loadingMore: ${_this.loadingMore}, items: ${_this.items}, categoryId: ${_this.categoryId}, query: ${_this.query}, city: ${_this.city}, page: ${_this.page}, hasMore: ${_this.hasMore}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $BusinessListStateCopyWith<$Res>  {
  factory $BusinessListStateCopyWith(BusinessListState value, $Res Function(BusinessListState) _then) = _$BusinessListStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool loadingMore, List<BusinessListing> items, String? categoryId, String query, String city, int page, bool hasMore, BusinessError? error
});




}
/// @nodoc
class _$BusinessListStateCopyWithImpl<$Res>
    implements $BusinessListStateCopyWith<$Res> {
  _$BusinessListStateCopyWithImpl(this._self, this._then);

  final BusinessListState _self;
  final $Res Function(BusinessListState) _then;

/// Create a copy of BusinessListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? loadingMore = null,Object? items = null,Object? categoryId = freezed,Object? query = null,Object? city = null,Object? page = null,Object? hasMore = null,Object? error = freezed,}) {
  return _then(BusinessListState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<BusinessListing>,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BusinessError?,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessListState].
extension BusinessListStatePatterns on BusinessListState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessListState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessListState value)  $default,){
final _that = this;
switch (_that) {
case _BusinessListState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessListState value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessListState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool loadingMore,  List<BusinessListing> items,  String? categoryId,  String query,  String city,  int page,  bool hasMore,  BusinessError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessListState() when $default != null:
return $default(_that.loading,_that.loadingMore,_that.items,_that.categoryId,_that.query,_that.city,_that.page,_that.hasMore,_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool loadingMore,  List<BusinessListing> items,  String? categoryId,  String query,  String city,  int page,  bool hasMore,  BusinessError? error)  $default,) {final _that = this;
switch (_that) {
case _BusinessListState():
return $default(_that.loading,_that.loadingMore,_that.items,_that.categoryId,_that.query,_that.city,_that.page,_that.hasMore,_that.error);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool loadingMore,  List<BusinessListing> items,  String? categoryId,  String query,  String city,  int page,  bool hasMore,  BusinessError? error)?  $default,) {final _that = this;
switch (_that) {
case _BusinessListState() when $default != null:
return $default(_that.loading,_that.loadingMore,_that.items,_that.categoryId,_that.query,_that.city,_that.page,_that.hasMore,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _BusinessListState implements BusinessListState {
  const _BusinessListState({this.loading = true, this.loadingMore = false,  List<BusinessListing> items = const [], this.categoryId, this.query = '', this.city = '', this.page = 0, this.hasMore = false, this.error}): _items = items;
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool loadingMore;
 final  List<BusinessListing> _items;
@override@JsonKey() List<BusinessListing> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String? categoryId;
@override@JsonKey() final  String query;
@override@JsonKey() final  String city;
@override@JsonKey() final  int page;
@override@JsonKey() final  bool hasMore;
@override final  BusinessError? error;

/// Create a copy of BusinessListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessListStateCopyWith<_BusinessListState> get copyWith => __$BusinessListStateCopyWithImpl<_BusinessListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessListState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.query, query) || other.query == query)&&(identical(other.city, city) || other.city == city)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,loadingMore,const DeepCollectionEquality().hash(_items),categoryId,query,city,page,hasMore,error);
}

@override
String toString() {
    return 'BusinessListState(loading: $loading, loadingMore: $loadingMore, items: $items, categoryId: $categoryId, query: $query, city: $city, page: $page, hasMore: $hasMore, error: $error)';
}


}

/// @nodoc
abstract mixin class _$BusinessListStateCopyWith<$Res> implements $BusinessListStateCopyWith<$Res> {
  factory _$BusinessListStateCopyWith(_BusinessListState value, $Res Function(_BusinessListState) _then) = __$BusinessListStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool loadingMore, List<BusinessListing> items, String? categoryId, String query, String city, int page, bool hasMore, BusinessError? error
});




}
/// @nodoc
class __$BusinessListStateCopyWithImpl<$Res>
    implements _$BusinessListStateCopyWith<$Res> {
  __$BusinessListStateCopyWithImpl(this._self, this._then);

  final _BusinessListState _self;
  final $Res Function(_BusinessListState) _then;

/// Create a copy of BusinessListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? loadingMore = null,Object? items = null,Object? categoryId = freezed,Object? query = null,Object? city = null,Object? page = null,Object? hasMore = null,Object? error = freezed,}) {
  return _then(_BusinessListState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<BusinessListing>,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BusinessError?,
  ));
}


}

/// @nodoc
mixin _$BusinessDetailState {

 bool get loading; BusinessListing? get listing; BusinessError? get error;
/// Create a copy of BusinessDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessDetailStateCopyWith<BusinessDetailState> get copyWith => _$BusinessDetailStateCopyWithImpl<BusinessDetailState>(this as BusinessDetailState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BusinessDetailState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessDetailState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.listing, _this.listing) || other.listing == _this.listing)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as BusinessDetailState;
  return Object.hash(runtimeType,_this.loading,_this.listing,_this.error);
}

@override
String toString() {
  final _this = this as BusinessDetailState;
  return 'BusinessDetailState(loading: ${_this.loading}, listing: ${_this.listing}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $BusinessDetailStateCopyWith<$Res>  {
  factory $BusinessDetailStateCopyWith(BusinessDetailState value, $Res Function(BusinessDetailState) _then) = _$BusinessDetailStateCopyWithImpl;
@useResult
$Res call({
 bool loading, BusinessListing? listing, BusinessError? error
});


$BusinessListingCopyWith<$Res>? get listing;

}
/// @nodoc
class _$BusinessDetailStateCopyWithImpl<$Res>
    implements $BusinessDetailStateCopyWith<$Res> {
  _$BusinessDetailStateCopyWithImpl(this._self, this._then);

  final BusinessDetailState _self;
  final $Res Function(BusinessDetailState) _then;

/// Create a copy of BusinessDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? listing = freezed,Object? error = freezed,}) {
  return _then(BusinessDetailState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,listing: freezed == listing ? _self.listing : listing // ignore: cast_nullable_to_non_nullable
as BusinessListing?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BusinessError?,
  ));
}
/// Create a copy of BusinessDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BusinessListingCopyWith<$Res>? get listing {
    if (_self.listing == null) {
    return null;
  }

  return $BusinessListingCopyWith<$Res>(_self.listing!, (value) {
    return _then(_self.copyWith(listing: value));
  });
}
}


/// Adds pattern-matching-related methods to [BusinessDetailState].
extension BusinessDetailStatePatterns on BusinessDetailState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessDetailState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessDetailState value)  $default,){
final _that = this;
switch (_that) {
case _BusinessDetailState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessDetailState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  BusinessListing? listing,  BusinessError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessDetailState() when $default != null:
return $default(_that.loading,_that.listing,_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  BusinessListing? listing,  BusinessError? error)  $default,) {final _that = this;
switch (_that) {
case _BusinessDetailState():
return $default(_that.loading,_that.listing,_that.error);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  BusinessListing? listing,  BusinessError? error)?  $default,) {final _that = this;
switch (_that) {
case _BusinessDetailState() when $default != null:
return $default(_that.loading,_that.listing,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _BusinessDetailState implements BusinessDetailState {
  const _BusinessDetailState({this.loading = true, this.listing, this.error});
  

@override@JsonKey() final  bool loading;
@override final  BusinessListing? listing;
@override final  BusinessError? error;

/// Create a copy of BusinessDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessDetailStateCopyWith<_BusinessDetailState> get copyWith => __$BusinessDetailStateCopyWithImpl<_BusinessDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessDetailState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.listing, listing) || other.listing == listing)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,listing,error);
}

@override
String toString() {
    return 'BusinessDetailState(loading: $loading, listing: $listing, error: $error)';
}


}

/// @nodoc
abstract mixin class _$BusinessDetailStateCopyWith<$Res> implements $BusinessDetailStateCopyWith<$Res> {
  factory _$BusinessDetailStateCopyWith(_BusinessDetailState value, $Res Function(_BusinessDetailState) _then) = __$BusinessDetailStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, BusinessListing? listing, BusinessError? error
});


@override $BusinessListingCopyWith<$Res>? get listing;

}
/// @nodoc
class __$BusinessDetailStateCopyWithImpl<$Res>
    implements _$BusinessDetailStateCopyWith<$Res> {
  __$BusinessDetailStateCopyWithImpl(this._self, this._then);

  final _BusinessDetailState _self;
  final $Res Function(_BusinessDetailState) _then;

/// Create a copy of BusinessDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? listing = freezed,Object? error = freezed,}) {
  return _then(_BusinessDetailState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,listing: freezed == listing ? _self.listing : listing // ignore: cast_nullable_to_non_nullable
as BusinessListing?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BusinessError?,
  ));
}

/// Create a copy of BusinessDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BusinessListingCopyWith<$Res>? get listing {
    if (_self.listing == null) {
    return null;
  }

  return $BusinessListingCopyWith<$Res>(_self.listing!, (value) {
    return _then(_self.copyWith(listing: value));
  });
}
}

/// @nodoc
mixin _$PostBusinessState {

 bool get loading; bool get submitting; bool get uploadingLogo; bool get submitted; List<BusinessCategory> get categories; BusinessDraft get draft; List<BusinessIssue> get issues; BusinessError? get error;
/// Create a copy of PostBusinessState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostBusinessStateCopyWith<PostBusinessState> get copyWith => _$PostBusinessStateCopyWithImpl<PostBusinessState>(this as PostBusinessState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PostBusinessState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostBusinessState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.submitting, _this.submitting) || other.submitting == _this.submitting)&&(identical(other.uploadingLogo, _this.uploadingLogo) || other.uploadingLogo == _this.uploadingLogo)&&(identical(other.submitted, _this.submitted) || other.submitted == _this.submitted)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&(identical(other.draft, _this.draft) || other.draft == _this.draft)&&const DeepCollectionEquality().equals(other.issues, _this.issues)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as PostBusinessState;
  return Object.hash(runtimeType,_this.loading,_this.submitting,_this.uploadingLogo,_this.submitted,const DeepCollectionEquality().hash(_this.categories),_this.draft,const DeepCollectionEquality().hash(_this.issues),_this.error);
}

@override
String toString() {
  final _this = this as PostBusinessState;
  return 'PostBusinessState(loading: ${_this.loading}, submitting: ${_this.submitting}, uploadingLogo: ${_this.uploadingLogo}, submitted: ${_this.submitted}, categories: ${_this.categories}, draft: ${_this.draft}, issues: ${_this.issues}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $PostBusinessStateCopyWith<$Res>  {
  factory $PostBusinessStateCopyWith(PostBusinessState value, $Res Function(PostBusinessState) _then) = _$PostBusinessStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool submitting, bool uploadingLogo, bool submitted, List<BusinessCategory> categories, BusinessDraft draft, List<BusinessIssue> issues, BusinessError? error
});


$BusinessDraftCopyWith<$Res> get draft;

}
/// @nodoc
class _$PostBusinessStateCopyWithImpl<$Res>
    implements $PostBusinessStateCopyWith<$Res> {
  _$PostBusinessStateCopyWithImpl(this._self, this._then);

  final PostBusinessState _self;
  final $Res Function(PostBusinessState) _then;

/// Create a copy of PostBusinessState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? submitting = null,Object? uploadingLogo = null,Object? submitted = null,Object? categories = null,Object? draft = null,Object? issues = null,Object? error = freezed,}) {
  return _then(PostBusinessState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,uploadingLogo: null == uploadingLogo ? _self.uploadingLogo : uploadingLogo // ignore: cast_nullable_to_non_nullable
as bool,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as bool,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<BusinessCategory>,draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as BusinessDraft,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as List<BusinessIssue>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BusinessError?,
  ));
}
/// Create a copy of PostBusinessState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BusinessDraftCopyWith<$Res> get draft {
  
  return $BusinessDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}


/// Adds pattern-matching-related methods to [PostBusinessState].
extension PostBusinessStatePatterns on PostBusinessState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostBusinessState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostBusinessState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostBusinessState value)  $default,){
final _that = this;
switch (_that) {
case _PostBusinessState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostBusinessState value)?  $default,){
final _that = this;
switch (_that) {
case _PostBusinessState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool submitting,  bool uploadingLogo,  bool submitted,  List<BusinessCategory> categories,  BusinessDraft draft,  List<BusinessIssue> issues,  BusinessError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostBusinessState() when $default != null:
return $default(_that.loading,_that.submitting,_that.uploadingLogo,_that.submitted,_that.categories,_that.draft,_that.issues,_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool submitting,  bool uploadingLogo,  bool submitted,  List<BusinessCategory> categories,  BusinessDraft draft,  List<BusinessIssue> issues,  BusinessError? error)  $default,) {final _that = this;
switch (_that) {
case _PostBusinessState():
return $default(_that.loading,_that.submitting,_that.uploadingLogo,_that.submitted,_that.categories,_that.draft,_that.issues,_that.error);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool submitting,  bool uploadingLogo,  bool submitted,  List<BusinessCategory> categories,  BusinessDraft draft,  List<BusinessIssue> issues,  BusinessError? error)?  $default,) {final _that = this;
switch (_that) {
case _PostBusinessState() when $default != null:
return $default(_that.loading,_that.submitting,_that.uploadingLogo,_that.submitted,_that.categories,_that.draft,_that.issues,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _PostBusinessState implements PostBusinessState {
  const _PostBusinessState({this.loading = true, this.submitting = false, this.uploadingLogo = false, this.submitted = false,  List<BusinessCategory> categories = const [], this.draft = const BusinessDraft(),  List<BusinessIssue> issues = const [], this.error}): _categories = categories,_issues = issues;
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool submitting;
@override@JsonKey() final  bool uploadingLogo;
@override@JsonKey() final  bool submitted;
 final  List<BusinessCategory> _categories;
@override@JsonKey() List<BusinessCategory> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override@JsonKey() final  BusinessDraft draft;
 final  List<BusinessIssue> _issues;
@override@JsonKey() List<BusinessIssue> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}

@override final  BusinessError? error;

/// Create a copy of PostBusinessState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostBusinessStateCopyWith<_PostBusinessState> get copyWith => __$PostBusinessStateCopyWithImpl<_PostBusinessState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostBusinessState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.submitting, submitting) || other.submitting == submitting)&&(identical(other.uploadingLogo, uploadingLogo) || other.uploadingLogo == uploadingLogo)&&(identical(other.submitted, submitted) || other.submitted == submitted)&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.draft, draft) || other.draft == draft)&&const DeepCollectionEquality().equals(other.issues, _issues)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,submitting,uploadingLogo,submitted,const DeepCollectionEquality().hash(_categories),draft,const DeepCollectionEquality().hash(_issues),error);
}

@override
String toString() {
    return 'PostBusinessState(loading: $loading, submitting: $submitting, uploadingLogo: $uploadingLogo, submitted: $submitted, categories: $categories, draft: $draft, issues: $issues, error: $error)';
}


}

/// @nodoc
abstract mixin class _$PostBusinessStateCopyWith<$Res> implements $PostBusinessStateCopyWith<$Res> {
  factory _$PostBusinessStateCopyWith(_PostBusinessState value, $Res Function(_PostBusinessState) _then) = __$PostBusinessStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool submitting, bool uploadingLogo, bool submitted, List<BusinessCategory> categories, BusinessDraft draft, List<BusinessIssue> issues, BusinessError? error
});


@override $BusinessDraftCopyWith<$Res> get draft;

}
/// @nodoc
class __$PostBusinessStateCopyWithImpl<$Res>
    implements _$PostBusinessStateCopyWith<$Res> {
  __$PostBusinessStateCopyWithImpl(this._self, this._then);

  final _PostBusinessState _self;
  final $Res Function(_PostBusinessState) _then;

/// Create a copy of PostBusinessState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? submitting = null,Object? uploadingLogo = null,Object? submitted = null,Object? categories = null,Object? draft = null,Object? issues = null,Object? error = freezed,}) {
  return _then(_PostBusinessState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,uploadingLogo: null == uploadingLogo ? _self.uploadingLogo : uploadingLogo // ignore: cast_nullable_to_non_nullable
as bool,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as bool,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<BusinessCategory>,draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as BusinessDraft,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<BusinessIssue>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BusinessError?,
  ));
}

/// Create a copy of PostBusinessState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BusinessDraftCopyWith<$Res> get draft {
  
  return $BusinessDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

/// @nodoc
mixin _$MyBusinessesState {

 bool get loading; List<BusinessListing> get items; String? get busyId; BusinessError? get error;
/// Create a copy of MyBusinessesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyBusinessesStateCopyWith<MyBusinessesState> get copyWith => _$MyBusinessesStateCopyWithImpl<MyBusinessesState>(this as MyBusinessesState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MyBusinessesState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyBusinessesState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.busyId, _this.busyId) || other.busyId == _this.busyId)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as MyBusinessesState;
  return Object.hash(runtimeType,_this.loading,const DeepCollectionEquality().hash(_this.items),_this.busyId,_this.error);
}

@override
String toString() {
  final _this = this as MyBusinessesState;
  return 'MyBusinessesState(loading: ${_this.loading}, items: ${_this.items}, busyId: ${_this.busyId}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $MyBusinessesStateCopyWith<$Res>  {
  factory $MyBusinessesStateCopyWith(MyBusinessesState value, $Res Function(MyBusinessesState) _then) = _$MyBusinessesStateCopyWithImpl;
@useResult
$Res call({
 bool loading, List<BusinessListing> items, String? busyId, BusinessError? error
});




}
/// @nodoc
class _$MyBusinessesStateCopyWithImpl<$Res>
    implements $MyBusinessesStateCopyWith<$Res> {
  _$MyBusinessesStateCopyWithImpl(this._self, this._then);

  final MyBusinessesState _self;
  final $Res Function(MyBusinessesState) _then;

/// Create a copy of MyBusinessesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? items = null,Object? busyId = freezed,Object? error = freezed,}) {
  return _then(MyBusinessesState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<BusinessListing>,busyId: freezed == busyId ? _self.busyId : busyId // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BusinessError?,
  ));
}

}


/// Adds pattern-matching-related methods to [MyBusinessesState].
extension MyBusinessesStatePatterns on MyBusinessesState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyBusinessesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyBusinessesState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyBusinessesState value)  $default,){
final _that = this;
switch (_that) {
case _MyBusinessesState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyBusinessesState value)?  $default,){
final _that = this;
switch (_that) {
case _MyBusinessesState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  List<BusinessListing> items,  String? busyId,  BusinessError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyBusinessesState() when $default != null:
return $default(_that.loading,_that.items,_that.busyId,_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  List<BusinessListing> items,  String? busyId,  BusinessError? error)  $default,) {final _that = this;
switch (_that) {
case _MyBusinessesState():
return $default(_that.loading,_that.items,_that.busyId,_that.error);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  List<BusinessListing> items,  String? busyId,  BusinessError? error)?  $default,) {final _that = this;
switch (_that) {
case _MyBusinessesState() when $default != null:
return $default(_that.loading,_that.items,_that.busyId,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _MyBusinessesState implements MyBusinessesState {
  const _MyBusinessesState({this.loading = true,  List<BusinessListing> items = const [], this.busyId, this.error}): _items = items;
  

@override@JsonKey() final  bool loading;
 final  List<BusinessListing> _items;
@override@JsonKey() List<BusinessListing> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String? busyId;
@override final  BusinessError? error;

/// Create a copy of MyBusinessesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyBusinessesStateCopyWith<_MyBusinessesState> get copyWith => __$MyBusinessesStateCopyWithImpl<_MyBusinessesState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyBusinessesState&&(identical(other.loading, loading) || other.loading == loading)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.busyId, busyId) || other.busyId == busyId)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,const DeepCollectionEquality().hash(_items),busyId,error);
}

@override
String toString() {
    return 'MyBusinessesState(loading: $loading, items: $items, busyId: $busyId, error: $error)';
}


}

/// @nodoc
abstract mixin class _$MyBusinessesStateCopyWith<$Res> implements $MyBusinessesStateCopyWith<$Res> {
  factory _$MyBusinessesStateCopyWith(_MyBusinessesState value, $Res Function(_MyBusinessesState) _then) = __$MyBusinessesStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, List<BusinessListing> items, String? busyId, BusinessError? error
});




}
/// @nodoc
class __$MyBusinessesStateCopyWithImpl<$Res>
    implements _$MyBusinessesStateCopyWith<$Res> {
  __$MyBusinessesStateCopyWithImpl(this._self, this._then);

  final _MyBusinessesState _self;
  final $Res Function(_MyBusinessesState) _then;

/// Create a copy of MyBusinessesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? items = null,Object? busyId = freezed,Object? error = freezed,}) {
  return _then(_MyBusinessesState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<BusinessListing>,busyId: freezed == busyId ? _self.busyId : busyId // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BusinessError?,
  ));
}


}

/// @nodoc
mixin _$ReportBusinessState {

 bool get sending; bool get sent; BusinessError? get error;
/// Create a copy of ReportBusinessState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportBusinessStateCopyWith<ReportBusinessState> get copyWith => _$ReportBusinessStateCopyWithImpl<ReportBusinessState>(this as ReportBusinessState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReportBusinessState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportBusinessState&&(identical(other.sending, _this.sending) || other.sending == _this.sending)&&(identical(other.sent, _this.sent) || other.sent == _this.sent)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as ReportBusinessState;
  return Object.hash(runtimeType,_this.sending,_this.sent,_this.error);
}

@override
String toString() {
  final _this = this as ReportBusinessState;
  return 'ReportBusinessState(sending: ${_this.sending}, sent: ${_this.sent}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $ReportBusinessStateCopyWith<$Res>  {
  factory $ReportBusinessStateCopyWith(ReportBusinessState value, $Res Function(ReportBusinessState) _then) = _$ReportBusinessStateCopyWithImpl;
@useResult
$Res call({
 bool sending, bool sent, BusinessError? error
});




}
/// @nodoc
class _$ReportBusinessStateCopyWithImpl<$Res>
    implements $ReportBusinessStateCopyWith<$Res> {
  _$ReportBusinessStateCopyWithImpl(this._self, this._then);

  final ReportBusinessState _self;
  final $Res Function(ReportBusinessState) _then;

/// Create a copy of ReportBusinessState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sending = null,Object? sent = null,Object? error = freezed,}) {
  return _then(ReportBusinessState(
sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BusinessError?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportBusinessState].
extension ReportBusinessStatePatterns on ReportBusinessState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportBusinessState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportBusinessState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportBusinessState value)  $default,){
final _that = this;
switch (_that) {
case _ReportBusinessState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportBusinessState value)?  $default,){
final _that = this;
switch (_that) {
case _ReportBusinessState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool sending,  bool sent,  BusinessError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportBusinessState() when $default != null:
return $default(_that.sending,_that.sent,_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool sending,  bool sent,  BusinessError? error)  $default,) {final _that = this;
switch (_that) {
case _ReportBusinessState():
return $default(_that.sending,_that.sent,_that.error);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool sending,  bool sent,  BusinessError? error)?  $default,) {final _that = this;
switch (_that) {
case _ReportBusinessState() when $default != null:
return $default(_that.sending,_that.sent,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _ReportBusinessState implements ReportBusinessState {
  const _ReportBusinessState({this.sending = false, this.sent = false, this.error});
  

@override@JsonKey() final  bool sending;
@override@JsonKey() final  bool sent;
@override final  BusinessError? error;

/// Create a copy of ReportBusinessState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportBusinessStateCopyWith<_ReportBusinessState> get copyWith => __$ReportBusinessStateCopyWithImpl<_ReportBusinessState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportBusinessState&&(identical(other.sending, sending) || other.sending == sending)&&(identical(other.sent, sent) || other.sent == sent)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sending,sent,error);
}

@override
String toString() {
    return 'ReportBusinessState(sending: $sending, sent: $sent, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ReportBusinessStateCopyWith<$Res> implements $ReportBusinessStateCopyWith<$Res> {
  factory _$ReportBusinessStateCopyWith(_ReportBusinessState value, $Res Function(_ReportBusinessState) _then) = __$ReportBusinessStateCopyWithImpl;
@override @useResult
$Res call({
 bool sending, bool sent, BusinessError? error
});




}
/// @nodoc
class __$ReportBusinessStateCopyWithImpl<$Res>
    implements _$ReportBusinessStateCopyWith<$Res> {
  __$ReportBusinessStateCopyWithImpl(this._self, this._then);

  final _ReportBusinessState _self;
  final $Res Function(_ReportBusinessState) _then;

/// Create a copy of ReportBusinessState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sending = null,Object? sent = null,Object? error = freezed,}) {
  return _then(_ReportBusinessState(
sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BusinessError?,
  ));
}


}

/// @nodoc
mixin _$BusinessModerationState {

 bool get loading; List<BusinessQueueItem> get items; String? get busyId; BusinessError? get error;
/// Create a copy of BusinessModerationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessModerationStateCopyWith<BusinessModerationState> get copyWith => _$BusinessModerationStateCopyWithImpl<BusinessModerationState>(this as BusinessModerationState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BusinessModerationState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessModerationState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.busyId, _this.busyId) || other.busyId == _this.busyId)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as BusinessModerationState;
  return Object.hash(runtimeType,_this.loading,const DeepCollectionEquality().hash(_this.items),_this.busyId,_this.error);
}

@override
String toString() {
  final _this = this as BusinessModerationState;
  return 'BusinessModerationState(loading: ${_this.loading}, items: ${_this.items}, busyId: ${_this.busyId}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $BusinessModerationStateCopyWith<$Res>  {
  factory $BusinessModerationStateCopyWith(BusinessModerationState value, $Res Function(BusinessModerationState) _then) = _$BusinessModerationStateCopyWithImpl;
@useResult
$Res call({
 bool loading, List<BusinessQueueItem> items, String? busyId, BusinessError? error
});




}
/// @nodoc
class _$BusinessModerationStateCopyWithImpl<$Res>
    implements $BusinessModerationStateCopyWith<$Res> {
  _$BusinessModerationStateCopyWithImpl(this._self, this._then);

  final BusinessModerationState _self;
  final $Res Function(BusinessModerationState) _then;

/// Create a copy of BusinessModerationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? items = null,Object? busyId = freezed,Object? error = freezed,}) {
  return _then(BusinessModerationState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<BusinessQueueItem>,busyId: freezed == busyId ? _self.busyId : busyId // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BusinessError?,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessModerationState].
extension BusinessModerationStatePatterns on BusinessModerationState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessModerationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessModerationState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessModerationState value)  $default,){
final _that = this;
switch (_that) {
case _BusinessModerationState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessModerationState value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessModerationState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  List<BusinessQueueItem> items,  String? busyId,  BusinessError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessModerationState() when $default != null:
return $default(_that.loading,_that.items,_that.busyId,_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  List<BusinessQueueItem> items,  String? busyId,  BusinessError? error)  $default,) {final _that = this;
switch (_that) {
case _BusinessModerationState():
return $default(_that.loading,_that.items,_that.busyId,_that.error);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  List<BusinessQueueItem> items,  String? busyId,  BusinessError? error)?  $default,) {final _that = this;
switch (_that) {
case _BusinessModerationState() when $default != null:
return $default(_that.loading,_that.items,_that.busyId,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _BusinessModerationState implements BusinessModerationState {
  const _BusinessModerationState({this.loading = true,  List<BusinessQueueItem> items = const [], this.busyId, this.error}): _items = items;
  

@override@JsonKey() final  bool loading;
 final  List<BusinessQueueItem> _items;
@override@JsonKey() List<BusinessQueueItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String? busyId;
@override final  BusinessError? error;

/// Create a copy of BusinessModerationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessModerationStateCopyWith<_BusinessModerationState> get copyWith => __$BusinessModerationStateCopyWithImpl<_BusinessModerationState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessModerationState&&(identical(other.loading, loading) || other.loading == loading)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.busyId, busyId) || other.busyId == busyId)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,const DeepCollectionEquality().hash(_items),busyId,error);
}

@override
String toString() {
    return 'BusinessModerationState(loading: $loading, items: $items, busyId: $busyId, error: $error)';
}


}

/// @nodoc
abstract mixin class _$BusinessModerationStateCopyWith<$Res> implements $BusinessModerationStateCopyWith<$Res> {
  factory _$BusinessModerationStateCopyWith(_BusinessModerationState value, $Res Function(_BusinessModerationState) _then) = __$BusinessModerationStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, List<BusinessQueueItem> items, String? busyId, BusinessError? error
});




}
/// @nodoc
class __$BusinessModerationStateCopyWithImpl<$Res>
    implements _$BusinessModerationStateCopyWith<$Res> {
  __$BusinessModerationStateCopyWithImpl(this._self, this._then);

  final _BusinessModerationState _self;
  final $Res Function(_BusinessModerationState) _then;

/// Create a copy of BusinessModerationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? items = null,Object? busyId = freezed,Object? error = freezed,}) {
  return _then(_BusinessModerationState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<BusinessQueueItem>,busyId: freezed == busyId ? _self.busyId : busyId // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BusinessError?,
  ));
}


}

/// @nodoc
mixin _$CategoryAdminState {

 bool get loading; List<BusinessCategory> get categories; BusinessError? get error;
/// Create a copy of CategoryAdminState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryAdminStateCopyWith<CategoryAdminState> get copyWith => _$CategoryAdminStateCopyWithImpl<CategoryAdminState>(this as CategoryAdminState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategoryAdminState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryAdminState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as CategoryAdminState;
  return Object.hash(runtimeType,_this.loading,const DeepCollectionEquality().hash(_this.categories),_this.error);
}

@override
String toString() {
  final _this = this as CategoryAdminState;
  return 'CategoryAdminState(loading: ${_this.loading}, categories: ${_this.categories}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $CategoryAdminStateCopyWith<$Res>  {
  factory $CategoryAdminStateCopyWith(CategoryAdminState value, $Res Function(CategoryAdminState) _then) = _$CategoryAdminStateCopyWithImpl;
@useResult
$Res call({
 bool loading, List<BusinessCategory> categories, BusinessError? error
});




}
/// @nodoc
class _$CategoryAdminStateCopyWithImpl<$Res>
    implements $CategoryAdminStateCopyWith<$Res> {
  _$CategoryAdminStateCopyWithImpl(this._self, this._then);

  final CategoryAdminState _self;
  final $Res Function(CategoryAdminState) _then;

/// Create a copy of CategoryAdminState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? categories = null,Object? error = freezed,}) {
  return _then(CategoryAdminState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<BusinessCategory>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BusinessError?,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryAdminState].
extension CategoryAdminStatePatterns on CategoryAdminState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryAdminState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryAdminState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryAdminState value)  $default,){
final _that = this;
switch (_that) {
case _CategoryAdminState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryAdminState value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryAdminState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  List<BusinessCategory> categories,  BusinessError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryAdminState() when $default != null:
return $default(_that.loading,_that.categories,_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  List<BusinessCategory> categories,  BusinessError? error)  $default,) {final _that = this;
switch (_that) {
case _CategoryAdminState():
return $default(_that.loading,_that.categories,_that.error);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  List<BusinessCategory> categories,  BusinessError? error)?  $default,) {final _that = this;
switch (_that) {
case _CategoryAdminState() when $default != null:
return $default(_that.loading,_that.categories,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryAdminState implements CategoryAdminState {
  const _CategoryAdminState({this.loading = true,  List<BusinessCategory> categories = const [], this.error}): _categories = categories;
  

@override@JsonKey() final  bool loading;
 final  List<BusinessCategory> _categories;
@override@JsonKey() List<BusinessCategory> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override final  BusinessError? error;

/// Create a copy of CategoryAdminState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryAdminStateCopyWith<_CategoryAdminState> get copyWith => __$CategoryAdminStateCopyWithImpl<_CategoryAdminState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryAdminState&&(identical(other.loading, loading) || other.loading == loading)&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,const DeepCollectionEquality().hash(_categories),error);
}

@override
String toString() {
    return 'CategoryAdminState(loading: $loading, categories: $categories, error: $error)';
}


}

/// @nodoc
abstract mixin class _$CategoryAdminStateCopyWith<$Res> implements $CategoryAdminStateCopyWith<$Res> {
  factory _$CategoryAdminStateCopyWith(_CategoryAdminState value, $Res Function(_CategoryAdminState) _then) = __$CategoryAdminStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, List<BusinessCategory> categories, BusinessError? error
});




}
/// @nodoc
class __$CategoryAdminStateCopyWithImpl<$Res>
    implements _$CategoryAdminStateCopyWith<$Res> {
  __$CategoryAdminStateCopyWithImpl(this._self, this._then);

  final _CategoryAdminState _self;
  final $Res Function(_CategoryAdminState) _then;

/// Create a copy of CategoryAdminState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? categories = null,Object? error = freezed,}) {
  return _then(_CategoryAdminState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<BusinessCategory>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BusinessError?,
  ));
}


}

// dart format on
