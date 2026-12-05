// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Profile {

 String get userId; String? get headline; String? get bio; int? get batchYear; String? get currentCity; String? get currentCountry; String? get linkedinUrl; String? get githubUrl; ProfileVisibility get visibility; bool get isAlumni;
/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileCopyWith<Profile> get copyWith => _$ProfileCopyWithImpl<Profile>(this as Profile, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Profile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Profile&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.headline, _this.headline) || other.headline == _this.headline)&&(identical(other.bio, _this.bio) || other.bio == _this.bio)&&(identical(other.batchYear, _this.batchYear) || other.batchYear == _this.batchYear)&&(identical(other.currentCity, _this.currentCity) || other.currentCity == _this.currentCity)&&(identical(other.currentCountry, _this.currentCountry) || other.currentCountry == _this.currentCountry)&&(identical(other.linkedinUrl, _this.linkedinUrl) || other.linkedinUrl == _this.linkedinUrl)&&(identical(other.githubUrl, _this.githubUrl) || other.githubUrl == _this.githubUrl)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&(identical(other.isAlumni, _this.isAlumni) || other.isAlumni == _this.isAlumni));
}


@override
int get hashCode {
  final _this = this as Profile;
  return Object.hash(runtimeType,_this.userId,_this.headline,_this.bio,_this.batchYear,_this.currentCity,_this.currentCountry,_this.linkedinUrl,_this.githubUrl,_this.visibility,_this.isAlumni);
}

@override
String toString() {
  final _this = this as Profile;
  return 'Profile(userId: ${_this.userId}, headline: ${_this.headline}, bio: ${_this.bio}, batchYear: ${_this.batchYear}, currentCity: ${_this.currentCity}, currentCountry: ${_this.currentCountry}, linkedinUrl: ${_this.linkedinUrl}, githubUrl: ${_this.githubUrl}, visibility: ${_this.visibility}, isAlumni: ${_this.isAlumni})';
}


}

/// @nodoc
abstract mixin class $ProfileCopyWith<$Res>  {
  factory $ProfileCopyWith(Profile value, $Res Function(Profile) _then) = _$ProfileCopyWithImpl;
@useResult
$Res call({
 String userId, String? headline, String? bio, int? batchYear, String? currentCity, String? currentCountry, String? linkedinUrl, String? githubUrl, ProfileVisibility visibility, bool isAlumni
});




}
/// @nodoc
class _$ProfileCopyWithImpl<$Res>
    implements $ProfileCopyWith<$Res> {
  _$ProfileCopyWithImpl(this._self, this._then);

  final Profile _self;
  final $Res Function(Profile) _then;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? headline = freezed,Object? bio = freezed,Object? batchYear = freezed,Object? currentCity = freezed,Object? currentCountry = freezed,Object? linkedinUrl = freezed,Object? githubUrl = freezed,Object? visibility = null,Object? isAlumni = null,}) {
  return _then(Profile(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,headline: freezed == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,batchYear: freezed == batchYear ? _self.batchYear : batchYear // ignore: cast_nullable_to_non_nullable
as int?,currentCity: freezed == currentCity ? _self.currentCity : currentCity // ignore: cast_nullable_to_non_nullable
as String?,currentCountry: freezed == currentCountry ? _self.currentCountry : currentCountry // ignore: cast_nullable_to_non_nullable
as String?,linkedinUrl: freezed == linkedinUrl ? _self.linkedinUrl : linkedinUrl // ignore: cast_nullable_to_non_nullable
as String?,githubUrl: freezed == githubUrl ? _self.githubUrl : githubUrl // ignore: cast_nullable_to_non_nullable
as String?,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as ProfileVisibility,isAlumni: null == isAlumni ? _self.isAlumni : isAlumni // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Profile].
extension ProfilePatterns on Profile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Profile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Profile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Profile value)  $default,){
final _that = this;
switch (_that) {
case _Profile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Profile value)?  $default,){
final _that = this;
switch (_that) {
case _Profile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String? headline,  String? bio,  int? batchYear,  String? currentCity,  String? currentCountry,  String? linkedinUrl,  String? githubUrl,  ProfileVisibility visibility,  bool isAlumni)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Profile() when $default != null:
return $default(_that.userId,_that.headline,_that.bio,_that.batchYear,_that.currentCity,_that.currentCountry,_that.linkedinUrl,_that.githubUrl,_that.visibility,_that.isAlumni);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String? headline,  String? bio,  int? batchYear,  String? currentCity,  String? currentCountry,  String? linkedinUrl,  String? githubUrl,  ProfileVisibility visibility,  bool isAlumni)  $default,) {final _that = this;
switch (_that) {
case _Profile():
return $default(_that.userId,_that.headline,_that.bio,_that.batchYear,_that.currentCity,_that.currentCountry,_that.linkedinUrl,_that.githubUrl,_that.visibility,_that.isAlumni);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String? headline,  String? bio,  int? batchYear,  String? currentCity,  String? currentCountry,  String? linkedinUrl,  String? githubUrl,  ProfileVisibility visibility,  bool isAlumni)?  $default,) {final _that = this;
switch (_that) {
case _Profile() when $default != null:
return $default(_that.userId,_that.headline,_that.bio,_that.batchYear,_that.currentCity,_that.currentCountry,_that.linkedinUrl,_that.githubUrl,_that.visibility,_that.isAlumni);case _:
  return null;

}
}

}

/// @nodoc


class _Profile implements Profile {
  const _Profile({required this.userId, this.headline, this.bio, this.batchYear, this.currentCity, this.currentCountry, this.linkedinUrl, this.githubUrl, this.visibility = ProfileVisibility.bracuOnly, this.isAlumni = false});
  

@override final  String userId;
@override final  String? headline;
@override final  String? bio;
@override final  int? batchYear;
@override final  String? currentCity;
@override final  String? currentCountry;
@override final  String? linkedinUrl;
@override final  String? githubUrl;
@override@JsonKey() final  ProfileVisibility visibility;
@override@JsonKey() final  bool isAlumni;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileCopyWith<_Profile> get copyWith => __$ProfileCopyWithImpl<_Profile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Profile&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.batchYear, batchYear) || other.batchYear == batchYear)&&(identical(other.currentCity, currentCity) || other.currentCity == currentCity)&&(identical(other.currentCountry, currentCountry) || other.currentCountry == currentCountry)&&(identical(other.linkedinUrl, linkedinUrl) || other.linkedinUrl == linkedinUrl)&&(identical(other.githubUrl, githubUrl) || other.githubUrl == githubUrl)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.isAlumni, isAlumni) || other.isAlumni == isAlumni));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userId,headline,bio,batchYear,currentCity,currentCountry,linkedinUrl,githubUrl,visibility,isAlumni);
}

@override
String toString() {
    return 'Profile(userId: $userId, headline: $headline, bio: $bio, batchYear: $batchYear, currentCity: $currentCity, currentCountry: $currentCountry, linkedinUrl: $linkedinUrl, githubUrl: $githubUrl, visibility: $visibility, isAlumni: $isAlumni)';
}


}

/// @nodoc
abstract mixin class _$ProfileCopyWith<$Res> implements $ProfileCopyWith<$Res> {
  factory _$ProfileCopyWith(_Profile value, $Res Function(_Profile) _then) = __$ProfileCopyWithImpl;
@override @useResult
$Res call({
 String userId, String? headline, String? bio, int? batchYear, String? currentCity, String? currentCountry, String? linkedinUrl, String? githubUrl, ProfileVisibility visibility, bool isAlumni
});




}
/// @nodoc
class __$ProfileCopyWithImpl<$Res>
    implements _$ProfileCopyWith<$Res> {
  __$ProfileCopyWithImpl(this._self, this._then);

  final _Profile _self;
  final $Res Function(_Profile) _then;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? headline = freezed,Object? bio = freezed,Object? batchYear = freezed,Object? currentCity = freezed,Object? currentCountry = freezed,Object? linkedinUrl = freezed,Object? githubUrl = freezed,Object? visibility = null,Object? isAlumni = null,}) {
  return _then(_Profile(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,headline: freezed == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,batchYear: freezed == batchYear ? _self.batchYear : batchYear // ignore: cast_nullable_to_non_nullable
as int?,currentCity: freezed == currentCity ? _self.currentCity : currentCity // ignore: cast_nullable_to_non_nullable
as String?,currentCountry: freezed == currentCountry ? _self.currentCountry : currentCountry // ignore: cast_nullable_to_non_nullable
as String?,linkedinUrl: freezed == linkedinUrl ? _self.linkedinUrl : linkedinUrl // ignore: cast_nullable_to_non_nullable
as String?,githubUrl: freezed == githubUrl ? _self.githubUrl : githubUrl // ignore: cast_nullable_to_non_nullable
as String?,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as ProfileVisibility,isAlumni: null == isAlumni ? _self.isAlumni : isAlumni // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$EducationEntry {

 String get id; String? get institution; String? get degree; String? get field; int? get startYear; int? get endYear;
/// Create a copy of EducationEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EducationEntryCopyWith<EducationEntry> get copyWith => _$EducationEntryCopyWithImpl<EducationEntry>(this as EducationEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EducationEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EducationEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.institution, _this.institution) || other.institution == _this.institution)&&(identical(other.degree, _this.degree) || other.degree == _this.degree)&&(identical(other.field, _this.field) || other.field == _this.field)&&(identical(other.startYear, _this.startYear) || other.startYear == _this.startYear)&&(identical(other.endYear, _this.endYear) || other.endYear == _this.endYear));
}


@override
int get hashCode {
  final _this = this as EducationEntry;
  return Object.hash(runtimeType,_this.id,_this.institution,_this.degree,_this.field,_this.startYear,_this.endYear);
}

@override
String toString() {
  final _this = this as EducationEntry;
  return 'EducationEntry(id: ${_this.id}, institution: ${_this.institution}, degree: ${_this.degree}, field: ${_this.field}, startYear: ${_this.startYear}, endYear: ${_this.endYear})';
}


}

/// @nodoc
abstract mixin class $EducationEntryCopyWith<$Res>  {
  factory $EducationEntryCopyWith(EducationEntry value, $Res Function(EducationEntry) _then) = _$EducationEntryCopyWithImpl;
@useResult
$Res call({
 String id, String? institution, String? degree, String? field, int? startYear, int? endYear
});




}
/// @nodoc
class _$EducationEntryCopyWithImpl<$Res>
    implements $EducationEntryCopyWith<$Res> {
  _$EducationEntryCopyWithImpl(this._self, this._then);

  final EducationEntry _self;
  final $Res Function(EducationEntry) _then;

/// Create a copy of EducationEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? institution = freezed,Object? degree = freezed,Object? field = freezed,Object? startYear = freezed,Object? endYear = freezed,}) {
  return _then(EducationEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,institution: freezed == institution ? _self.institution : institution // ignore: cast_nullable_to_non_nullable
as String?,degree: freezed == degree ? _self.degree : degree // ignore: cast_nullable_to_non_nullable
as String?,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,startYear: freezed == startYear ? _self.startYear : startYear // ignore: cast_nullable_to_non_nullable
as int?,endYear: freezed == endYear ? _self.endYear : endYear // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [EducationEntry].
extension EducationEntryPatterns on EducationEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EducationEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EducationEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EducationEntry value)  $default,){
final _that = this;
switch (_that) {
case _EducationEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EducationEntry value)?  $default,){
final _that = this;
switch (_that) {
case _EducationEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? institution,  String? degree,  String? field,  int? startYear,  int? endYear)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EducationEntry() when $default != null:
return $default(_that.id,_that.institution,_that.degree,_that.field,_that.startYear,_that.endYear);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? institution,  String? degree,  String? field,  int? startYear,  int? endYear)  $default,) {final _that = this;
switch (_that) {
case _EducationEntry():
return $default(_that.id,_that.institution,_that.degree,_that.field,_that.startYear,_that.endYear);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? institution,  String? degree,  String? field,  int? startYear,  int? endYear)?  $default,) {final _that = this;
switch (_that) {
case _EducationEntry() when $default != null:
return $default(_that.id,_that.institution,_that.degree,_that.field,_that.startYear,_that.endYear);case _:
  return null;

}
}

}

/// @nodoc


class _EducationEntry implements EducationEntry {
  const _EducationEntry({required this.id, this.institution, this.degree, this.field, this.startYear, this.endYear});
  

@override final  String id;
@override final  String? institution;
@override final  String? degree;
@override final  String? field;
@override final  int? startYear;
@override final  int? endYear;

/// Create a copy of EducationEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EducationEntryCopyWith<_EducationEntry> get copyWith => __$EducationEntryCopyWithImpl<_EducationEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EducationEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.institution, institution) || other.institution == institution)&&(identical(other.degree, degree) || other.degree == degree)&&(identical(other.field, field) || other.field == field)&&(identical(other.startYear, startYear) || other.startYear == startYear)&&(identical(other.endYear, endYear) || other.endYear == endYear));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,institution,degree,field,startYear,endYear);
}

@override
String toString() {
    return 'EducationEntry(id: $id, institution: $institution, degree: $degree, field: $field, startYear: $startYear, endYear: $endYear)';
}


}

/// @nodoc
abstract mixin class _$EducationEntryCopyWith<$Res> implements $EducationEntryCopyWith<$Res> {
  factory _$EducationEntryCopyWith(_EducationEntry value, $Res Function(_EducationEntry) _then) = __$EducationEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String? institution, String? degree, String? field, int? startYear, int? endYear
});




}
/// @nodoc
class __$EducationEntryCopyWithImpl<$Res>
    implements _$EducationEntryCopyWith<$Res> {
  __$EducationEntryCopyWithImpl(this._self, this._then);

  final _EducationEntry _self;
  final $Res Function(_EducationEntry) _then;

/// Create a copy of EducationEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? institution = freezed,Object? degree = freezed,Object? field = freezed,Object? startYear = freezed,Object? endYear = freezed,}) {
  return _then(_EducationEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,institution: freezed == institution ? _self.institution : institution // ignore: cast_nullable_to_non_nullable
as String?,degree: freezed == degree ? _self.degree : degree // ignore: cast_nullable_to_non_nullable
as String?,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,startYear: freezed == startYear ? _self.startYear : startYear // ignore: cast_nullable_to_non_nullable
as int?,endYear: freezed == endYear ? _self.endYear : endYear // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$WorkEntry {

 String get id; String? get title; String? get companyName; bool get isCurrent; String? get description;
/// Create a copy of WorkEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkEntryCopyWith<WorkEntry> get copyWith => _$WorkEntryCopyWithImpl<WorkEntry>(this as WorkEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.isCurrent, _this.isCurrent) || other.isCurrent == _this.isCurrent)&&(identical(other.description, _this.description) || other.description == _this.description));
}


@override
int get hashCode {
  final _this = this as WorkEntry;
  return Object.hash(runtimeType,_this.id,_this.title,_this.companyName,_this.isCurrent,_this.description);
}

@override
String toString() {
  final _this = this as WorkEntry;
  return 'WorkEntry(id: ${_this.id}, title: ${_this.title}, companyName: ${_this.companyName}, isCurrent: ${_this.isCurrent}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $WorkEntryCopyWith<$Res>  {
  factory $WorkEntryCopyWith(WorkEntry value, $Res Function(WorkEntry) _then) = _$WorkEntryCopyWithImpl;
@useResult
$Res call({
 String id, String? title, String? companyName, bool isCurrent, String? description
});




}
/// @nodoc
class _$WorkEntryCopyWithImpl<$Res>
    implements $WorkEntryCopyWith<$Res> {
  _$WorkEntryCopyWithImpl(this._self, this._then);

  final WorkEntry _self;
  final $Res Function(WorkEntry) _then;

/// Create a copy of WorkEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = freezed,Object? companyName = freezed,Object? isCurrent = null,Object? description = freezed,}) {
  return _then(WorkEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkEntry].
extension WorkEntryPatterns on WorkEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkEntry value)  $default,){
final _that = this;
switch (_that) {
case _WorkEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkEntry value)?  $default,){
final _that = this;
switch (_that) {
case _WorkEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? title,  String? companyName,  bool isCurrent,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkEntry() when $default != null:
return $default(_that.id,_that.title,_that.companyName,_that.isCurrent,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? title,  String? companyName,  bool isCurrent,  String? description)  $default,) {final _that = this;
switch (_that) {
case _WorkEntry():
return $default(_that.id,_that.title,_that.companyName,_that.isCurrent,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? title,  String? companyName,  bool isCurrent,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _WorkEntry() when $default != null:
return $default(_that.id,_that.title,_that.companyName,_that.isCurrent,_that.description);case _:
  return null;

}
}

}

/// @nodoc


class _WorkEntry implements WorkEntry {
  const _WorkEntry({required this.id, this.title, this.companyName, this.isCurrent = false, this.description});
  

@override final  String id;
@override final  String? title;
@override final  String? companyName;
@override@JsonKey() final  bool isCurrent;
@override final  String? description;

/// Create a copy of WorkEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkEntryCopyWith<_WorkEntry> get copyWith => __$WorkEntryCopyWithImpl<_WorkEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.isCurrent, isCurrent) || other.isCurrent == isCurrent)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,companyName,isCurrent,description);
}

@override
String toString() {
    return 'WorkEntry(id: $id, title: $title, companyName: $companyName, isCurrent: $isCurrent, description: $description)';
}


}

/// @nodoc
abstract mixin class _$WorkEntryCopyWith<$Res> implements $WorkEntryCopyWith<$Res> {
  factory _$WorkEntryCopyWith(_WorkEntry value, $Res Function(_WorkEntry) _then) = __$WorkEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String? title, String? companyName, bool isCurrent, String? description
});




}
/// @nodoc
class __$WorkEntryCopyWithImpl<$Res>
    implements _$WorkEntryCopyWith<$Res> {
  __$WorkEntryCopyWithImpl(this._self, this._then);

  final _WorkEntry _self;
  final $Res Function(_WorkEntry) _then;

/// Create a copy of WorkEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = freezed,Object? companyName = freezed,Object? isCurrent = null,Object? description = freezed,}) {
  return _then(_WorkEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$Skill {

 String get id; String get name;
/// Create a copy of Skill
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkillCopyWith<Skill> get copyWith => _$SkillCopyWithImpl<Skill>(this as Skill, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Skill;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Skill&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}


@override
int get hashCode {
  final _this = this as Skill;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as Skill;
  return 'Skill(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $SkillCopyWith<$Res>  {
  factory $SkillCopyWith(Skill value, $Res Function(Skill) _then) = _$SkillCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$SkillCopyWithImpl<$Res>
    implements $SkillCopyWith<$Res> {
  _$SkillCopyWithImpl(this._self, this._then);

  final Skill _self;
  final $Res Function(Skill) _then;

/// Create a copy of Skill
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(Skill(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Skill].
extension SkillPatterns on Skill {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Skill value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Skill() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Skill value)  $default,){
final _that = this;
switch (_that) {
case _Skill():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Skill value)?  $default,){
final _that = this;
switch (_that) {
case _Skill() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Skill() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _Skill():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _Skill() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _Skill implements Skill {
  const _Skill({required this.id, required this.name});
  

@override final  String id;
@override final  String name;

/// Create a copy of Skill
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkillCopyWith<_Skill> get copyWith => __$SkillCopyWithImpl<_Skill>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Skill&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'Skill(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$SkillCopyWith<$Res> implements $SkillCopyWith<$Res> {
  factory _$SkillCopyWith(_Skill value, $Res Function(_Skill) _then) = __$SkillCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$SkillCopyWithImpl<$Res>
    implements _$SkillCopyWith<$Res> {
  __$SkillCopyWithImpl(this._self, this._then);

  final _Skill _self;
  final $Res Function(_Skill) _then;

/// Create a copy of Skill
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_Skill(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$UserSkill {

 Skill get skill; int? get level;
/// Create a copy of UserSkill
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserSkillCopyWith<UserSkill> get copyWith => _$UserSkillCopyWithImpl<UserSkill>(this as UserSkill, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UserSkill;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserSkill&&(identical(other.skill, _this.skill) || other.skill == _this.skill)&&(identical(other.level, _this.level) || other.level == _this.level));
}


@override
int get hashCode {
  final _this = this as UserSkill;
  return Object.hash(runtimeType,_this.skill,_this.level);
}

@override
String toString() {
  final _this = this as UserSkill;
  return 'UserSkill(skill: ${_this.skill}, level: ${_this.level})';
}


}

/// @nodoc
abstract mixin class $UserSkillCopyWith<$Res>  {
  factory $UserSkillCopyWith(UserSkill value, $Res Function(UserSkill) _then) = _$UserSkillCopyWithImpl;
@useResult
$Res call({
 Skill skill, int? level
});


$SkillCopyWith<$Res> get skill;

}
/// @nodoc
class _$UserSkillCopyWithImpl<$Res>
    implements $UserSkillCopyWith<$Res> {
  _$UserSkillCopyWithImpl(this._self, this._then);

  final UserSkill _self;
  final $Res Function(UserSkill) _then;

/// Create a copy of UserSkill
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? skill = null,Object? level = freezed,}) {
  return _then(UserSkill(
skill: null == skill ? _self.skill : skill // ignore: cast_nullable_to_non_nullable
as Skill,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of UserSkill
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SkillCopyWith<$Res> get skill {
  
  return $SkillCopyWith<$Res>(_self.skill, (value) {
    return _then(_self.copyWith(skill: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserSkill].
extension UserSkillPatterns on UserSkill {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserSkill value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserSkill() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserSkill value)  $default,){
final _that = this;
switch (_that) {
case _UserSkill():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserSkill value)?  $default,){
final _that = this;
switch (_that) {
case _UserSkill() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Skill skill,  int? level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserSkill() when $default != null:
return $default(_that.skill,_that.level);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Skill skill,  int? level)  $default,) {final _that = this;
switch (_that) {
case _UserSkill():
return $default(_that.skill,_that.level);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Skill skill,  int? level)?  $default,) {final _that = this;
switch (_that) {
case _UserSkill() when $default != null:
return $default(_that.skill,_that.level);case _:
  return null;

}
}

}

/// @nodoc


class _UserSkill implements UserSkill {
  const _UserSkill({required this.skill, this.level});
  

@override final  Skill skill;
@override final  int? level;

/// Create a copy of UserSkill
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserSkillCopyWith<_UserSkill> get copyWith => __$UserSkillCopyWithImpl<_UserSkill>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserSkill&&(identical(other.skill, skill) || other.skill == skill)&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode {
    return Object.hash(runtimeType,skill,level);
}

@override
String toString() {
    return 'UserSkill(skill: $skill, level: $level)';
}


}

/// @nodoc
abstract mixin class _$UserSkillCopyWith<$Res> implements $UserSkillCopyWith<$Res> {
  factory _$UserSkillCopyWith(_UserSkill value, $Res Function(_UserSkill) _then) = __$UserSkillCopyWithImpl;
@override @useResult
$Res call({
 Skill skill, int? level
});


@override $SkillCopyWith<$Res> get skill;

}
/// @nodoc
class __$UserSkillCopyWithImpl<$Res>
    implements _$UserSkillCopyWith<$Res> {
  __$UserSkillCopyWithImpl(this._self, this._then);

  final _UserSkill _self;
  final $Res Function(_UserSkill) _then;

/// Create a copy of UserSkill
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? skill = null,Object? level = freezed,}) {
  return _then(_UserSkill(
skill: null == skill ? _self.skill : skill // ignore: cast_nullable_to_non_nullable
as Skill,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of UserSkill
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SkillCopyWith<$Res> get skill {
  
  return $SkillCopyWith<$Res>(_self.skill, (value) {
    return _then(_self.copyWith(skill: value));
  });
}
}

/// @nodoc
mixin _$ProfileState {

 bool get loading; bool get saving; bool get saved; Profile? get profile; List<EducationEntry> get education; List<WorkEntry> get work; List<UserSkill> get skills; List<Skill> get catalog; DataFailure? get failure; ProfileFieldError? get fieldError;
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileStateCopyWith<ProfileState> get copyWith => _$ProfileStateCopyWithImpl<ProfileState>(this as ProfileState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProfileState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.saving, _this.saving) || other.saving == _this.saving)&&(identical(other.saved, _this.saved) || other.saved == _this.saved)&&(identical(other.profile, _this.profile) || other.profile == _this.profile)&&const DeepCollectionEquality().equals(other.education, _this.education)&&const DeepCollectionEquality().equals(other.work, _this.work)&&const DeepCollectionEquality().equals(other.skills, _this.skills)&&const DeepCollectionEquality().equals(other.catalog, _this.catalog)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.fieldError, _this.fieldError) || other.fieldError == _this.fieldError));
}


@override
int get hashCode {
  final _this = this as ProfileState;
  return Object.hash(runtimeType,_this.loading,_this.saving,_this.saved,_this.profile,const DeepCollectionEquality().hash(_this.education),const DeepCollectionEquality().hash(_this.work),const DeepCollectionEquality().hash(_this.skills),const DeepCollectionEquality().hash(_this.catalog),_this.failure,_this.fieldError);
}

@override
String toString() {
  final _this = this as ProfileState;
  return 'ProfileState(loading: ${_this.loading}, saving: ${_this.saving}, saved: ${_this.saved}, profile: ${_this.profile}, education: ${_this.education}, work: ${_this.work}, skills: ${_this.skills}, catalog: ${_this.catalog}, failure: ${_this.failure}, fieldError: ${_this.fieldError})';
}


}

/// @nodoc
abstract mixin class $ProfileStateCopyWith<$Res>  {
  factory $ProfileStateCopyWith(ProfileState value, $Res Function(ProfileState) _then) = _$ProfileStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool saving, bool saved, Profile? profile, List<EducationEntry> education, List<WorkEntry> work, List<UserSkill> skills, List<Skill> catalog, DataFailure? failure, ProfileFieldError? fieldError
});


$ProfileCopyWith<$Res>? get profile;

}
/// @nodoc
class _$ProfileStateCopyWithImpl<$Res>
    implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._self, this._then);

  final ProfileState _self;
  final $Res Function(ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? saving = null,Object? saved = null,Object? profile = freezed,Object? education = null,Object? work = null,Object? skills = null,Object? catalog = null,Object? failure = freezed,Object? fieldError = freezed,}) {
  return _then(ProfileState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile?,education: null == education ? _self.education : education // ignore: cast_nullable_to_non_nullable
as List<EducationEntry>,work: null == work ? _self.work : work // ignore: cast_nullable_to_non_nullable
as List<WorkEntry>,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as List<UserSkill>,catalog: null == catalog ? _self.catalog : catalog // ignore: cast_nullable_to_non_nullable
as List<Skill>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,fieldError: freezed == fieldError ? _self.fieldError : fieldError // ignore: cast_nullable_to_non_nullable
as ProfileFieldError?,
  ));
}
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res>? get profile {
    if (_self.profile == null) {
    return null;
  }

  return $ProfileCopyWith<$Res>(_self.profile!, (value) {
    return _then(_self.copyWith(profile: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileState value)  $default,){
final _that = this;
switch (_that) {
case _ProfileState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileState value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool saving,  bool saved,  Profile? profile,  List<EducationEntry> education,  List<WorkEntry> work,  List<UserSkill> skills,  List<Skill> catalog,  DataFailure? failure,  ProfileFieldError? fieldError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.loading,_that.saving,_that.saved,_that.profile,_that.education,_that.work,_that.skills,_that.catalog,_that.failure,_that.fieldError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool saving,  bool saved,  Profile? profile,  List<EducationEntry> education,  List<WorkEntry> work,  List<UserSkill> skills,  List<Skill> catalog,  DataFailure? failure,  ProfileFieldError? fieldError)  $default,) {final _that = this;
switch (_that) {
case _ProfileState():
return $default(_that.loading,_that.saving,_that.saved,_that.profile,_that.education,_that.work,_that.skills,_that.catalog,_that.failure,_that.fieldError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool saving,  bool saved,  Profile? profile,  List<EducationEntry> education,  List<WorkEntry> work,  List<UserSkill> skills,  List<Skill> catalog,  DataFailure? failure,  ProfileFieldError? fieldError)?  $default,) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.loading,_that.saving,_that.saved,_that.profile,_that.education,_that.work,_that.skills,_that.catalog,_that.failure,_that.fieldError);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileState implements ProfileState {
  const _ProfileState({this.loading = true, this.saving = false, this.saved = false, this.profile,  List<EducationEntry> education = const [],  List<WorkEntry> work = const [],  List<UserSkill> skills = const [],  List<Skill> catalog = const [], this.failure, this.fieldError}): _education = education,_work = work,_skills = skills,_catalog = catalog;
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool saving;
@override@JsonKey() final  bool saved;
@override final  Profile? profile;
 final  List<EducationEntry> _education;
@override@JsonKey() List<EducationEntry> get education {
  if (_education is EqualUnmodifiableListView) return _education;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_education);
}

 final  List<WorkEntry> _work;
@override@JsonKey() List<WorkEntry> get work {
  if (_work is EqualUnmodifiableListView) return _work;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_work);
}

 final  List<UserSkill> _skills;
@override@JsonKey() List<UserSkill> get skills {
  if (_skills is EqualUnmodifiableListView) return _skills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skills);
}

 final  List<Skill> _catalog;
@override@JsonKey() List<Skill> get catalog {
  if (_catalog is EqualUnmodifiableListView) return _catalog;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_catalog);
}

@override final  DataFailure? failure;
@override final  ProfileFieldError? fieldError;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileStateCopyWith<_ProfileState> get copyWith => __$ProfileStateCopyWithImpl<_ProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.profile, profile) || other.profile == profile)&&const DeepCollectionEquality().equals(other.education, _education)&&const DeepCollectionEquality().equals(other.work, _work)&&const DeepCollectionEquality().equals(other.skills, _skills)&&const DeepCollectionEquality().equals(other.catalog, _catalog)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.fieldError, fieldError) || other.fieldError == fieldError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,saving,saved,profile,const DeepCollectionEquality().hash(_education),const DeepCollectionEquality().hash(_work),const DeepCollectionEquality().hash(_skills),const DeepCollectionEquality().hash(_catalog),failure,fieldError);
}

@override
String toString() {
    return 'ProfileState(loading: $loading, saving: $saving, saved: $saved, profile: $profile, education: $education, work: $work, skills: $skills, catalog: $catalog, failure: $failure, fieldError: $fieldError)';
}


}

/// @nodoc
abstract mixin class _$ProfileStateCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileStateCopyWith(_ProfileState value, $Res Function(_ProfileState) _then) = __$ProfileStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool saving, bool saved, Profile? profile, List<EducationEntry> education, List<WorkEntry> work, List<UserSkill> skills, List<Skill> catalog, DataFailure? failure, ProfileFieldError? fieldError
});


@override $ProfileCopyWith<$Res>? get profile;

}
/// @nodoc
class __$ProfileStateCopyWithImpl<$Res>
    implements _$ProfileStateCopyWith<$Res> {
  __$ProfileStateCopyWithImpl(this._self, this._then);

  final _ProfileState _self;
  final $Res Function(_ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? saving = null,Object? saved = null,Object? profile = freezed,Object? education = null,Object? work = null,Object? skills = null,Object? catalog = null,Object? failure = freezed,Object? fieldError = freezed,}) {
  return _then(_ProfileState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile?,education: null == education ? _self._education : education // ignore: cast_nullable_to_non_nullable
as List<EducationEntry>,work: null == work ? _self._work : work // ignore: cast_nullable_to_non_nullable
as List<WorkEntry>,skills: null == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as List<UserSkill>,catalog: null == catalog ? _self._catalog : catalog // ignore: cast_nullable_to_non_nullable
as List<Skill>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,fieldError: freezed == fieldError ? _self.fieldError : fieldError // ignore: cast_nullable_to_non_nullable
as ProfileFieldError?,
  ));
}

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res>? get profile {
    if (_self.profile == null) {
    return null;
  }

  return $ProfileCopyWith<$Res>(_self.profile!, (value) {
    return _then(_self.copyWith(profile: value));
  });
}
}

// dart format on
