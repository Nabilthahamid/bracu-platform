// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'referral_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReferralRequest {

 String get id; String get opportunityId; String? get opportunityTitle; String? get organization; String? get alumniName; String? get studentName; String? get studentHeadline; String? get studentSummary; ReferralStatus get status; String? get message; String? get resumeFileId; DateTime? get createdAt; DateTime? get updatedAt; List<ReferralEvent> get events;
/// Create a copy of ReferralRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReferralRequestCopyWith<ReferralRequest> get copyWith => _$ReferralRequestCopyWithImpl<ReferralRequest>(this as ReferralRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReferralRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReferralRequest&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.opportunityId, _this.opportunityId) || other.opportunityId == _this.opportunityId)&&(identical(other.opportunityTitle, _this.opportunityTitle) || other.opportunityTitle == _this.opportunityTitle)&&(identical(other.organization, _this.organization) || other.organization == _this.organization)&&(identical(other.alumniName, _this.alumniName) || other.alumniName == _this.alumniName)&&(identical(other.studentName, _this.studentName) || other.studentName == _this.studentName)&&(identical(other.studentHeadline, _this.studentHeadline) || other.studentHeadline == _this.studentHeadline)&&(identical(other.studentSummary, _this.studentSummary) || other.studentSummary == _this.studentSummary)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.resumeFileId, _this.resumeFileId) || other.resumeFileId == _this.resumeFileId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&const DeepCollectionEquality().equals(other.events, _this.events));
}


@override
int get hashCode {
  final _this = this as ReferralRequest;
  return Object.hash(runtimeType,_this.id,_this.opportunityId,_this.opportunityTitle,_this.organization,_this.alumniName,_this.studentName,_this.studentHeadline,_this.studentSummary,_this.status,_this.message,_this.resumeFileId,_this.createdAt,_this.updatedAt,const DeepCollectionEquality().hash(_this.events));
}

@override
String toString() {
  final _this = this as ReferralRequest;
  return 'ReferralRequest(id: ${_this.id}, opportunityId: ${_this.opportunityId}, opportunityTitle: ${_this.opportunityTitle}, organization: ${_this.organization}, alumniName: ${_this.alumniName}, studentName: ${_this.studentName}, studentHeadline: ${_this.studentHeadline}, studentSummary: ${_this.studentSummary}, status: ${_this.status}, message: ${_this.message}, resumeFileId: ${_this.resumeFileId}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, events: ${_this.events})';
}


}

/// @nodoc
abstract mixin class $ReferralRequestCopyWith<$Res>  {
  factory $ReferralRequestCopyWith(ReferralRequest value, $Res Function(ReferralRequest) _then) = _$ReferralRequestCopyWithImpl;
@useResult
$Res call({
 String id, String opportunityId, String? opportunityTitle, String? organization, String? alumniName, String? studentName, String? studentHeadline, String? studentSummary, ReferralStatus status, String? message, String? resumeFileId, DateTime? createdAt, DateTime? updatedAt, List<ReferralEvent> events
});




}
/// @nodoc
class _$ReferralRequestCopyWithImpl<$Res>
    implements $ReferralRequestCopyWith<$Res> {
  _$ReferralRequestCopyWithImpl(this._self, this._then);

  final ReferralRequest _self;
  final $Res Function(ReferralRequest) _then;

/// Create a copy of ReferralRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? opportunityId = null,Object? opportunityTitle = freezed,Object? organization = freezed,Object? alumniName = freezed,Object? studentName = freezed,Object? studentHeadline = freezed,Object? studentSummary = freezed,Object? status = null,Object? message = freezed,Object? resumeFileId = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? events = null,}) {
  return _then(ReferralRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,opportunityId: null == opportunityId ? _self.opportunityId : opportunityId // ignore: cast_nullable_to_non_nullable
as String,opportunityTitle: freezed == opportunityTitle ? _self.opportunityTitle : opportunityTitle // ignore: cast_nullable_to_non_nullable
as String?,organization: freezed == organization ? _self.organization : organization // ignore: cast_nullable_to_non_nullable
as String?,alumniName: freezed == alumniName ? _self.alumniName : alumniName // ignore: cast_nullable_to_non_nullable
as String?,studentName: freezed == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String?,studentHeadline: freezed == studentHeadline ? _self.studentHeadline : studentHeadline // ignore: cast_nullable_to_non_nullable
as String?,studentSummary: freezed == studentSummary ? _self.studentSummary : studentSummary // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReferralStatus,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,resumeFileId: freezed == resumeFileId ? _self.resumeFileId : resumeFileId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as List<ReferralEvent>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReferralRequest].
extension ReferralRequestPatterns on ReferralRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReferralRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReferralRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReferralRequest value)  $default,){
final _that = this;
switch (_that) {
case _ReferralRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReferralRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ReferralRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String opportunityId,  String? opportunityTitle,  String? organization,  String? alumniName,  String? studentName,  String? studentHeadline,  String? studentSummary,  ReferralStatus status,  String? message,  String? resumeFileId,  DateTime? createdAt,  DateTime? updatedAt,  List<ReferralEvent> events)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReferralRequest() when $default != null:
return $default(_that.id,_that.opportunityId,_that.opportunityTitle,_that.organization,_that.alumniName,_that.studentName,_that.studentHeadline,_that.studentSummary,_that.status,_that.message,_that.resumeFileId,_that.createdAt,_that.updatedAt,_that.events);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String opportunityId,  String? opportunityTitle,  String? organization,  String? alumniName,  String? studentName,  String? studentHeadline,  String? studentSummary,  ReferralStatus status,  String? message,  String? resumeFileId,  DateTime? createdAt,  DateTime? updatedAt,  List<ReferralEvent> events)  $default,) {final _that = this;
switch (_that) {
case _ReferralRequest():
return $default(_that.id,_that.opportunityId,_that.opportunityTitle,_that.organization,_that.alumniName,_that.studentName,_that.studentHeadline,_that.studentSummary,_that.status,_that.message,_that.resumeFileId,_that.createdAt,_that.updatedAt,_that.events);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String opportunityId,  String? opportunityTitle,  String? organization,  String? alumniName,  String? studentName,  String? studentHeadline,  String? studentSummary,  ReferralStatus status,  String? message,  String? resumeFileId,  DateTime? createdAt,  DateTime? updatedAt,  List<ReferralEvent> events)?  $default,) {final _that = this;
switch (_that) {
case _ReferralRequest() when $default != null:
return $default(_that.id,_that.opportunityId,_that.opportunityTitle,_that.organization,_that.alumniName,_that.studentName,_that.studentHeadline,_that.studentSummary,_that.status,_that.message,_that.resumeFileId,_that.createdAt,_that.updatedAt,_that.events);case _:
  return null;

}
}

}

/// @nodoc


class _ReferralRequest implements ReferralRequest {
  const _ReferralRequest({required this.id, required this.opportunityId, this.opportunityTitle, this.organization, this.alumniName, this.studentName, this.studentHeadline, this.studentSummary, this.status = ReferralStatus.requested, this.message, this.resumeFileId, this.createdAt, this.updatedAt,  List<ReferralEvent> events = const []}): _events = events;
  

@override final  String id;
@override final  String opportunityId;
@override final  String? opportunityTitle;
@override final  String? organization;
@override final  String? alumniName;
@override final  String? studentName;
@override final  String? studentHeadline;
@override final  String? studentSummary;
@override@JsonKey() final  ReferralStatus status;
@override final  String? message;
@override final  String? resumeFileId;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;
 final  List<ReferralEvent> _events;
@override@JsonKey() List<ReferralEvent> get events {
  if (_events is EqualUnmodifiableListView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_events);
}


/// Create a copy of ReferralRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReferralRequestCopyWith<_ReferralRequest> get copyWith => __$ReferralRequestCopyWithImpl<_ReferralRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReferralRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.opportunityId, opportunityId) || other.opportunityId == opportunityId)&&(identical(other.opportunityTitle, opportunityTitle) || other.opportunityTitle == opportunityTitle)&&(identical(other.organization, organization) || other.organization == organization)&&(identical(other.alumniName, alumniName) || other.alumniName == alumniName)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.studentHeadline, studentHeadline) || other.studentHeadline == studentHeadline)&&(identical(other.studentSummary, studentSummary) || other.studentSummary == studentSummary)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.resumeFileId, resumeFileId) || other.resumeFileId == resumeFileId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.events, _events));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,opportunityId,opportunityTitle,organization,alumniName,studentName,studentHeadline,studentSummary,status,message,resumeFileId,createdAt,updatedAt,const DeepCollectionEquality().hash(_events));
}

@override
String toString() {
    return 'ReferralRequest(id: $id, opportunityId: $opportunityId, opportunityTitle: $opportunityTitle, organization: $organization, alumniName: $alumniName, studentName: $studentName, studentHeadline: $studentHeadline, studentSummary: $studentSummary, status: $status, message: $message, resumeFileId: $resumeFileId, createdAt: $createdAt, updatedAt: $updatedAt, events: $events)';
}


}

/// @nodoc
abstract mixin class _$ReferralRequestCopyWith<$Res> implements $ReferralRequestCopyWith<$Res> {
  factory _$ReferralRequestCopyWith(_ReferralRequest value, $Res Function(_ReferralRequest) _then) = __$ReferralRequestCopyWithImpl;
@override @useResult
$Res call({
 String id, String opportunityId, String? opportunityTitle, String? organization, String? alumniName, String? studentName, String? studentHeadline, String? studentSummary, ReferralStatus status, String? message, String? resumeFileId, DateTime? createdAt, DateTime? updatedAt, List<ReferralEvent> events
});




}
/// @nodoc
class __$ReferralRequestCopyWithImpl<$Res>
    implements _$ReferralRequestCopyWith<$Res> {
  __$ReferralRequestCopyWithImpl(this._self, this._then);

  final _ReferralRequest _self;
  final $Res Function(_ReferralRequest) _then;

/// Create a copy of ReferralRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? opportunityId = null,Object? opportunityTitle = freezed,Object? organization = freezed,Object? alumniName = freezed,Object? studentName = freezed,Object? studentHeadline = freezed,Object? studentSummary = freezed,Object? status = null,Object? message = freezed,Object? resumeFileId = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? events = null,}) {
  return _then(_ReferralRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,opportunityId: null == opportunityId ? _self.opportunityId : opportunityId // ignore: cast_nullable_to_non_nullable
as String,opportunityTitle: freezed == opportunityTitle ? _self.opportunityTitle : opportunityTitle // ignore: cast_nullable_to_non_nullable
as String?,organization: freezed == organization ? _self.organization : organization // ignore: cast_nullable_to_non_nullable
as String?,alumniName: freezed == alumniName ? _self.alumniName : alumniName // ignore: cast_nullable_to_non_nullable
as String?,studentName: freezed == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String?,studentHeadline: freezed == studentHeadline ? _self.studentHeadline : studentHeadline // ignore: cast_nullable_to_non_nullable
as String?,studentSummary: freezed == studentSummary ? _self.studentSummary : studentSummary // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReferralStatus,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,resumeFileId: freezed == resumeFileId ? _self.resumeFileId : resumeFileId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,events: null == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as List<ReferralEvent>,
  ));
}


}

// dart format on
