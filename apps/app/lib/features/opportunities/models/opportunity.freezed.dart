// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'opportunity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Opportunity {

 String get id; OpportunityType get type; String get title; String? get organization; String? get description; List<String> get skills; double? get minCgpa; String? get degree; String? get location; bool? get isRemote; bool get hasReferral; DateTime? get deadlineAt; String? get applyUrl; String? get applyEmail; DateTime? get createdAt; bool get isMine; PostStatus get status; String? get rejectReason;
/// Create a copy of Opportunity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpportunityCopyWith<Opportunity> get copyWith => _$OpportunityCopyWithImpl<Opportunity>(this as Opportunity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Opportunity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Opportunity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.organization, _this.organization) || other.organization == _this.organization)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.skills, _this.skills)&&(identical(other.minCgpa, _this.minCgpa) || other.minCgpa == _this.minCgpa)&&(identical(other.degree, _this.degree) || other.degree == _this.degree)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.isRemote, _this.isRemote) || other.isRemote == _this.isRemote)&&(identical(other.hasReferral, _this.hasReferral) || other.hasReferral == _this.hasReferral)&&(identical(other.deadlineAt, _this.deadlineAt) || other.deadlineAt == _this.deadlineAt)&&(identical(other.applyUrl, _this.applyUrl) || other.applyUrl == _this.applyUrl)&&(identical(other.applyEmail, _this.applyEmail) || other.applyEmail == _this.applyEmail)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.isMine, _this.isMine) || other.isMine == _this.isMine)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.rejectReason, _this.rejectReason) || other.rejectReason == _this.rejectReason));
}


@override
int get hashCode {
  final _this = this as Opportunity;
  return Object.hash(runtimeType,_this.id,_this.type,_this.title,_this.organization,_this.description,const DeepCollectionEquality().hash(_this.skills),_this.minCgpa,_this.degree,_this.location,_this.isRemote,_this.hasReferral,_this.deadlineAt,_this.applyUrl,_this.applyEmail,_this.createdAt,_this.isMine,_this.status,_this.rejectReason);
}

@override
String toString() {
  final _this = this as Opportunity;
  return 'Opportunity(id: ${_this.id}, type: ${_this.type}, title: ${_this.title}, organization: ${_this.organization}, description: ${_this.description}, skills: ${_this.skills}, minCgpa: ${_this.minCgpa}, degree: ${_this.degree}, location: ${_this.location}, isRemote: ${_this.isRemote}, hasReferral: ${_this.hasReferral}, deadlineAt: ${_this.deadlineAt}, applyUrl: ${_this.applyUrl}, applyEmail: ${_this.applyEmail}, createdAt: ${_this.createdAt}, isMine: ${_this.isMine}, status: ${_this.status}, rejectReason: ${_this.rejectReason})';
}


}

/// @nodoc
abstract mixin class $OpportunityCopyWith<$Res>  {
  factory $OpportunityCopyWith(Opportunity value, $Res Function(Opportunity) _then) = _$OpportunityCopyWithImpl;
@useResult
$Res call({
 String id, OpportunityType type, String title, String? organization, String? description, List<String> skills, double? minCgpa, String? degree, String? location, bool? isRemote, bool hasReferral, DateTime? deadlineAt, String? applyUrl, String? applyEmail, DateTime? createdAt, bool isMine, PostStatus status, String? rejectReason
});




}
/// @nodoc
class _$OpportunityCopyWithImpl<$Res>
    implements $OpportunityCopyWith<$Res> {
  _$OpportunityCopyWithImpl(this._self, this._then);

  final Opportunity _self;
  final $Res Function(Opportunity) _then;

/// Create a copy of Opportunity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? title = null,Object? organization = freezed,Object? description = freezed,Object? skills = null,Object? minCgpa = freezed,Object? degree = freezed,Object? location = freezed,Object? isRemote = freezed,Object? hasReferral = null,Object? deadlineAt = freezed,Object? applyUrl = freezed,Object? applyEmail = freezed,Object? createdAt = freezed,Object? isMine = null,Object? status = null,Object? rejectReason = freezed,}) {
  return _then(Opportunity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OpportunityType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,organization: freezed == organization ? _self.organization : organization // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as List<String>,minCgpa: freezed == minCgpa ? _self.minCgpa : minCgpa // ignore: cast_nullable_to_non_nullable
as double?,degree: freezed == degree ? _self.degree : degree // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,isRemote: freezed == isRemote ? _self.isRemote : isRemote // ignore: cast_nullable_to_non_nullable
as bool?,hasReferral: null == hasReferral ? _self.hasReferral : hasReferral // ignore: cast_nullable_to_non_nullable
as bool,deadlineAt: freezed == deadlineAt ? _self.deadlineAt : deadlineAt // ignore: cast_nullable_to_non_nullable
as DateTime?,applyUrl: freezed == applyUrl ? _self.applyUrl : applyUrl // ignore: cast_nullable_to_non_nullable
as String?,applyEmail: freezed == applyEmail ? _self.applyEmail : applyEmail // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PostStatus,rejectReason: freezed == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Opportunity].
extension OpportunityPatterns on Opportunity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Opportunity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Opportunity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Opportunity value)  $default,){
final _that = this;
switch (_that) {
case _Opportunity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Opportunity value)?  $default,){
final _that = this;
switch (_that) {
case _Opportunity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  OpportunityType type,  String title,  String? organization,  String? description,  List<String> skills,  double? minCgpa,  String? degree,  String? location,  bool? isRemote,  bool hasReferral,  DateTime? deadlineAt,  String? applyUrl,  String? applyEmail,  DateTime? createdAt,  bool isMine,  PostStatus status,  String? rejectReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Opportunity() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.organization,_that.description,_that.skills,_that.minCgpa,_that.degree,_that.location,_that.isRemote,_that.hasReferral,_that.deadlineAt,_that.applyUrl,_that.applyEmail,_that.createdAt,_that.isMine,_that.status,_that.rejectReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  OpportunityType type,  String title,  String? organization,  String? description,  List<String> skills,  double? minCgpa,  String? degree,  String? location,  bool? isRemote,  bool hasReferral,  DateTime? deadlineAt,  String? applyUrl,  String? applyEmail,  DateTime? createdAt,  bool isMine,  PostStatus status,  String? rejectReason)  $default,) {final _that = this;
switch (_that) {
case _Opportunity():
return $default(_that.id,_that.type,_that.title,_that.organization,_that.description,_that.skills,_that.minCgpa,_that.degree,_that.location,_that.isRemote,_that.hasReferral,_that.deadlineAt,_that.applyUrl,_that.applyEmail,_that.createdAt,_that.isMine,_that.status,_that.rejectReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  OpportunityType type,  String title,  String? organization,  String? description,  List<String> skills,  double? minCgpa,  String? degree,  String? location,  bool? isRemote,  bool hasReferral,  DateTime? deadlineAt,  String? applyUrl,  String? applyEmail,  DateTime? createdAt,  bool isMine,  PostStatus status,  String? rejectReason)?  $default,) {final _that = this;
switch (_that) {
case _Opportunity() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.organization,_that.description,_that.skills,_that.minCgpa,_that.degree,_that.location,_that.isRemote,_that.hasReferral,_that.deadlineAt,_that.applyUrl,_that.applyEmail,_that.createdAt,_that.isMine,_that.status,_that.rejectReason);case _:
  return null;

}
}

}

/// @nodoc


class _Opportunity implements Opportunity {
  const _Opportunity({required this.id, required this.type, required this.title, this.organization, this.description,  List<String> skills = const [], this.minCgpa, this.degree, this.location, this.isRemote, this.hasReferral = false, this.deadlineAt, this.applyUrl, this.applyEmail, this.createdAt, this.isMine = false, this.status = PostStatus.approved, this.rejectReason}): _skills = skills;
  

@override final  String id;
@override final  OpportunityType type;
@override final  String title;
@override final  String? organization;
@override final  String? description;
 final  List<String> _skills;
@override@JsonKey() List<String> get skills {
  if (_skills is EqualUnmodifiableListView) return _skills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skills);
}

@override final  double? minCgpa;
@override final  String? degree;
@override final  String? location;
@override final  bool? isRemote;
@override@JsonKey() final  bool hasReferral;
@override final  DateTime? deadlineAt;
@override final  String? applyUrl;
@override final  String? applyEmail;
@override final  DateTime? createdAt;
@override@JsonKey() final  bool isMine;
@override@JsonKey() final  PostStatus status;
@override final  String? rejectReason;

/// Create a copy of Opportunity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpportunityCopyWith<_Opportunity> get copyWith => __$OpportunityCopyWithImpl<_Opportunity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Opportunity&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.organization, organization) || other.organization == organization)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.skills, _skills)&&(identical(other.minCgpa, minCgpa) || other.minCgpa == minCgpa)&&(identical(other.degree, degree) || other.degree == degree)&&(identical(other.location, location) || other.location == location)&&(identical(other.isRemote, isRemote) || other.isRemote == isRemote)&&(identical(other.hasReferral, hasReferral) || other.hasReferral == hasReferral)&&(identical(other.deadlineAt, deadlineAt) || other.deadlineAt == deadlineAt)&&(identical(other.applyUrl, applyUrl) || other.applyUrl == applyUrl)&&(identical(other.applyEmail, applyEmail) || other.applyEmail == applyEmail)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isMine, isMine) || other.isMine == isMine)&&(identical(other.status, status) || other.status == status)&&(identical(other.rejectReason, rejectReason) || other.rejectReason == rejectReason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,type,title,organization,description,const DeepCollectionEquality().hash(_skills),minCgpa,degree,location,isRemote,hasReferral,deadlineAt,applyUrl,applyEmail,createdAt,isMine,status,rejectReason);
}

@override
String toString() {
    return 'Opportunity(id: $id, type: $type, title: $title, organization: $organization, description: $description, skills: $skills, minCgpa: $minCgpa, degree: $degree, location: $location, isRemote: $isRemote, hasReferral: $hasReferral, deadlineAt: $deadlineAt, applyUrl: $applyUrl, applyEmail: $applyEmail, createdAt: $createdAt, isMine: $isMine, status: $status, rejectReason: $rejectReason)';
}


}

/// @nodoc
abstract mixin class _$OpportunityCopyWith<$Res> implements $OpportunityCopyWith<$Res> {
  factory _$OpportunityCopyWith(_Opportunity value, $Res Function(_Opportunity) _then) = __$OpportunityCopyWithImpl;
@override @useResult
$Res call({
 String id, OpportunityType type, String title, String? organization, String? description, List<String> skills, double? minCgpa, String? degree, String? location, bool? isRemote, bool hasReferral, DateTime? deadlineAt, String? applyUrl, String? applyEmail, DateTime? createdAt, bool isMine, PostStatus status, String? rejectReason
});




}
/// @nodoc
class __$OpportunityCopyWithImpl<$Res>
    implements _$OpportunityCopyWith<$Res> {
  __$OpportunityCopyWithImpl(this._self, this._then);

  final _Opportunity _self;
  final $Res Function(_Opportunity) _then;

/// Create a copy of Opportunity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? title = null,Object? organization = freezed,Object? description = freezed,Object? skills = null,Object? minCgpa = freezed,Object? degree = freezed,Object? location = freezed,Object? isRemote = freezed,Object? hasReferral = null,Object? deadlineAt = freezed,Object? applyUrl = freezed,Object? applyEmail = freezed,Object? createdAt = freezed,Object? isMine = null,Object? status = null,Object? rejectReason = freezed,}) {
  return _then(_Opportunity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OpportunityType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,organization: freezed == organization ? _self.organization : organization // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,skills: null == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as List<String>,minCgpa: freezed == minCgpa ? _self.minCgpa : minCgpa // ignore: cast_nullable_to_non_nullable
as double?,degree: freezed == degree ? _self.degree : degree // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,isRemote: freezed == isRemote ? _self.isRemote : isRemote // ignore: cast_nullable_to_non_nullable
as bool?,hasReferral: null == hasReferral ? _self.hasReferral : hasReferral // ignore: cast_nullable_to_non_nullable
as bool,deadlineAt: freezed == deadlineAt ? _self.deadlineAt : deadlineAt // ignore: cast_nullable_to_non_nullable
as DateTime?,applyUrl: freezed == applyUrl ? _self.applyUrl : applyUrl // ignore: cast_nullable_to_non_nullable
as String?,applyEmail: freezed == applyEmail ? _self.applyEmail : applyEmail // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PostStatus,rejectReason: freezed == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
