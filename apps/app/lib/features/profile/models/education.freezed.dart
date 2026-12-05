// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'education.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Education {

 String? get id; String? get institution; String? get degree; String? get program; String? get field; int? get startYear; int? get endYear; bool get isOngoing;/// 'cgpa' or 'class'.
 String? get resultKind; double? get cgpa; double? get cgpaScale; String? get resultClass; bool get verified;
/// Create a copy of Education
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EducationCopyWith<Education> get copyWith => _$EducationCopyWithImpl<Education>(this as Education, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Education;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Education&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.institution, _this.institution) || other.institution == _this.institution)&&(identical(other.degree, _this.degree) || other.degree == _this.degree)&&(identical(other.program, _this.program) || other.program == _this.program)&&(identical(other.field, _this.field) || other.field == _this.field)&&(identical(other.startYear, _this.startYear) || other.startYear == _this.startYear)&&(identical(other.endYear, _this.endYear) || other.endYear == _this.endYear)&&(identical(other.isOngoing, _this.isOngoing) || other.isOngoing == _this.isOngoing)&&(identical(other.resultKind, _this.resultKind) || other.resultKind == _this.resultKind)&&(identical(other.cgpa, _this.cgpa) || other.cgpa == _this.cgpa)&&(identical(other.cgpaScale, _this.cgpaScale) || other.cgpaScale == _this.cgpaScale)&&(identical(other.resultClass, _this.resultClass) || other.resultClass == _this.resultClass)&&(identical(other.verified, _this.verified) || other.verified == _this.verified));
}


@override
int get hashCode {
  final _this = this as Education;
  return Object.hash(runtimeType,_this.id,_this.institution,_this.degree,_this.program,_this.field,_this.startYear,_this.endYear,_this.isOngoing,_this.resultKind,_this.cgpa,_this.cgpaScale,_this.resultClass,_this.verified);
}

@override
String toString() {
  final _this = this as Education;
  return 'Education(id: ${_this.id}, institution: ${_this.institution}, degree: ${_this.degree}, program: ${_this.program}, field: ${_this.field}, startYear: ${_this.startYear}, endYear: ${_this.endYear}, isOngoing: ${_this.isOngoing}, resultKind: ${_this.resultKind}, cgpa: ${_this.cgpa}, cgpaScale: ${_this.cgpaScale}, resultClass: ${_this.resultClass}, verified: ${_this.verified})';
}


}

/// @nodoc
abstract mixin class $EducationCopyWith<$Res>  {
  factory $EducationCopyWith(Education value, $Res Function(Education) _then) = _$EducationCopyWithImpl;
@useResult
$Res call({
 String? id, String? institution, String? degree, String? program, String? field, int? startYear, int? endYear, bool isOngoing, String? resultKind, double? cgpa, double? cgpaScale, String? resultClass, bool verified
});




}
/// @nodoc
class _$EducationCopyWithImpl<$Res>
    implements $EducationCopyWith<$Res> {
  _$EducationCopyWithImpl(this._self, this._then);

  final Education _self;
  final $Res Function(Education) _then;

/// Create a copy of Education
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? institution = freezed,Object? degree = freezed,Object? program = freezed,Object? field = freezed,Object? startYear = freezed,Object? endYear = freezed,Object? isOngoing = null,Object? resultKind = freezed,Object? cgpa = freezed,Object? cgpaScale = freezed,Object? resultClass = freezed,Object? verified = null,}) {
  return _then(Education(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,institution: freezed == institution ? _self.institution : institution // ignore: cast_nullable_to_non_nullable
as String?,degree: freezed == degree ? _self.degree : degree // ignore: cast_nullable_to_non_nullable
as String?,program: freezed == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as String?,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,startYear: freezed == startYear ? _self.startYear : startYear // ignore: cast_nullable_to_non_nullable
as int?,endYear: freezed == endYear ? _self.endYear : endYear // ignore: cast_nullable_to_non_nullable
as int?,isOngoing: null == isOngoing ? _self.isOngoing : isOngoing // ignore: cast_nullable_to_non_nullable
as bool,resultKind: freezed == resultKind ? _self.resultKind : resultKind // ignore: cast_nullable_to_non_nullable
as String?,cgpa: freezed == cgpa ? _self.cgpa : cgpa // ignore: cast_nullable_to_non_nullable
as double?,cgpaScale: freezed == cgpaScale ? _self.cgpaScale : cgpaScale // ignore: cast_nullable_to_non_nullable
as double?,resultClass: freezed == resultClass ? _self.resultClass : resultClass // ignore: cast_nullable_to_non_nullable
as String?,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Education].
extension EducationPatterns on Education {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Education value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Education() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Education value)  $default,){
final _that = this;
switch (_that) {
case _Education():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Education value)?  $default,){
final _that = this;
switch (_that) {
case _Education() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? institution,  String? degree,  String? program,  String? field,  int? startYear,  int? endYear,  bool isOngoing,  String? resultKind,  double? cgpa,  double? cgpaScale,  String? resultClass,  bool verified)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Education() when $default != null:
return $default(_that.id,_that.institution,_that.degree,_that.program,_that.field,_that.startYear,_that.endYear,_that.isOngoing,_that.resultKind,_that.cgpa,_that.cgpaScale,_that.resultClass,_that.verified);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? institution,  String? degree,  String? program,  String? field,  int? startYear,  int? endYear,  bool isOngoing,  String? resultKind,  double? cgpa,  double? cgpaScale,  String? resultClass,  bool verified)  $default,) {final _that = this;
switch (_that) {
case _Education():
return $default(_that.id,_that.institution,_that.degree,_that.program,_that.field,_that.startYear,_that.endYear,_that.isOngoing,_that.resultKind,_that.cgpa,_that.cgpaScale,_that.resultClass,_that.verified);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? institution,  String? degree,  String? program,  String? field,  int? startYear,  int? endYear,  bool isOngoing,  String? resultKind,  double? cgpa,  double? cgpaScale,  String? resultClass,  bool verified)?  $default,) {final _that = this;
switch (_that) {
case _Education() when $default != null:
return $default(_that.id,_that.institution,_that.degree,_that.program,_that.field,_that.startYear,_that.endYear,_that.isOngoing,_that.resultKind,_that.cgpa,_that.cgpaScale,_that.resultClass,_that.verified);case _:
  return null;

}
}

}

/// @nodoc


class _Education implements Education {
  const _Education({this.id, this.institution, this.degree, this.program, this.field, this.startYear, this.endYear, this.isOngoing = false, this.resultKind, this.cgpa, this.cgpaScale, this.resultClass, this.verified = false});
  

@override final  String? id;
@override final  String? institution;
@override final  String? degree;
@override final  String? program;
@override final  String? field;
@override final  int? startYear;
@override final  int? endYear;
@override@JsonKey() final  bool isOngoing;
/// 'cgpa' or 'class'.
@override final  String? resultKind;
@override final  double? cgpa;
@override final  double? cgpaScale;
@override final  String? resultClass;
@override@JsonKey() final  bool verified;

/// Create a copy of Education
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EducationCopyWith<_Education> get copyWith => __$EducationCopyWithImpl<_Education>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Education&&(identical(other.id, id) || other.id == id)&&(identical(other.institution, institution) || other.institution == institution)&&(identical(other.degree, degree) || other.degree == degree)&&(identical(other.program, program) || other.program == program)&&(identical(other.field, field) || other.field == field)&&(identical(other.startYear, startYear) || other.startYear == startYear)&&(identical(other.endYear, endYear) || other.endYear == endYear)&&(identical(other.isOngoing, isOngoing) || other.isOngoing == isOngoing)&&(identical(other.resultKind, resultKind) || other.resultKind == resultKind)&&(identical(other.cgpa, cgpa) || other.cgpa == cgpa)&&(identical(other.cgpaScale, cgpaScale) || other.cgpaScale == cgpaScale)&&(identical(other.resultClass, resultClass) || other.resultClass == resultClass)&&(identical(other.verified, verified) || other.verified == verified));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,institution,degree,program,field,startYear,endYear,isOngoing,resultKind,cgpa,cgpaScale,resultClass,verified);
}

@override
String toString() {
    return 'Education(id: $id, institution: $institution, degree: $degree, program: $program, field: $field, startYear: $startYear, endYear: $endYear, isOngoing: $isOngoing, resultKind: $resultKind, cgpa: $cgpa, cgpaScale: $cgpaScale, resultClass: $resultClass, verified: $verified)';
}


}

/// @nodoc
abstract mixin class _$EducationCopyWith<$Res> implements $EducationCopyWith<$Res> {
  factory _$EducationCopyWith(_Education value, $Res Function(_Education) _then) = __$EducationCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? institution, String? degree, String? program, String? field, int? startYear, int? endYear, bool isOngoing, String? resultKind, double? cgpa, double? cgpaScale, String? resultClass, bool verified
});




}
/// @nodoc
class __$EducationCopyWithImpl<$Res>
    implements _$EducationCopyWith<$Res> {
  __$EducationCopyWithImpl(this._self, this._then);

  final _Education _self;
  final $Res Function(_Education) _then;

/// Create a copy of Education
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? institution = freezed,Object? degree = freezed,Object? program = freezed,Object? field = freezed,Object? startYear = freezed,Object? endYear = freezed,Object? isOngoing = null,Object? resultKind = freezed,Object? cgpa = freezed,Object? cgpaScale = freezed,Object? resultClass = freezed,Object? verified = null,}) {
  return _then(_Education(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,institution: freezed == institution ? _self.institution : institution // ignore: cast_nullable_to_non_nullable
as String?,degree: freezed == degree ? _self.degree : degree // ignore: cast_nullable_to_non_nullable
as String?,program: freezed == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as String?,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,startYear: freezed == startYear ? _self.startYear : startYear // ignore: cast_nullable_to_non_nullable
as int?,endYear: freezed == endYear ? _self.endYear : endYear // ignore: cast_nullable_to_non_nullable
as int?,isOngoing: null == isOngoing ? _self.isOngoing : isOngoing // ignore: cast_nullable_to_non_nullable
as bool,resultKind: freezed == resultKind ? _self.resultKind : resultKind // ignore: cast_nullable_to_non_nullable
as String?,cgpa: freezed == cgpa ? _self.cgpa : cgpa // ignore: cast_nullable_to_non_nullable
as double?,cgpaScale: freezed == cgpaScale ? _self.cgpaScale : cgpaScale // ignore: cast_nullable_to_non_nullable
as double?,resultClass: freezed == resultClass ? _self.resultClass : resultClass // ignore: cast_nullable_to_non_nullable
as String?,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
