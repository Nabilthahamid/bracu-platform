// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resume_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SuggestedEducation {

 String get institution; String? get degree; String? get field; int? get startYear; int? get endYear; String? get evidence;
/// Create a copy of SuggestedEducation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuggestedEducationCopyWith<SuggestedEducation> get copyWith => _$SuggestedEducationCopyWithImpl<SuggestedEducation>(this as SuggestedEducation, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SuggestedEducation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuggestedEducation&&(identical(other.institution, _this.institution) || other.institution == _this.institution)&&(identical(other.degree, _this.degree) || other.degree == _this.degree)&&(identical(other.field, _this.field) || other.field == _this.field)&&(identical(other.startYear, _this.startYear) || other.startYear == _this.startYear)&&(identical(other.endYear, _this.endYear) || other.endYear == _this.endYear)&&(identical(other.evidence, _this.evidence) || other.evidence == _this.evidence));
}


@override
int get hashCode {
  final _this = this as SuggestedEducation;
  return Object.hash(runtimeType,_this.institution,_this.degree,_this.field,_this.startYear,_this.endYear,_this.evidence);
}

@override
String toString() {
  final _this = this as SuggestedEducation;
  return 'SuggestedEducation(institution: ${_this.institution}, degree: ${_this.degree}, field: ${_this.field}, startYear: ${_this.startYear}, endYear: ${_this.endYear}, evidence: ${_this.evidence})';
}


}

/// @nodoc
abstract mixin class $SuggestedEducationCopyWith<$Res>  {
  factory $SuggestedEducationCopyWith(SuggestedEducation value, $Res Function(SuggestedEducation) _then) = _$SuggestedEducationCopyWithImpl;
@useResult
$Res call({
 String institution, String? degree, String? field, int? startYear, int? endYear, String? evidence
});




}
/// @nodoc
class _$SuggestedEducationCopyWithImpl<$Res>
    implements $SuggestedEducationCopyWith<$Res> {
  _$SuggestedEducationCopyWithImpl(this._self, this._then);

  final SuggestedEducation _self;
  final $Res Function(SuggestedEducation) _then;

/// Create a copy of SuggestedEducation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? institution = null,Object? degree = freezed,Object? field = freezed,Object? startYear = freezed,Object? endYear = freezed,Object? evidence = freezed,}) {
  return _then(SuggestedEducation(
institution: null == institution ? _self.institution : institution // ignore: cast_nullable_to_non_nullable
as String,degree: freezed == degree ? _self.degree : degree // ignore: cast_nullable_to_non_nullable
as String?,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,startYear: freezed == startYear ? _self.startYear : startYear // ignore: cast_nullable_to_non_nullable
as int?,endYear: freezed == endYear ? _self.endYear : endYear // ignore: cast_nullable_to_non_nullable
as int?,evidence: freezed == evidence ? _self.evidence : evidence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SuggestedEducation].
extension SuggestedEducationPatterns on SuggestedEducation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SuggestedEducation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SuggestedEducation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SuggestedEducation value)  $default,){
final _that = this;
switch (_that) {
case _SuggestedEducation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SuggestedEducation value)?  $default,){
final _that = this;
switch (_that) {
case _SuggestedEducation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String institution,  String? degree,  String? field,  int? startYear,  int? endYear,  String? evidence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SuggestedEducation() when $default != null:
return $default(_that.institution,_that.degree,_that.field,_that.startYear,_that.endYear,_that.evidence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String institution,  String? degree,  String? field,  int? startYear,  int? endYear,  String? evidence)  $default,) {final _that = this;
switch (_that) {
case _SuggestedEducation():
return $default(_that.institution,_that.degree,_that.field,_that.startYear,_that.endYear,_that.evidence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String institution,  String? degree,  String? field,  int? startYear,  int? endYear,  String? evidence)?  $default,) {final _that = this;
switch (_that) {
case _SuggestedEducation() when $default != null:
return $default(_that.institution,_that.degree,_that.field,_that.startYear,_that.endYear,_that.evidence);case _:
  return null;

}
}

}

/// @nodoc


class _SuggestedEducation implements SuggestedEducation {
  const _SuggestedEducation({required this.institution, this.degree, this.field, this.startYear, this.endYear, this.evidence});
  

@override final  String institution;
@override final  String? degree;
@override final  String? field;
@override final  int? startYear;
@override final  int? endYear;
@override final  String? evidence;

/// Create a copy of SuggestedEducation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuggestedEducationCopyWith<_SuggestedEducation> get copyWith => __$SuggestedEducationCopyWithImpl<_SuggestedEducation>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuggestedEducation&&(identical(other.institution, institution) || other.institution == institution)&&(identical(other.degree, degree) || other.degree == degree)&&(identical(other.field, field) || other.field == field)&&(identical(other.startYear, startYear) || other.startYear == startYear)&&(identical(other.endYear, endYear) || other.endYear == endYear)&&(identical(other.evidence, evidence) || other.evidence == evidence));
}


@override
int get hashCode {
    return Object.hash(runtimeType,institution,degree,field,startYear,endYear,evidence);
}

@override
String toString() {
    return 'SuggestedEducation(institution: $institution, degree: $degree, field: $field, startYear: $startYear, endYear: $endYear, evidence: $evidence)';
}


}

/// @nodoc
abstract mixin class _$SuggestedEducationCopyWith<$Res> implements $SuggestedEducationCopyWith<$Res> {
  factory _$SuggestedEducationCopyWith(_SuggestedEducation value, $Res Function(_SuggestedEducation) _then) = __$SuggestedEducationCopyWithImpl;
@override @useResult
$Res call({
 String institution, String? degree, String? field, int? startYear, int? endYear, String? evidence
});




}
/// @nodoc
class __$SuggestedEducationCopyWithImpl<$Res>
    implements _$SuggestedEducationCopyWith<$Res> {
  __$SuggestedEducationCopyWithImpl(this._self, this._then);

  final _SuggestedEducation _self;
  final $Res Function(_SuggestedEducation) _then;

/// Create a copy of SuggestedEducation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? institution = null,Object? degree = freezed,Object? field = freezed,Object? startYear = freezed,Object? endYear = freezed,Object? evidence = freezed,}) {
  return _then(_SuggestedEducation(
institution: null == institution ? _self.institution : institution // ignore: cast_nullable_to_non_nullable
as String,degree: freezed == degree ? _self.degree : degree // ignore: cast_nullable_to_non_nullable
as String?,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,startYear: freezed == startYear ? _self.startYear : startYear // ignore: cast_nullable_to_non_nullable
as int?,endYear: freezed == endYear ? _self.endYear : endYear // ignore: cast_nullable_to_non_nullable
as int?,evidence: freezed == evidence ? _self.evidence : evidence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$SuggestedWork {

 String get title; String? get company; bool get isCurrent; String? get description; String? get evidence;
/// Create a copy of SuggestedWork
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuggestedWorkCopyWith<SuggestedWork> get copyWith => _$SuggestedWorkCopyWithImpl<SuggestedWork>(this as SuggestedWork, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SuggestedWork;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuggestedWork&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.company, _this.company) || other.company == _this.company)&&(identical(other.isCurrent, _this.isCurrent) || other.isCurrent == _this.isCurrent)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.evidence, _this.evidence) || other.evidence == _this.evidence));
}


@override
int get hashCode {
  final _this = this as SuggestedWork;
  return Object.hash(runtimeType,_this.title,_this.company,_this.isCurrent,_this.description,_this.evidence);
}

@override
String toString() {
  final _this = this as SuggestedWork;
  return 'SuggestedWork(title: ${_this.title}, company: ${_this.company}, isCurrent: ${_this.isCurrent}, description: ${_this.description}, evidence: ${_this.evidence})';
}


}

/// @nodoc
abstract mixin class $SuggestedWorkCopyWith<$Res>  {
  factory $SuggestedWorkCopyWith(SuggestedWork value, $Res Function(SuggestedWork) _then) = _$SuggestedWorkCopyWithImpl;
@useResult
$Res call({
 String title, String? company, bool isCurrent, String? description, String? evidence
});




}
/// @nodoc
class _$SuggestedWorkCopyWithImpl<$Res>
    implements $SuggestedWorkCopyWith<$Res> {
  _$SuggestedWorkCopyWithImpl(this._self, this._then);

  final SuggestedWork _self;
  final $Res Function(SuggestedWork) _then;

/// Create a copy of SuggestedWork
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? company = freezed,Object? isCurrent = null,Object? description = freezed,Object? evidence = freezed,}) {
  return _then(SuggestedWork(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,evidence: freezed == evidence ? _self.evidence : evidence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SuggestedWork].
extension SuggestedWorkPatterns on SuggestedWork {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SuggestedWork value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SuggestedWork() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SuggestedWork value)  $default,){
final _that = this;
switch (_that) {
case _SuggestedWork():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SuggestedWork value)?  $default,){
final _that = this;
switch (_that) {
case _SuggestedWork() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String? company,  bool isCurrent,  String? description,  String? evidence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SuggestedWork() when $default != null:
return $default(_that.title,_that.company,_that.isCurrent,_that.description,_that.evidence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String? company,  bool isCurrent,  String? description,  String? evidence)  $default,) {final _that = this;
switch (_that) {
case _SuggestedWork():
return $default(_that.title,_that.company,_that.isCurrent,_that.description,_that.evidence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String? company,  bool isCurrent,  String? description,  String? evidence)?  $default,) {final _that = this;
switch (_that) {
case _SuggestedWork() when $default != null:
return $default(_that.title,_that.company,_that.isCurrent,_that.description,_that.evidence);case _:
  return null;

}
}

}

/// @nodoc


class _SuggestedWork implements SuggestedWork {
  const _SuggestedWork({required this.title, this.company, this.isCurrent = false, this.description, this.evidence});
  

@override final  String title;
@override final  String? company;
@override@JsonKey() final  bool isCurrent;
@override final  String? description;
@override final  String? evidence;

/// Create a copy of SuggestedWork
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuggestedWorkCopyWith<_SuggestedWork> get copyWith => __$SuggestedWorkCopyWithImpl<_SuggestedWork>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuggestedWork&&(identical(other.title, title) || other.title == title)&&(identical(other.company, company) || other.company == company)&&(identical(other.isCurrent, isCurrent) || other.isCurrent == isCurrent)&&(identical(other.description, description) || other.description == description)&&(identical(other.evidence, evidence) || other.evidence == evidence));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,company,isCurrent,description,evidence);
}

@override
String toString() {
    return 'SuggestedWork(title: $title, company: $company, isCurrent: $isCurrent, description: $description, evidence: $evidence)';
}


}

/// @nodoc
abstract mixin class _$SuggestedWorkCopyWith<$Res> implements $SuggestedWorkCopyWith<$Res> {
  factory _$SuggestedWorkCopyWith(_SuggestedWork value, $Res Function(_SuggestedWork) _then) = __$SuggestedWorkCopyWithImpl;
@override @useResult
$Res call({
 String title, String? company, bool isCurrent, String? description, String? evidence
});




}
/// @nodoc
class __$SuggestedWorkCopyWithImpl<$Res>
    implements _$SuggestedWorkCopyWith<$Res> {
  __$SuggestedWorkCopyWithImpl(this._self, this._then);

  final _SuggestedWork _self;
  final $Res Function(_SuggestedWork) _then;

/// Create a copy of SuggestedWork
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? company = freezed,Object? isCurrent = null,Object? description = freezed,Object? evidence = freezed,}) {
  return _then(_SuggestedWork(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,evidence: freezed == evidence ? _self.evidence : evidence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$SuggestedSkill {

 String get skillId; String get name;
/// Create a copy of SuggestedSkill
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuggestedSkillCopyWith<SuggestedSkill> get copyWith => _$SuggestedSkillCopyWithImpl<SuggestedSkill>(this as SuggestedSkill, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SuggestedSkill;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuggestedSkill&&(identical(other.skillId, _this.skillId) || other.skillId == _this.skillId)&&(identical(other.name, _this.name) || other.name == _this.name));
}


@override
int get hashCode {
  final _this = this as SuggestedSkill;
  return Object.hash(runtimeType,_this.skillId,_this.name);
}

@override
String toString() {
  final _this = this as SuggestedSkill;
  return 'SuggestedSkill(skillId: ${_this.skillId}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $SuggestedSkillCopyWith<$Res>  {
  factory $SuggestedSkillCopyWith(SuggestedSkill value, $Res Function(SuggestedSkill) _then) = _$SuggestedSkillCopyWithImpl;
@useResult
$Res call({
 String skillId, String name
});




}
/// @nodoc
class _$SuggestedSkillCopyWithImpl<$Res>
    implements $SuggestedSkillCopyWith<$Res> {
  _$SuggestedSkillCopyWithImpl(this._self, this._then);

  final SuggestedSkill _self;
  final $Res Function(SuggestedSkill) _then;

/// Create a copy of SuggestedSkill
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? skillId = null,Object? name = null,}) {
  return _then(SuggestedSkill(
skillId: null == skillId ? _self.skillId : skillId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SuggestedSkill].
extension SuggestedSkillPatterns on SuggestedSkill {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SuggestedSkill value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SuggestedSkill() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SuggestedSkill value)  $default,){
final _that = this;
switch (_that) {
case _SuggestedSkill():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SuggestedSkill value)?  $default,){
final _that = this;
switch (_that) {
case _SuggestedSkill() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String skillId,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SuggestedSkill() when $default != null:
return $default(_that.skillId,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String skillId,  String name)  $default,) {final _that = this;
switch (_that) {
case _SuggestedSkill():
return $default(_that.skillId,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String skillId,  String name)?  $default,) {final _that = this;
switch (_that) {
case _SuggestedSkill() when $default != null:
return $default(_that.skillId,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _SuggestedSkill implements SuggestedSkill {
  const _SuggestedSkill({required this.skillId, required this.name});
  

@override final  String skillId;
@override final  String name;

/// Create a copy of SuggestedSkill
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuggestedSkillCopyWith<_SuggestedSkill> get copyWith => __$SuggestedSkillCopyWithImpl<_SuggestedSkill>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuggestedSkill&&(identical(other.skillId, skillId) || other.skillId == skillId)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,skillId,name);
}

@override
String toString() {
    return 'SuggestedSkill(skillId: $skillId, name: $name)';
}


}

/// @nodoc
abstract mixin class _$SuggestedSkillCopyWith<$Res> implements $SuggestedSkillCopyWith<$Res> {
  factory _$SuggestedSkillCopyWith(_SuggestedSkill value, $Res Function(_SuggestedSkill) _then) = __$SuggestedSkillCopyWithImpl;
@override @useResult
$Res call({
 String skillId, String name
});




}
/// @nodoc
class __$SuggestedSkillCopyWithImpl<$Res>
    implements _$SuggestedSkillCopyWith<$Res> {
  __$SuggestedSkillCopyWithImpl(this._self, this._then);

  final _SuggestedSkill _self;
  final $Res Function(_SuggestedSkill) _then;

/// Create a copy of SuggestedSkill
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? skillId = null,Object? name = null,}) {
  return _then(_SuggestedSkill(
skillId: null == skillId ? _self.skillId : skillId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ResumeSuggestion {

 String get id; ParseStatus get status; String? get errorCode; String? get headline; String? get linkedin; String? get github; List<SuggestedEducation> get education; List<SuggestedWork> get work; List<SuggestedSkill> get skills; List<String> get unmatchedSkills;
/// Create a copy of ResumeSuggestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResumeSuggestionCopyWith<ResumeSuggestion> get copyWith => _$ResumeSuggestionCopyWithImpl<ResumeSuggestion>(this as ResumeSuggestion, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ResumeSuggestion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResumeSuggestion&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.errorCode, _this.errorCode) || other.errorCode == _this.errorCode)&&(identical(other.headline, _this.headline) || other.headline == _this.headline)&&(identical(other.linkedin, _this.linkedin) || other.linkedin == _this.linkedin)&&(identical(other.github, _this.github) || other.github == _this.github)&&const DeepCollectionEquality().equals(other.education, _this.education)&&const DeepCollectionEquality().equals(other.work, _this.work)&&const DeepCollectionEquality().equals(other.skills, _this.skills)&&const DeepCollectionEquality().equals(other.unmatchedSkills, _this.unmatchedSkills));
}


@override
int get hashCode {
  final _this = this as ResumeSuggestion;
  return Object.hash(runtimeType,_this.id,_this.status,_this.errorCode,_this.headline,_this.linkedin,_this.github,const DeepCollectionEquality().hash(_this.education),const DeepCollectionEquality().hash(_this.work),const DeepCollectionEquality().hash(_this.skills),const DeepCollectionEquality().hash(_this.unmatchedSkills));
}

@override
String toString() {
  final _this = this as ResumeSuggestion;
  return 'ResumeSuggestion(id: ${_this.id}, status: ${_this.status}, errorCode: ${_this.errorCode}, headline: ${_this.headline}, linkedin: ${_this.linkedin}, github: ${_this.github}, education: ${_this.education}, work: ${_this.work}, skills: ${_this.skills}, unmatchedSkills: ${_this.unmatchedSkills})';
}


}

/// @nodoc
abstract mixin class $ResumeSuggestionCopyWith<$Res>  {
  factory $ResumeSuggestionCopyWith(ResumeSuggestion value, $Res Function(ResumeSuggestion) _then) = _$ResumeSuggestionCopyWithImpl;
@useResult
$Res call({
 String id, ParseStatus status, String? errorCode, String? headline, String? linkedin, String? github, List<SuggestedEducation> education, List<SuggestedWork> work, List<SuggestedSkill> skills, List<String> unmatchedSkills
});




}
/// @nodoc
class _$ResumeSuggestionCopyWithImpl<$Res>
    implements $ResumeSuggestionCopyWith<$Res> {
  _$ResumeSuggestionCopyWithImpl(this._self, this._then);

  final ResumeSuggestion _self;
  final $Res Function(ResumeSuggestion) _then;

/// Create a copy of ResumeSuggestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? errorCode = freezed,Object? headline = freezed,Object? linkedin = freezed,Object? github = freezed,Object? education = null,Object? work = null,Object? skills = null,Object? unmatchedSkills = null,}) {
  return _then(ResumeSuggestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ParseStatus,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,headline: freezed == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String?,linkedin: freezed == linkedin ? _self.linkedin : linkedin // ignore: cast_nullable_to_non_nullable
as String?,github: freezed == github ? _self.github : github // ignore: cast_nullable_to_non_nullable
as String?,education: null == education ? _self.education : education // ignore: cast_nullable_to_non_nullable
as List<SuggestedEducation>,work: null == work ? _self.work : work // ignore: cast_nullable_to_non_nullable
as List<SuggestedWork>,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as List<SuggestedSkill>,unmatchedSkills: null == unmatchedSkills ? _self.unmatchedSkills : unmatchedSkills // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ResumeSuggestion].
extension ResumeSuggestionPatterns on ResumeSuggestion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResumeSuggestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResumeSuggestion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResumeSuggestion value)  $default,){
final _that = this;
switch (_that) {
case _ResumeSuggestion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResumeSuggestion value)?  $default,){
final _that = this;
switch (_that) {
case _ResumeSuggestion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  ParseStatus status,  String? errorCode,  String? headline,  String? linkedin,  String? github,  List<SuggestedEducation> education,  List<SuggestedWork> work,  List<SuggestedSkill> skills,  List<String> unmatchedSkills)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResumeSuggestion() when $default != null:
return $default(_that.id,_that.status,_that.errorCode,_that.headline,_that.linkedin,_that.github,_that.education,_that.work,_that.skills,_that.unmatchedSkills);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  ParseStatus status,  String? errorCode,  String? headline,  String? linkedin,  String? github,  List<SuggestedEducation> education,  List<SuggestedWork> work,  List<SuggestedSkill> skills,  List<String> unmatchedSkills)  $default,) {final _that = this;
switch (_that) {
case _ResumeSuggestion():
return $default(_that.id,_that.status,_that.errorCode,_that.headline,_that.linkedin,_that.github,_that.education,_that.work,_that.skills,_that.unmatchedSkills);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  ParseStatus status,  String? errorCode,  String? headline,  String? linkedin,  String? github,  List<SuggestedEducation> education,  List<SuggestedWork> work,  List<SuggestedSkill> skills,  List<String> unmatchedSkills)?  $default,) {final _that = this;
switch (_that) {
case _ResumeSuggestion() when $default != null:
return $default(_that.id,_that.status,_that.errorCode,_that.headline,_that.linkedin,_that.github,_that.education,_that.work,_that.skills,_that.unmatchedSkills);case _:
  return null;

}
}

}

/// @nodoc


class _ResumeSuggestion extends ResumeSuggestion {
  const _ResumeSuggestion({required this.id, this.status = ParseStatus.queued, this.errorCode, this.headline, this.linkedin, this.github,  List<SuggestedEducation> education = const [],  List<SuggestedWork> work = const [],  List<SuggestedSkill> skills = const [],  List<String> unmatchedSkills = const []}): _education = education,_work = work,_skills = skills,_unmatchedSkills = unmatchedSkills,super._();
  

@override final  String id;
@override@JsonKey() final  ParseStatus status;
@override final  String? errorCode;
@override final  String? headline;
@override final  String? linkedin;
@override final  String? github;
 final  List<SuggestedEducation> _education;
@override@JsonKey() List<SuggestedEducation> get education {
  if (_education is EqualUnmodifiableListView) return _education;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_education);
}

 final  List<SuggestedWork> _work;
@override@JsonKey() List<SuggestedWork> get work {
  if (_work is EqualUnmodifiableListView) return _work;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_work);
}

 final  List<SuggestedSkill> _skills;
@override@JsonKey() List<SuggestedSkill> get skills {
  if (_skills is EqualUnmodifiableListView) return _skills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skills);
}

 final  List<String> _unmatchedSkills;
@override@JsonKey() List<String> get unmatchedSkills {
  if (_unmatchedSkills is EqualUnmodifiableListView) return _unmatchedSkills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_unmatchedSkills);
}


/// Create a copy of ResumeSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResumeSuggestionCopyWith<_ResumeSuggestion> get copyWith => __$ResumeSuggestionCopyWithImpl<_ResumeSuggestion>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResumeSuggestion&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.linkedin, linkedin) || other.linkedin == linkedin)&&(identical(other.github, github) || other.github == github)&&const DeepCollectionEquality().equals(other.education, _education)&&const DeepCollectionEquality().equals(other.work, _work)&&const DeepCollectionEquality().equals(other.skills, _skills)&&const DeepCollectionEquality().equals(other.unmatchedSkills, _unmatchedSkills));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,status,errorCode,headline,linkedin,github,const DeepCollectionEquality().hash(_education),const DeepCollectionEquality().hash(_work),const DeepCollectionEquality().hash(_skills),const DeepCollectionEquality().hash(_unmatchedSkills));
}

@override
String toString() {
    return 'ResumeSuggestion(id: $id, status: $status, errorCode: $errorCode, headline: $headline, linkedin: $linkedin, github: $github, education: $education, work: $work, skills: $skills, unmatchedSkills: $unmatchedSkills)';
}


}

/// @nodoc
abstract mixin class _$ResumeSuggestionCopyWith<$Res> implements $ResumeSuggestionCopyWith<$Res> {
  factory _$ResumeSuggestionCopyWith(_ResumeSuggestion value, $Res Function(_ResumeSuggestion) _then) = __$ResumeSuggestionCopyWithImpl;
@override @useResult
$Res call({
 String id, ParseStatus status, String? errorCode, String? headline, String? linkedin, String? github, List<SuggestedEducation> education, List<SuggestedWork> work, List<SuggestedSkill> skills, List<String> unmatchedSkills
});




}
/// @nodoc
class __$ResumeSuggestionCopyWithImpl<$Res>
    implements _$ResumeSuggestionCopyWith<$Res> {
  __$ResumeSuggestionCopyWithImpl(this._self, this._then);

  final _ResumeSuggestion _self;
  final $Res Function(_ResumeSuggestion) _then;

/// Create a copy of ResumeSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? errorCode = freezed,Object? headline = freezed,Object? linkedin = freezed,Object? github = freezed,Object? education = null,Object? work = null,Object? skills = null,Object? unmatchedSkills = null,}) {
  return _then(_ResumeSuggestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ParseStatus,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,headline: freezed == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String?,linkedin: freezed == linkedin ? _self.linkedin : linkedin // ignore: cast_nullable_to_non_nullable
as String?,github: freezed == github ? _self.github : github // ignore: cast_nullable_to_non_nullable
as String?,education: null == education ? _self._education : education // ignore: cast_nullable_to_non_nullable
as List<SuggestedEducation>,work: null == work ? _self._work : work // ignore: cast_nullable_to_non_nullable
as List<SuggestedWork>,skills: null == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as List<SuggestedSkill>,unmatchedSkills: null == unmatchedSkills ? _self._unmatchedSkills : unmatchedSkills // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$ResumeState {

 ResumePhase get phase; ResumeSuggestion? get suggestion; Set<String> get selected; ResumeFailure? get failure; int get appliedCount;
/// Create a copy of ResumeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResumeStateCopyWith<ResumeState> get copyWith => _$ResumeStateCopyWithImpl<ResumeState>(this as ResumeState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ResumeState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResumeState&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.suggestion, _this.suggestion) || other.suggestion == _this.suggestion)&&const DeepCollectionEquality().equals(other.selected, _this.selected)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.appliedCount, _this.appliedCount) || other.appliedCount == _this.appliedCount));
}


@override
int get hashCode {
  final _this = this as ResumeState;
  return Object.hash(runtimeType,_this.phase,_this.suggestion,const DeepCollectionEquality().hash(_this.selected),_this.failure,_this.appliedCount);
}

@override
String toString() {
  final _this = this as ResumeState;
  return 'ResumeState(phase: ${_this.phase}, suggestion: ${_this.suggestion}, selected: ${_this.selected}, failure: ${_this.failure}, appliedCount: ${_this.appliedCount})';
}


}

/// @nodoc
abstract mixin class $ResumeStateCopyWith<$Res>  {
  factory $ResumeStateCopyWith(ResumeState value, $Res Function(ResumeState) _then) = _$ResumeStateCopyWithImpl;
@useResult
$Res call({
 ResumePhase phase, ResumeSuggestion? suggestion, Set<String> selected, ResumeFailure? failure, int appliedCount
});


$ResumeSuggestionCopyWith<$Res>? get suggestion;

}
/// @nodoc
class _$ResumeStateCopyWithImpl<$Res>
    implements $ResumeStateCopyWith<$Res> {
  _$ResumeStateCopyWithImpl(this._self, this._then);

  final ResumeState _self;
  final $Res Function(ResumeState) _then;

/// Create a copy of ResumeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? suggestion = freezed,Object? selected = null,Object? failure = freezed,Object? appliedCount = null,}) {
  return _then(ResumeState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as ResumePhase,suggestion: freezed == suggestion ? _self.suggestion : suggestion // ignore: cast_nullable_to_non_nullable
as ResumeSuggestion?,selected: null == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as Set<String>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as ResumeFailure?,appliedCount: null == appliedCount ? _self.appliedCount : appliedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ResumeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResumeSuggestionCopyWith<$Res>? get suggestion {
    if (_self.suggestion == null) {
    return null;
  }

  return $ResumeSuggestionCopyWith<$Res>(_self.suggestion!, (value) {
    return _then(_self.copyWith(suggestion: value));
  });
}
}


/// Adds pattern-matching-related methods to [ResumeState].
extension ResumeStatePatterns on ResumeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResumeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResumeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResumeState value)  $default,){
final _that = this;
switch (_that) {
case _ResumeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResumeState value)?  $default,){
final _that = this;
switch (_that) {
case _ResumeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ResumePhase phase,  ResumeSuggestion? suggestion,  Set<String> selected,  ResumeFailure? failure,  int appliedCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResumeState() when $default != null:
return $default(_that.phase,_that.suggestion,_that.selected,_that.failure,_that.appliedCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ResumePhase phase,  ResumeSuggestion? suggestion,  Set<String> selected,  ResumeFailure? failure,  int appliedCount)  $default,) {final _that = this;
switch (_that) {
case _ResumeState():
return $default(_that.phase,_that.suggestion,_that.selected,_that.failure,_that.appliedCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ResumePhase phase,  ResumeSuggestion? suggestion,  Set<String> selected,  ResumeFailure? failure,  int appliedCount)?  $default,) {final _that = this;
switch (_that) {
case _ResumeState() when $default != null:
return $default(_that.phase,_that.suggestion,_that.selected,_that.failure,_that.appliedCount);case _:
  return null;

}
}

}

/// @nodoc


class _ResumeState implements ResumeState {
  const _ResumeState({this.phase = ResumePhase.idle, this.suggestion,  Set<String> selected = const {}, this.failure, this.appliedCount = 0}): _selected = selected;
  

@override@JsonKey() final  ResumePhase phase;
@override final  ResumeSuggestion? suggestion;
 final  Set<String> _selected;
@override@JsonKey() Set<String> get selected {
  if (_selected is EqualUnmodifiableSetView) return _selected;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_selected);
}

@override final  ResumeFailure? failure;
@override@JsonKey() final  int appliedCount;

/// Create a copy of ResumeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResumeStateCopyWith<_ResumeState> get copyWith => __$ResumeStateCopyWithImpl<_ResumeState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResumeState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.suggestion, suggestion) || other.suggestion == suggestion)&&const DeepCollectionEquality().equals(other.selected, _selected)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.appliedCount, appliedCount) || other.appliedCount == appliedCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phase,suggestion,const DeepCollectionEquality().hash(_selected),failure,appliedCount);
}

@override
String toString() {
    return 'ResumeState(phase: $phase, suggestion: $suggestion, selected: $selected, failure: $failure, appliedCount: $appliedCount)';
}


}

/// @nodoc
abstract mixin class _$ResumeStateCopyWith<$Res> implements $ResumeStateCopyWith<$Res> {
  factory _$ResumeStateCopyWith(_ResumeState value, $Res Function(_ResumeState) _then) = __$ResumeStateCopyWithImpl;
@override @useResult
$Res call({
 ResumePhase phase, ResumeSuggestion? suggestion, Set<String> selected, ResumeFailure? failure, int appliedCount
});


@override $ResumeSuggestionCopyWith<$Res>? get suggestion;

}
/// @nodoc
class __$ResumeStateCopyWithImpl<$Res>
    implements _$ResumeStateCopyWith<$Res> {
  __$ResumeStateCopyWithImpl(this._self, this._then);

  final _ResumeState _self;
  final $Res Function(_ResumeState) _then;

/// Create a copy of ResumeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? suggestion = freezed,Object? selected = null,Object? failure = freezed,Object? appliedCount = null,}) {
  return _then(_ResumeState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as ResumePhase,suggestion: freezed == suggestion ? _self.suggestion : suggestion // ignore: cast_nullable_to_non_nullable
as ResumeSuggestion?,selected: null == selected ? _self._selected : selected // ignore: cast_nullable_to_non_nullable
as Set<String>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as ResumeFailure?,appliedCount: null == appliedCount ? _self.appliedCount : appliedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ResumeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResumeSuggestionCopyWith<$Res>? get suggestion {
    if (_self.suggestion == null) {
    return null;
  }

  return $ResumeSuggestionCopyWith<$Res>(_self.suggestion!, (value) {
    return _then(_self.copyWith(suggestion: value));
  });
}
}

// dart format on
