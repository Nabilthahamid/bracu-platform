// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_bundle.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileBundle {

 Profile? get profile; Map<String, FieldLevel> get visibility; List<Education> get education; List<Employment> get employment; List<Training> get trainings; List<UserSkill> get skills; List<LanguageSkill> get languages; List<Project> get projects; List<Reference> get references; int get score; List<String> get missing;
/// Create a copy of ProfileBundle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileBundleCopyWith<ProfileBundle> get copyWith => _$ProfileBundleCopyWithImpl<ProfileBundle>(this as ProfileBundle, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProfileBundle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileBundle&&(identical(other.profile, _this.profile) || other.profile == _this.profile)&&const DeepCollectionEquality().equals(other.visibility, _this.visibility)&&const DeepCollectionEquality().equals(other.education, _this.education)&&const DeepCollectionEquality().equals(other.employment, _this.employment)&&const DeepCollectionEquality().equals(other.trainings, _this.trainings)&&const DeepCollectionEquality().equals(other.skills, _this.skills)&&const DeepCollectionEquality().equals(other.languages, _this.languages)&&const DeepCollectionEquality().equals(other.projects, _this.projects)&&const DeepCollectionEquality().equals(other.references, _this.references)&&(identical(other.score, _this.score) || other.score == _this.score)&&const DeepCollectionEquality().equals(other.missing, _this.missing));
}


@override
int get hashCode {
  final _this = this as ProfileBundle;
  return Object.hash(runtimeType,_this.profile,const DeepCollectionEquality().hash(_this.visibility),const DeepCollectionEquality().hash(_this.education),const DeepCollectionEquality().hash(_this.employment),const DeepCollectionEquality().hash(_this.trainings),const DeepCollectionEquality().hash(_this.skills),const DeepCollectionEquality().hash(_this.languages),const DeepCollectionEquality().hash(_this.projects),const DeepCollectionEquality().hash(_this.references),_this.score,const DeepCollectionEquality().hash(_this.missing));
}

@override
String toString() {
  final _this = this as ProfileBundle;
  return 'ProfileBundle(profile: ${_this.profile}, visibility: ${_this.visibility}, education: ${_this.education}, employment: ${_this.employment}, trainings: ${_this.trainings}, skills: ${_this.skills}, languages: ${_this.languages}, projects: ${_this.projects}, references: ${_this.references}, score: ${_this.score}, missing: ${_this.missing})';
}


}

/// @nodoc
abstract mixin class $ProfileBundleCopyWith<$Res>  {
  factory $ProfileBundleCopyWith(ProfileBundle value, $Res Function(ProfileBundle) _then) = _$ProfileBundleCopyWithImpl;
@useResult
$Res call({
 Profile? profile, Map<String, FieldLevel> visibility, List<Education> education, List<Employment> employment, List<Training> trainings, List<UserSkill> skills, List<LanguageSkill> languages, List<Project> projects, List<Reference> references, int score, List<String> missing
});


$ProfileCopyWith<$Res>? get profile;

}
/// @nodoc
class _$ProfileBundleCopyWithImpl<$Res>
    implements $ProfileBundleCopyWith<$Res> {
  _$ProfileBundleCopyWithImpl(this._self, this._then);

  final ProfileBundle _self;
  final $Res Function(ProfileBundle) _then;

/// Create a copy of ProfileBundle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? profile = freezed,Object? visibility = null,Object? education = null,Object? employment = null,Object? trainings = null,Object? skills = null,Object? languages = null,Object? projects = null,Object? references = null,Object? score = null,Object? missing = null,}) {
  return _then(ProfileBundle(
profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile?,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as Map<String, FieldLevel>,education: null == education ? _self.education : education // ignore: cast_nullable_to_non_nullable
as List<Education>,employment: null == employment ? _self.employment : employment // ignore: cast_nullable_to_non_nullable
as List<Employment>,trainings: null == trainings ? _self.trainings : trainings // ignore: cast_nullable_to_non_nullable
as List<Training>,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as List<UserSkill>,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as List<LanguageSkill>,projects: null == projects ? _self.projects : projects // ignore: cast_nullable_to_non_nullable
as List<Project>,references: null == references ? _self.references : references // ignore: cast_nullable_to_non_nullable
as List<Reference>,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,missing: null == missing ? _self.missing : missing // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of ProfileBundle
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


/// Adds pattern-matching-related methods to [ProfileBundle].
extension ProfileBundlePatterns on ProfileBundle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileBundle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileBundle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileBundle value)  $default,){
final _that = this;
switch (_that) {
case _ProfileBundle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileBundle value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileBundle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Profile? profile,  Map<String, FieldLevel> visibility,  List<Education> education,  List<Employment> employment,  List<Training> trainings,  List<UserSkill> skills,  List<LanguageSkill> languages,  List<Project> projects,  List<Reference> references,  int score,  List<String> missing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileBundle() when $default != null:
return $default(_that.profile,_that.visibility,_that.education,_that.employment,_that.trainings,_that.skills,_that.languages,_that.projects,_that.references,_that.score,_that.missing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Profile? profile,  Map<String, FieldLevel> visibility,  List<Education> education,  List<Employment> employment,  List<Training> trainings,  List<UserSkill> skills,  List<LanguageSkill> languages,  List<Project> projects,  List<Reference> references,  int score,  List<String> missing)  $default,) {final _that = this;
switch (_that) {
case _ProfileBundle():
return $default(_that.profile,_that.visibility,_that.education,_that.employment,_that.trainings,_that.skills,_that.languages,_that.projects,_that.references,_that.score,_that.missing);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Profile? profile,  Map<String, FieldLevel> visibility,  List<Education> education,  List<Employment> employment,  List<Training> trainings,  List<UserSkill> skills,  List<LanguageSkill> languages,  List<Project> projects,  List<Reference> references,  int score,  List<String> missing)?  $default,) {final _that = this;
switch (_that) {
case _ProfileBundle() when $default != null:
return $default(_that.profile,_that.visibility,_that.education,_that.employment,_that.trainings,_that.skills,_that.languages,_that.projects,_that.references,_that.score,_that.missing);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileBundle implements ProfileBundle {
  const _ProfileBundle({this.profile,  Map<String, FieldLevel> visibility = const {},  List<Education> education = const [],  List<Employment> employment = const [],  List<Training> trainings = const [],  List<UserSkill> skills = const [],  List<LanguageSkill> languages = const [],  List<Project> projects = const [],  List<Reference> references = const [], this.score = 0,  List<String> missing = const []}): _visibility = visibility,_education = education,_employment = employment,_trainings = trainings,_skills = skills,_languages = languages,_projects = projects,_references = references,_missing = missing;
  

@override final  Profile? profile;
 final  Map<String, FieldLevel> _visibility;
@override@JsonKey() Map<String, FieldLevel> get visibility {
  if (_visibility is EqualUnmodifiableMapView) return _visibility;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_visibility);
}

 final  List<Education> _education;
@override@JsonKey() List<Education> get education {
  if (_education is EqualUnmodifiableListView) return _education;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_education);
}

 final  List<Employment> _employment;
@override@JsonKey() List<Employment> get employment {
  if (_employment is EqualUnmodifiableListView) return _employment;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_employment);
}

 final  List<Training> _trainings;
@override@JsonKey() List<Training> get trainings {
  if (_trainings is EqualUnmodifiableListView) return _trainings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trainings);
}

 final  List<UserSkill> _skills;
@override@JsonKey() List<UserSkill> get skills {
  if (_skills is EqualUnmodifiableListView) return _skills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skills);
}

 final  List<LanguageSkill> _languages;
@override@JsonKey() List<LanguageSkill> get languages {
  if (_languages is EqualUnmodifiableListView) return _languages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_languages);
}

 final  List<Project> _projects;
@override@JsonKey() List<Project> get projects {
  if (_projects is EqualUnmodifiableListView) return _projects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_projects);
}

 final  List<Reference> _references;
@override@JsonKey() List<Reference> get references {
  if (_references is EqualUnmodifiableListView) return _references;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_references);
}

@override@JsonKey() final  int score;
 final  List<String> _missing;
@override@JsonKey() List<String> get missing {
  if (_missing is EqualUnmodifiableListView) return _missing;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_missing);
}


/// Create a copy of ProfileBundle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileBundleCopyWith<_ProfileBundle> get copyWith => __$ProfileBundleCopyWithImpl<_ProfileBundle>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileBundle&&(identical(other.profile, profile) || other.profile == profile)&&const DeepCollectionEquality().equals(other.visibility, _visibility)&&const DeepCollectionEquality().equals(other.education, _education)&&const DeepCollectionEquality().equals(other.employment, _employment)&&const DeepCollectionEquality().equals(other.trainings, _trainings)&&const DeepCollectionEquality().equals(other.skills, _skills)&&const DeepCollectionEquality().equals(other.languages, _languages)&&const DeepCollectionEquality().equals(other.projects, _projects)&&const DeepCollectionEquality().equals(other.references, _references)&&(identical(other.score, score) || other.score == score)&&const DeepCollectionEquality().equals(other.missing, _missing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,profile,const DeepCollectionEquality().hash(_visibility),const DeepCollectionEquality().hash(_education),const DeepCollectionEquality().hash(_employment),const DeepCollectionEquality().hash(_trainings),const DeepCollectionEquality().hash(_skills),const DeepCollectionEquality().hash(_languages),const DeepCollectionEquality().hash(_projects),const DeepCollectionEquality().hash(_references),score,const DeepCollectionEquality().hash(_missing));
}

@override
String toString() {
    return 'ProfileBundle(profile: $profile, visibility: $visibility, education: $education, employment: $employment, trainings: $trainings, skills: $skills, languages: $languages, projects: $projects, references: $references, score: $score, missing: $missing)';
}


}

/// @nodoc
abstract mixin class _$ProfileBundleCopyWith<$Res> implements $ProfileBundleCopyWith<$Res> {
  factory _$ProfileBundleCopyWith(_ProfileBundle value, $Res Function(_ProfileBundle) _then) = __$ProfileBundleCopyWithImpl;
@override @useResult
$Res call({
 Profile? profile, Map<String, FieldLevel> visibility, List<Education> education, List<Employment> employment, List<Training> trainings, List<UserSkill> skills, List<LanguageSkill> languages, List<Project> projects, List<Reference> references, int score, List<String> missing
});


@override $ProfileCopyWith<$Res>? get profile;

}
/// @nodoc
class __$ProfileBundleCopyWithImpl<$Res>
    implements _$ProfileBundleCopyWith<$Res> {
  __$ProfileBundleCopyWithImpl(this._self, this._then);

  final _ProfileBundle _self;
  final $Res Function(_ProfileBundle) _then;

/// Create a copy of ProfileBundle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? profile = freezed,Object? visibility = null,Object? education = null,Object? employment = null,Object? trainings = null,Object? skills = null,Object? languages = null,Object? projects = null,Object? references = null,Object? score = null,Object? missing = null,}) {
  return _then(_ProfileBundle(
profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile?,visibility: null == visibility ? _self._visibility : visibility // ignore: cast_nullable_to_non_nullable
as Map<String, FieldLevel>,education: null == education ? _self._education : education // ignore: cast_nullable_to_non_nullable
as List<Education>,employment: null == employment ? _self._employment : employment // ignore: cast_nullable_to_non_nullable
as List<Employment>,trainings: null == trainings ? _self._trainings : trainings // ignore: cast_nullable_to_non_nullable
as List<Training>,skills: null == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as List<UserSkill>,languages: null == languages ? _self._languages : languages // ignore: cast_nullable_to_non_nullable
as List<LanguageSkill>,projects: null == projects ? _self._projects : projects // ignore: cast_nullable_to_non_nullable
as List<Project>,references: null == references ? _self._references : references // ignore: cast_nullable_to_non_nullable
as List<Reference>,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,missing: null == missing ? _self._missing : missing // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of ProfileBundle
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
