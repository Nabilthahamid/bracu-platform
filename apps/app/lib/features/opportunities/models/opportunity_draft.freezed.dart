// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'opportunity_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OpportunityDraft {

 OpportunityType get type; String get title; String get organization; String get description; List<String> get skills; double? get minCgpa; String get degree; String get location; bool get isRemote; DateTime? get deadlineAt; String get applyUrl; String get applyEmail; bool get hasReferral;
/// Create a copy of OpportunityDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpportunityDraftCopyWith<OpportunityDraft> get copyWith => _$OpportunityDraftCopyWithImpl<OpportunityDraft>(this as OpportunityDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OpportunityDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpportunityDraft&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.organization, _this.organization) || other.organization == _this.organization)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.skills, _this.skills)&&(identical(other.minCgpa, _this.minCgpa) || other.minCgpa == _this.minCgpa)&&(identical(other.degree, _this.degree) || other.degree == _this.degree)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.isRemote, _this.isRemote) || other.isRemote == _this.isRemote)&&(identical(other.deadlineAt, _this.deadlineAt) || other.deadlineAt == _this.deadlineAt)&&(identical(other.applyUrl, _this.applyUrl) || other.applyUrl == _this.applyUrl)&&(identical(other.applyEmail, _this.applyEmail) || other.applyEmail == _this.applyEmail)&&(identical(other.hasReferral, _this.hasReferral) || other.hasReferral == _this.hasReferral));
}


@override
int get hashCode {
  final _this = this as OpportunityDraft;
  return Object.hash(runtimeType,_this.type,_this.title,_this.organization,_this.description,const DeepCollectionEquality().hash(_this.skills),_this.minCgpa,_this.degree,_this.location,_this.isRemote,_this.deadlineAt,_this.applyUrl,_this.applyEmail,_this.hasReferral);
}

@override
String toString() {
  final _this = this as OpportunityDraft;
  return 'OpportunityDraft(type: ${_this.type}, title: ${_this.title}, organization: ${_this.organization}, description: ${_this.description}, skills: ${_this.skills}, minCgpa: ${_this.minCgpa}, degree: ${_this.degree}, location: ${_this.location}, isRemote: ${_this.isRemote}, deadlineAt: ${_this.deadlineAt}, applyUrl: ${_this.applyUrl}, applyEmail: ${_this.applyEmail}, hasReferral: ${_this.hasReferral})';
}


}

/// @nodoc
abstract mixin class $OpportunityDraftCopyWith<$Res>  {
  factory $OpportunityDraftCopyWith(OpportunityDraft value, $Res Function(OpportunityDraft) _then) = _$OpportunityDraftCopyWithImpl;
@useResult
$Res call({
 OpportunityType type, String title, String organization, String description, List<String> skills, double? minCgpa, String degree, String location, bool isRemote, DateTime? deadlineAt, String applyUrl, String applyEmail, bool hasReferral
});




}
/// @nodoc
class _$OpportunityDraftCopyWithImpl<$Res>
    implements $OpportunityDraftCopyWith<$Res> {
  _$OpportunityDraftCopyWithImpl(this._self, this._then);

  final OpportunityDraft _self;
  final $Res Function(OpportunityDraft) _then;

/// Create a copy of OpportunityDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? title = null,Object? organization = null,Object? description = null,Object? skills = null,Object? minCgpa = freezed,Object? degree = null,Object? location = null,Object? isRemote = null,Object? deadlineAt = freezed,Object? applyUrl = null,Object? applyEmail = null,Object? hasReferral = null,}) {
  return _then(OpportunityDraft(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OpportunityType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,organization: null == organization ? _self.organization : organization // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as List<String>,minCgpa: freezed == minCgpa ? _self.minCgpa : minCgpa // ignore: cast_nullable_to_non_nullable
as double?,degree: null == degree ? _self.degree : degree // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,isRemote: null == isRemote ? _self.isRemote : isRemote // ignore: cast_nullable_to_non_nullable
as bool,deadlineAt: freezed == deadlineAt ? _self.deadlineAt : deadlineAt // ignore: cast_nullable_to_non_nullable
as DateTime?,applyUrl: null == applyUrl ? _self.applyUrl : applyUrl // ignore: cast_nullable_to_non_nullable
as String,applyEmail: null == applyEmail ? _self.applyEmail : applyEmail // ignore: cast_nullable_to_non_nullable
as String,hasReferral: null == hasReferral ? _self.hasReferral : hasReferral // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OpportunityDraft].
extension OpportunityDraftPatterns on OpportunityDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpportunityDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpportunityDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpportunityDraft value)  $default,){
final _that = this;
switch (_that) {
case _OpportunityDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpportunityDraft value)?  $default,){
final _that = this;
switch (_that) {
case _OpportunityDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OpportunityType type,  String title,  String organization,  String description,  List<String> skills,  double? minCgpa,  String degree,  String location,  bool isRemote,  DateTime? deadlineAt,  String applyUrl,  String applyEmail,  bool hasReferral)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpportunityDraft() when $default != null:
return $default(_that.type,_that.title,_that.organization,_that.description,_that.skills,_that.minCgpa,_that.degree,_that.location,_that.isRemote,_that.deadlineAt,_that.applyUrl,_that.applyEmail,_that.hasReferral);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OpportunityType type,  String title,  String organization,  String description,  List<String> skills,  double? minCgpa,  String degree,  String location,  bool isRemote,  DateTime? deadlineAt,  String applyUrl,  String applyEmail,  bool hasReferral)  $default,) {final _that = this;
switch (_that) {
case _OpportunityDraft():
return $default(_that.type,_that.title,_that.organization,_that.description,_that.skills,_that.minCgpa,_that.degree,_that.location,_that.isRemote,_that.deadlineAt,_that.applyUrl,_that.applyEmail,_that.hasReferral);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OpportunityType type,  String title,  String organization,  String description,  List<String> skills,  double? minCgpa,  String degree,  String location,  bool isRemote,  DateTime? deadlineAt,  String applyUrl,  String applyEmail,  bool hasReferral)?  $default,) {final _that = this;
switch (_that) {
case _OpportunityDraft() when $default != null:
return $default(_that.type,_that.title,_that.organization,_that.description,_that.skills,_that.minCgpa,_that.degree,_that.location,_that.isRemote,_that.deadlineAt,_that.applyUrl,_that.applyEmail,_that.hasReferral);case _:
  return null;

}
}

}

/// @nodoc


class _OpportunityDraft extends OpportunityDraft {
  const _OpportunityDraft({this.type = OpportunityType.job, this.title = '', this.organization = '', this.description = '',  List<String> skills = const [], this.minCgpa, this.degree = '', this.location = '', this.isRemote = false, this.deadlineAt, this.applyUrl = '', this.applyEmail = '', this.hasReferral = false}): _skills = skills,super._();
  

@override@JsonKey() final  OpportunityType type;
@override@JsonKey() final  String title;
@override@JsonKey() final  String organization;
@override@JsonKey() final  String description;
 final  List<String> _skills;
@override@JsonKey() List<String> get skills {
  if (_skills is EqualUnmodifiableListView) return _skills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skills);
}

@override final  double? minCgpa;
@override@JsonKey() final  String degree;
@override@JsonKey() final  String location;
@override@JsonKey() final  bool isRemote;
@override final  DateTime? deadlineAt;
@override@JsonKey() final  String applyUrl;
@override@JsonKey() final  String applyEmail;
@override@JsonKey() final  bool hasReferral;

/// Create a copy of OpportunityDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpportunityDraftCopyWith<_OpportunityDraft> get copyWith => __$OpportunityDraftCopyWithImpl<_OpportunityDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpportunityDraft&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.organization, organization) || other.organization == organization)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.skills, _skills)&&(identical(other.minCgpa, minCgpa) || other.minCgpa == minCgpa)&&(identical(other.degree, degree) || other.degree == degree)&&(identical(other.location, location) || other.location == location)&&(identical(other.isRemote, isRemote) || other.isRemote == isRemote)&&(identical(other.deadlineAt, deadlineAt) || other.deadlineAt == deadlineAt)&&(identical(other.applyUrl, applyUrl) || other.applyUrl == applyUrl)&&(identical(other.applyEmail, applyEmail) || other.applyEmail == applyEmail)&&(identical(other.hasReferral, hasReferral) || other.hasReferral == hasReferral));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,title,organization,description,const DeepCollectionEquality().hash(_skills),minCgpa,degree,location,isRemote,deadlineAt,applyUrl,applyEmail,hasReferral);
}

@override
String toString() {
    return 'OpportunityDraft(type: $type, title: $title, organization: $organization, description: $description, skills: $skills, minCgpa: $minCgpa, degree: $degree, location: $location, isRemote: $isRemote, deadlineAt: $deadlineAt, applyUrl: $applyUrl, applyEmail: $applyEmail, hasReferral: $hasReferral)';
}


}

/// @nodoc
abstract mixin class _$OpportunityDraftCopyWith<$Res> implements $OpportunityDraftCopyWith<$Res> {
  factory _$OpportunityDraftCopyWith(_OpportunityDraft value, $Res Function(_OpportunityDraft) _then) = __$OpportunityDraftCopyWithImpl;
@override @useResult
$Res call({
 OpportunityType type, String title, String organization, String description, List<String> skills, double? minCgpa, String degree, String location, bool isRemote, DateTime? deadlineAt, String applyUrl, String applyEmail, bool hasReferral
});




}
/// @nodoc
class __$OpportunityDraftCopyWithImpl<$Res>
    implements _$OpportunityDraftCopyWith<$Res> {
  __$OpportunityDraftCopyWithImpl(this._self, this._then);

  final _OpportunityDraft _self;
  final $Res Function(_OpportunityDraft) _then;

/// Create a copy of OpportunityDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? title = null,Object? organization = null,Object? description = null,Object? skills = null,Object? minCgpa = freezed,Object? degree = null,Object? location = null,Object? isRemote = null,Object? deadlineAt = freezed,Object? applyUrl = null,Object? applyEmail = null,Object? hasReferral = null,}) {
  return _then(_OpportunityDraft(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OpportunityType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,organization: null == organization ? _self.organization : organization // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,skills: null == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as List<String>,minCgpa: freezed == minCgpa ? _self.minCgpa : minCgpa // ignore: cast_nullable_to_non_nullable
as double?,degree: null == degree ? _self.degree : degree // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,isRemote: null == isRemote ? _self.isRemote : isRemote // ignore: cast_nullable_to_non_nullable
as bool,deadlineAt: freezed == deadlineAt ? _self.deadlineAt : deadlineAt // ignore: cast_nullable_to_non_nullable
as DateTime?,applyUrl: null == applyUrl ? _self.applyUrl : applyUrl // ignore: cast_nullable_to_non_nullable
as String,applyEmail: null == applyEmail ? _self.applyEmail : applyEmail // ignore: cast_nullable_to_non_nullable
as String,hasReferral: null == hasReferral ? _self.hasReferral : hasReferral // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
