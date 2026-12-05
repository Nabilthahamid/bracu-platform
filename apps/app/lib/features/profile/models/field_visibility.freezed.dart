// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'field_visibility.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FieldVisibility {

 String get field; FieldLevel get level;
/// Create a copy of FieldVisibility
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FieldVisibilityCopyWith<FieldVisibility> get copyWith => _$FieldVisibilityCopyWithImpl<FieldVisibility>(this as FieldVisibility, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FieldVisibility;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FieldVisibility&&(identical(other.field, _this.field) || other.field == _this.field)&&(identical(other.level, _this.level) || other.level == _this.level));
}


@override
int get hashCode {
  final _this = this as FieldVisibility;
  return Object.hash(runtimeType,_this.field,_this.level);
}

@override
String toString() {
  final _this = this as FieldVisibility;
  return 'FieldVisibility(field: ${_this.field}, level: ${_this.level})';
}


}

/// @nodoc
abstract mixin class $FieldVisibilityCopyWith<$Res>  {
  factory $FieldVisibilityCopyWith(FieldVisibility value, $Res Function(FieldVisibility) _then) = _$FieldVisibilityCopyWithImpl;
@useResult
$Res call({
 String field, FieldLevel level
});




}
/// @nodoc
class _$FieldVisibilityCopyWithImpl<$Res>
    implements $FieldVisibilityCopyWith<$Res> {
  _$FieldVisibilityCopyWithImpl(this._self, this._then);

  final FieldVisibility _self;
  final $Res Function(FieldVisibility) _then;

/// Create a copy of FieldVisibility
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? field = null,Object? level = null,}) {
  return _then(FieldVisibility(
field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as FieldLevel,
  ));
}

}


/// Adds pattern-matching-related methods to [FieldVisibility].
extension FieldVisibilityPatterns on FieldVisibility {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FieldVisibility value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FieldVisibility() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FieldVisibility value)  $default,){
final _that = this;
switch (_that) {
case _FieldVisibility():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FieldVisibility value)?  $default,){
final _that = this;
switch (_that) {
case _FieldVisibility() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String field,  FieldLevel level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FieldVisibility() when $default != null:
return $default(_that.field,_that.level);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String field,  FieldLevel level)  $default,) {final _that = this;
switch (_that) {
case _FieldVisibility():
return $default(_that.field,_that.level);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String field,  FieldLevel level)?  $default,) {final _that = this;
switch (_that) {
case _FieldVisibility() when $default != null:
return $default(_that.field,_that.level);case _:
  return null;

}
}

}

/// @nodoc


class _FieldVisibility implements FieldVisibility {
  const _FieldVisibility({required this.field, this.level = FieldLevel.members});
  

@override final  String field;
@override@JsonKey() final  FieldLevel level;

/// Create a copy of FieldVisibility
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FieldVisibilityCopyWith<_FieldVisibility> get copyWith => __$FieldVisibilityCopyWithImpl<_FieldVisibility>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FieldVisibility&&(identical(other.field, field) || other.field == field)&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode {
    return Object.hash(runtimeType,field,level);
}

@override
String toString() {
    return 'FieldVisibility(field: $field, level: $level)';
}


}

/// @nodoc
abstract mixin class _$FieldVisibilityCopyWith<$Res> implements $FieldVisibilityCopyWith<$Res> {
  factory _$FieldVisibilityCopyWith(_FieldVisibility value, $Res Function(_FieldVisibility) _then) = __$FieldVisibilityCopyWithImpl;
@override @useResult
$Res call({
 String field, FieldLevel level
});




}
/// @nodoc
class __$FieldVisibilityCopyWithImpl<$Res>
    implements _$FieldVisibilityCopyWith<$Res> {
  __$FieldVisibilityCopyWithImpl(this._self, this._then);

  final _FieldVisibility _self;
  final $Res Function(_FieldVisibility) _then;

/// Create a copy of FieldVisibility
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? field = null,Object? level = null,}) {
  return _then(_FieldVisibility(
field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as FieldLevel,
  ));
}


}

// dart format on
