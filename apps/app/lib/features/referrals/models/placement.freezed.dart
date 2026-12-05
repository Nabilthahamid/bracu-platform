// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'placement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Placement {

 String? get referralId; String? get placementId; String? get studentName; String? get opportunityTitle; String? get organization; String? get alumniName; bool get isVerified; DateTime? get createdAt;
/// Create a copy of Placement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacementCopyWith<Placement> get copyWith => _$PlacementCopyWithImpl<Placement>(this as Placement, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Placement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Placement&&(identical(other.referralId, _this.referralId) || other.referralId == _this.referralId)&&(identical(other.placementId, _this.placementId) || other.placementId == _this.placementId)&&(identical(other.studentName, _this.studentName) || other.studentName == _this.studentName)&&(identical(other.opportunityTitle, _this.opportunityTitle) || other.opportunityTitle == _this.opportunityTitle)&&(identical(other.organization, _this.organization) || other.organization == _this.organization)&&(identical(other.alumniName, _this.alumniName) || other.alumniName == _this.alumniName)&&(identical(other.isVerified, _this.isVerified) || other.isVerified == _this.isVerified)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as Placement;
  return Object.hash(runtimeType,_this.referralId,_this.placementId,_this.studentName,_this.opportunityTitle,_this.organization,_this.alumniName,_this.isVerified,_this.createdAt);
}

@override
String toString() {
  final _this = this as Placement;
  return 'Placement(referralId: ${_this.referralId}, placementId: ${_this.placementId}, studentName: ${_this.studentName}, opportunityTitle: ${_this.opportunityTitle}, organization: ${_this.organization}, alumniName: ${_this.alumniName}, isVerified: ${_this.isVerified}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $PlacementCopyWith<$Res>  {
  factory $PlacementCopyWith(Placement value, $Res Function(Placement) _then) = _$PlacementCopyWithImpl;
@useResult
$Res call({
 String? referralId, String? placementId, String? studentName, String? opportunityTitle, String? organization, String? alumniName, bool isVerified, DateTime? createdAt
});




}
/// @nodoc
class _$PlacementCopyWithImpl<$Res>
    implements $PlacementCopyWith<$Res> {
  _$PlacementCopyWithImpl(this._self, this._then);

  final Placement _self;
  final $Res Function(Placement) _then;

/// Create a copy of Placement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? referralId = freezed,Object? placementId = freezed,Object? studentName = freezed,Object? opportunityTitle = freezed,Object? organization = freezed,Object? alumniName = freezed,Object? isVerified = null,Object? createdAt = freezed,}) {
  return _then(Placement(
referralId: freezed == referralId ? _self.referralId : referralId // ignore: cast_nullable_to_non_nullable
as String?,placementId: freezed == placementId ? _self.placementId : placementId // ignore: cast_nullable_to_non_nullable
as String?,studentName: freezed == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String?,opportunityTitle: freezed == opportunityTitle ? _self.opportunityTitle : opportunityTitle // ignore: cast_nullable_to_non_nullable
as String?,organization: freezed == organization ? _self.organization : organization // ignore: cast_nullable_to_non_nullable
as String?,alumniName: freezed == alumniName ? _self.alumniName : alumniName // ignore: cast_nullable_to_non_nullable
as String?,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Placement].
extension PlacementPatterns on Placement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Placement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Placement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Placement value)  $default,){
final _that = this;
switch (_that) {
case _Placement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Placement value)?  $default,){
final _that = this;
switch (_that) {
case _Placement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? referralId,  String? placementId,  String? studentName,  String? opportunityTitle,  String? organization,  String? alumniName,  bool isVerified,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Placement() when $default != null:
return $default(_that.referralId,_that.placementId,_that.studentName,_that.opportunityTitle,_that.organization,_that.alumniName,_that.isVerified,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? referralId,  String? placementId,  String? studentName,  String? opportunityTitle,  String? organization,  String? alumniName,  bool isVerified,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Placement():
return $default(_that.referralId,_that.placementId,_that.studentName,_that.opportunityTitle,_that.organization,_that.alumniName,_that.isVerified,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? referralId,  String? placementId,  String? studentName,  String? opportunityTitle,  String? organization,  String? alumniName,  bool isVerified,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Placement() when $default != null:
return $default(_that.referralId,_that.placementId,_that.studentName,_that.opportunityTitle,_that.organization,_that.alumniName,_that.isVerified,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _Placement implements Placement {
  const _Placement({this.referralId, this.placementId, this.studentName, this.opportunityTitle, this.organization, this.alumniName, this.isVerified = false, this.createdAt});
  

@override final  String? referralId;
@override final  String? placementId;
@override final  String? studentName;
@override final  String? opportunityTitle;
@override final  String? organization;
@override final  String? alumniName;
@override@JsonKey() final  bool isVerified;
@override final  DateTime? createdAt;

/// Create a copy of Placement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlacementCopyWith<_Placement> get copyWith => __$PlacementCopyWithImpl<_Placement>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Placement&&(identical(other.referralId, referralId) || other.referralId == referralId)&&(identical(other.placementId, placementId) || other.placementId == placementId)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.opportunityTitle, opportunityTitle) || other.opportunityTitle == opportunityTitle)&&(identical(other.organization, organization) || other.organization == organization)&&(identical(other.alumniName, alumniName) || other.alumniName == alumniName)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,referralId,placementId,studentName,opportunityTitle,organization,alumniName,isVerified,createdAt);
}

@override
String toString() {
    return 'Placement(referralId: $referralId, placementId: $placementId, studentName: $studentName, opportunityTitle: $opportunityTitle, organization: $organization, alumniName: $alumniName, isVerified: $isVerified, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PlacementCopyWith<$Res> implements $PlacementCopyWith<$Res> {
  factory _$PlacementCopyWith(_Placement value, $Res Function(_Placement) _then) = __$PlacementCopyWithImpl;
@override @useResult
$Res call({
 String? referralId, String? placementId, String? studentName, String? opportunityTitle, String? organization, String? alumniName, bool isVerified, DateTime? createdAt
});




}
/// @nodoc
class __$PlacementCopyWithImpl<$Res>
    implements _$PlacementCopyWith<$Res> {
  __$PlacementCopyWithImpl(this._self, this._then);

  final _Placement _self;
  final $Res Function(_Placement) _then;

/// Create a copy of Placement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? referralId = freezed,Object? placementId = freezed,Object? studentName = freezed,Object? opportunityTitle = freezed,Object? organization = freezed,Object? alumniName = freezed,Object? isVerified = null,Object? createdAt = freezed,}) {
  return _then(_Placement(
referralId: freezed == referralId ? _self.referralId : referralId // ignore: cast_nullable_to_non_nullable
as String?,placementId: freezed == placementId ? _self.placementId : placementId // ignore: cast_nullable_to_non_nullable
as String?,studentName: freezed == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String?,opportunityTitle: freezed == opportunityTitle ? _self.opportunityTitle : opportunityTitle // ignore: cast_nullable_to_non_nullable
as String?,organization: freezed == organization ? _self.organization : organization // ignore: cast_nullable_to_non_nullable
as String?,alumniName: freezed == alumniName ? _self.alumniName : alumniName // ignore: cast_nullable_to_non_nullable
as String?,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
