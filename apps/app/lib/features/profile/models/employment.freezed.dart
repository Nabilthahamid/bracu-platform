// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Employment {

 String? get id; String? get title; String? get companyName; String? get department; DateTime? get startDate; DateTime? get endDate; bool get isCurrent; String? get description;
/// Create a copy of Employment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmploymentCopyWith<Employment> get copyWith => _$EmploymentCopyWithImpl<Employment>(this as Employment, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Employment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Employment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.department, _this.department) || other.department == _this.department)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.isCurrent, _this.isCurrent) || other.isCurrent == _this.isCurrent)&&(identical(other.description, _this.description) || other.description == _this.description));
}


@override
int get hashCode {
  final _this = this as Employment;
  return Object.hash(runtimeType,_this.id,_this.title,_this.companyName,_this.department,_this.startDate,_this.endDate,_this.isCurrent,_this.description);
}

@override
String toString() {
  final _this = this as Employment;
  return 'Employment(id: ${_this.id}, title: ${_this.title}, companyName: ${_this.companyName}, department: ${_this.department}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, isCurrent: ${_this.isCurrent}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $EmploymentCopyWith<$Res>  {
  factory $EmploymentCopyWith(Employment value, $Res Function(Employment) _then) = _$EmploymentCopyWithImpl;
@useResult
$Res call({
 String? id, String? title, String? companyName, String? department, DateTime? startDate, DateTime? endDate, bool isCurrent, String? description
});




}
/// @nodoc
class _$EmploymentCopyWithImpl<$Res>
    implements $EmploymentCopyWith<$Res> {
  _$EmploymentCopyWithImpl(this._self, this._then);

  final Employment _self;
  final $Res Function(Employment) _then;

/// Create a copy of Employment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? companyName = freezed,Object? department = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? isCurrent = null,Object? description = freezed,}) {
  return _then(Employment(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Employment].
extension EmploymentPatterns on Employment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Employment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Employment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Employment value)  $default,){
final _that = this;
switch (_that) {
case _Employment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Employment value)?  $default,){
final _that = this;
switch (_that) {
case _Employment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? title,  String? companyName,  String? department,  DateTime? startDate,  DateTime? endDate,  bool isCurrent,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Employment() when $default != null:
return $default(_that.id,_that.title,_that.companyName,_that.department,_that.startDate,_that.endDate,_that.isCurrent,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? title,  String? companyName,  String? department,  DateTime? startDate,  DateTime? endDate,  bool isCurrent,  String? description)  $default,) {final _that = this;
switch (_that) {
case _Employment():
return $default(_that.id,_that.title,_that.companyName,_that.department,_that.startDate,_that.endDate,_that.isCurrent,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? title,  String? companyName,  String? department,  DateTime? startDate,  DateTime? endDate,  bool isCurrent,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _Employment() when $default != null:
return $default(_that.id,_that.title,_that.companyName,_that.department,_that.startDate,_that.endDate,_that.isCurrent,_that.description);case _:
  return null;

}
}

}

/// @nodoc


class _Employment implements Employment {
  const _Employment({this.id, this.title, this.companyName, this.department, this.startDate, this.endDate, this.isCurrent = false, this.description});
  

@override final  String? id;
@override final  String? title;
@override final  String? companyName;
@override final  String? department;
@override final  DateTime? startDate;
@override final  DateTime? endDate;
@override@JsonKey() final  bool isCurrent;
@override final  String? description;

/// Create a copy of Employment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmploymentCopyWith<_Employment> get copyWith => __$EmploymentCopyWithImpl<_Employment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Employment&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.department, department) || other.department == department)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.isCurrent, isCurrent) || other.isCurrent == isCurrent)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,companyName,department,startDate,endDate,isCurrent,description);
}

@override
String toString() {
    return 'Employment(id: $id, title: $title, companyName: $companyName, department: $department, startDate: $startDate, endDate: $endDate, isCurrent: $isCurrent, description: $description)';
}


}

/// @nodoc
abstract mixin class _$EmploymentCopyWith<$Res> implements $EmploymentCopyWith<$Res> {
  factory _$EmploymentCopyWith(_Employment value, $Res Function(_Employment) _then) = __$EmploymentCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? title, String? companyName, String? department, DateTime? startDate, DateTime? endDate, bool isCurrent, String? description
});




}
/// @nodoc
class __$EmploymentCopyWithImpl<$Res>
    implements _$EmploymentCopyWith<$Res> {
  __$EmploymentCopyWithImpl(this._self, this._then);

  final _Employment _self;
  final $Res Function(_Employment) _then;

/// Create a copy of Employment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? companyName = freezed,Object? department = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? isCurrent = null,Object? description = freezed,}) {
  return _then(_Employment(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
