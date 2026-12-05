// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'queue_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QueueItem {

 String get id; OpportunityType get type; String get title; String? get organization; String? get description; String? get location; String? get applyUrl; String? get applyEmail; DateTime? get deadlineAt; PostStatus get status; double? get scamScore; Map<String, double> get signals; String? get posterName; int get reportCount; DateTime? get createdAt;
/// Create a copy of QueueItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QueueItemCopyWith<QueueItem> get copyWith => _$QueueItemCopyWithImpl<QueueItem>(this as QueueItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as QueueItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QueueItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.organization, _this.organization) || other.organization == _this.organization)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.applyUrl, _this.applyUrl) || other.applyUrl == _this.applyUrl)&&(identical(other.applyEmail, _this.applyEmail) || other.applyEmail == _this.applyEmail)&&(identical(other.deadlineAt, _this.deadlineAt) || other.deadlineAt == _this.deadlineAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.scamScore, _this.scamScore) || other.scamScore == _this.scamScore)&&const DeepCollectionEquality().equals(other.signals, _this.signals)&&(identical(other.posterName, _this.posterName) || other.posterName == _this.posterName)&&(identical(other.reportCount, _this.reportCount) || other.reportCount == _this.reportCount)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as QueueItem;
  return Object.hash(runtimeType,_this.id,_this.type,_this.title,_this.organization,_this.description,_this.location,_this.applyUrl,_this.applyEmail,_this.deadlineAt,_this.status,_this.scamScore,const DeepCollectionEquality().hash(_this.signals),_this.posterName,_this.reportCount,_this.createdAt);
}

@override
String toString() {
  final _this = this as QueueItem;
  return 'QueueItem(id: ${_this.id}, type: ${_this.type}, title: ${_this.title}, organization: ${_this.organization}, description: ${_this.description}, location: ${_this.location}, applyUrl: ${_this.applyUrl}, applyEmail: ${_this.applyEmail}, deadlineAt: ${_this.deadlineAt}, status: ${_this.status}, scamScore: ${_this.scamScore}, signals: ${_this.signals}, posterName: ${_this.posterName}, reportCount: ${_this.reportCount}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $QueueItemCopyWith<$Res>  {
  factory $QueueItemCopyWith(QueueItem value, $Res Function(QueueItem) _then) = _$QueueItemCopyWithImpl;
@useResult
$Res call({
 String id, OpportunityType type, String title, String? organization, String? description, String? location, String? applyUrl, String? applyEmail, DateTime? deadlineAt, PostStatus status, double? scamScore, Map<String, double> signals, String? posterName, int reportCount, DateTime? createdAt
});




}
/// @nodoc
class _$QueueItemCopyWithImpl<$Res>
    implements $QueueItemCopyWith<$Res> {
  _$QueueItemCopyWithImpl(this._self, this._then);

  final QueueItem _self;
  final $Res Function(QueueItem) _then;

/// Create a copy of QueueItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? title = null,Object? organization = freezed,Object? description = freezed,Object? location = freezed,Object? applyUrl = freezed,Object? applyEmail = freezed,Object? deadlineAt = freezed,Object? status = null,Object? scamScore = freezed,Object? signals = null,Object? posterName = freezed,Object? reportCount = null,Object? createdAt = freezed,}) {
  return _then(QueueItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OpportunityType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,organization: freezed == organization ? _self.organization : organization // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,applyUrl: freezed == applyUrl ? _self.applyUrl : applyUrl // ignore: cast_nullable_to_non_nullable
as String?,applyEmail: freezed == applyEmail ? _self.applyEmail : applyEmail // ignore: cast_nullable_to_non_nullable
as String?,deadlineAt: freezed == deadlineAt ? _self.deadlineAt : deadlineAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PostStatus,scamScore: freezed == scamScore ? _self.scamScore : scamScore // ignore: cast_nullable_to_non_nullable
as double?,signals: null == signals ? _self.signals : signals // ignore: cast_nullable_to_non_nullable
as Map<String, double>,posterName: freezed == posterName ? _self.posterName : posterName // ignore: cast_nullable_to_non_nullable
as String?,reportCount: null == reportCount ? _self.reportCount : reportCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [QueueItem].
extension QueueItemPatterns on QueueItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QueueItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QueueItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QueueItem value)  $default,){
final _that = this;
switch (_that) {
case _QueueItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QueueItem value)?  $default,){
final _that = this;
switch (_that) {
case _QueueItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  OpportunityType type,  String title,  String? organization,  String? description,  String? location,  String? applyUrl,  String? applyEmail,  DateTime? deadlineAt,  PostStatus status,  double? scamScore,  Map<String, double> signals,  String? posterName,  int reportCount,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QueueItem() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.organization,_that.description,_that.location,_that.applyUrl,_that.applyEmail,_that.deadlineAt,_that.status,_that.scamScore,_that.signals,_that.posterName,_that.reportCount,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  OpportunityType type,  String title,  String? organization,  String? description,  String? location,  String? applyUrl,  String? applyEmail,  DateTime? deadlineAt,  PostStatus status,  double? scamScore,  Map<String, double> signals,  String? posterName,  int reportCount,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _QueueItem():
return $default(_that.id,_that.type,_that.title,_that.organization,_that.description,_that.location,_that.applyUrl,_that.applyEmail,_that.deadlineAt,_that.status,_that.scamScore,_that.signals,_that.posterName,_that.reportCount,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  OpportunityType type,  String title,  String? organization,  String? description,  String? location,  String? applyUrl,  String? applyEmail,  DateTime? deadlineAt,  PostStatus status,  double? scamScore,  Map<String, double> signals,  String? posterName,  int reportCount,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _QueueItem() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.organization,_that.description,_that.location,_that.applyUrl,_that.applyEmail,_that.deadlineAt,_that.status,_that.scamScore,_that.signals,_that.posterName,_that.reportCount,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _QueueItem implements QueueItem {
  const _QueueItem({required this.id, required this.type, required this.title, this.organization, this.description, this.location, this.applyUrl, this.applyEmail, this.deadlineAt, this.status = PostStatus.pending, this.scamScore,  Map<String, double> signals = const {}, this.posterName, this.reportCount = 0, this.createdAt}): _signals = signals;
  

@override final  String id;
@override final  OpportunityType type;
@override final  String title;
@override final  String? organization;
@override final  String? description;
@override final  String? location;
@override final  String? applyUrl;
@override final  String? applyEmail;
@override final  DateTime? deadlineAt;
@override@JsonKey() final  PostStatus status;
@override final  double? scamScore;
 final  Map<String, double> _signals;
@override@JsonKey() Map<String, double> get signals {
  if (_signals is EqualUnmodifiableMapView) return _signals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_signals);
}

@override final  String? posterName;
@override@JsonKey() final  int reportCount;
@override final  DateTime? createdAt;

/// Create a copy of QueueItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QueueItemCopyWith<_QueueItem> get copyWith => __$QueueItemCopyWithImpl<_QueueItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QueueItem&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.organization, organization) || other.organization == organization)&&(identical(other.description, description) || other.description == description)&&(identical(other.location, location) || other.location == location)&&(identical(other.applyUrl, applyUrl) || other.applyUrl == applyUrl)&&(identical(other.applyEmail, applyEmail) || other.applyEmail == applyEmail)&&(identical(other.deadlineAt, deadlineAt) || other.deadlineAt == deadlineAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.scamScore, scamScore) || other.scamScore == scamScore)&&const DeepCollectionEquality().equals(other.signals, _signals)&&(identical(other.posterName, posterName) || other.posterName == posterName)&&(identical(other.reportCount, reportCount) || other.reportCount == reportCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,type,title,organization,description,location,applyUrl,applyEmail,deadlineAt,status,scamScore,const DeepCollectionEquality().hash(_signals),posterName,reportCount,createdAt);
}

@override
String toString() {
    return 'QueueItem(id: $id, type: $type, title: $title, organization: $organization, description: $description, location: $location, applyUrl: $applyUrl, applyEmail: $applyEmail, deadlineAt: $deadlineAt, status: $status, scamScore: $scamScore, signals: $signals, posterName: $posterName, reportCount: $reportCount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$QueueItemCopyWith<$Res> implements $QueueItemCopyWith<$Res> {
  factory _$QueueItemCopyWith(_QueueItem value, $Res Function(_QueueItem) _then) = __$QueueItemCopyWithImpl;
@override @useResult
$Res call({
 String id, OpportunityType type, String title, String? organization, String? description, String? location, String? applyUrl, String? applyEmail, DateTime? deadlineAt, PostStatus status, double? scamScore, Map<String, double> signals, String? posterName, int reportCount, DateTime? createdAt
});




}
/// @nodoc
class __$QueueItemCopyWithImpl<$Res>
    implements _$QueueItemCopyWith<$Res> {
  __$QueueItemCopyWithImpl(this._self, this._then);

  final _QueueItem _self;
  final $Res Function(_QueueItem) _then;

/// Create a copy of QueueItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? title = null,Object? organization = freezed,Object? description = freezed,Object? location = freezed,Object? applyUrl = freezed,Object? applyEmail = freezed,Object? deadlineAt = freezed,Object? status = null,Object? scamScore = freezed,Object? signals = null,Object? posterName = freezed,Object? reportCount = null,Object? createdAt = freezed,}) {
  return _then(_QueueItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OpportunityType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,organization: freezed == organization ? _self.organization : organization // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,applyUrl: freezed == applyUrl ? _self.applyUrl : applyUrl // ignore: cast_nullable_to_non_nullable
as String?,applyEmail: freezed == applyEmail ? _self.applyEmail : applyEmail // ignore: cast_nullable_to_non_nullable
as String?,deadlineAt: freezed == deadlineAt ? _self.deadlineAt : deadlineAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PostStatus,scamScore: freezed == scamScore ? _self.scamScore : scamScore // ignore: cast_nullable_to_non_nullable
as double?,signals: null == signals ? _self._signals : signals // ignore: cast_nullable_to_non_nullable
as Map<String, double>,posterName: freezed == posterName ? _self.posterName : posterName // ignore: cast_nullable_to_non_nullable
as String?,reportCount: null == reportCount ? _self.reportCount : reportCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
