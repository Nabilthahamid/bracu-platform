// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'language_skill.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LanguageSkill {

 String? get id; String? get name; LanguageLevel get read; LanguageLevel get write; LanguageLevel get speak;
/// Create a copy of LanguageSkill
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LanguageSkillCopyWith<LanguageSkill> get copyWith => _$LanguageSkillCopyWithImpl<LanguageSkill>(this as LanguageSkill, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LanguageSkill;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LanguageSkill&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.read, _this.read) || other.read == _this.read)&&(identical(other.write, _this.write) || other.write == _this.write)&&(identical(other.speak, _this.speak) || other.speak == _this.speak));
}


@override
int get hashCode {
  final _this = this as LanguageSkill;
  return Object.hash(runtimeType,_this.id,_this.name,_this.read,_this.write,_this.speak);
}

@override
String toString() {
  final _this = this as LanguageSkill;
  return 'LanguageSkill(id: ${_this.id}, name: ${_this.name}, read: ${_this.read}, write: ${_this.write}, speak: ${_this.speak})';
}


}

/// @nodoc
abstract mixin class $LanguageSkillCopyWith<$Res>  {
  factory $LanguageSkillCopyWith(LanguageSkill value, $Res Function(LanguageSkill) _then) = _$LanguageSkillCopyWithImpl;
@useResult
$Res call({
 String? id, String? name, LanguageLevel read, LanguageLevel write, LanguageLevel speak
});




}
/// @nodoc
class _$LanguageSkillCopyWithImpl<$Res>
    implements $LanguageSkillCopyWith<$Res> {
  _$LanguageSkillCopyWithImpl(this._self, this._then);

  final LanguageSkill _self;
  final $Res Function(LanguageSkill) _then;

/// Create a copy of LanguageSkill
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? read = null,Object? write = null,Object? speak = null,}) {
  return _then(LanguageSkill(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as LanguageLevel,write: null == write ? _self.write : write // ignore: cast_nullable_to_non_nullable
as LanguageLevel,speak: null == speak ? _self.speak : speak // ignore: cast_nullable_to_non_nullable
as LanguageLevel,
  ));
}

}


/// Adds pattern-matching-related methods to [LanguageSkill].
extension LanguageSkillPatterns on LanguageSkill {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LanguageSkill value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LanguageSkill() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LanguageSkill value)  $default,){
final _that = this;
switch (_that) {
case _LanguageSkill():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LanguageSkill value)?  $default,){
final _that = this;
switch (_that) {
case _LanguageSkill() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? name,  LanguageLevel read,  LanguageLevel write,  LanguageLevel speak)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LanguageSkill() when $default != null:
return $default(_that.id,_that.name,_that.read,_that.write,_that.speak);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? name,  LanguageLevel read,  LanguageLevel write,  LanguageLevel speak)  $default,) {final _that = this;
switch (_that) {
case _LanguageSkill():
return $default(_that.id,_that.name,_that.read,_that.write,_that.speak);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? name,  LanguageLevel read,  LanguageLevel write,  LanguageLevel speak)?  $default,) {final _that = this;
switch (_that) {
case _LanguageSkill() when $default != null:
return $default(_that.id,_that.name,_that.read,_that.write,_that.speak);case _:
  return null;

}
}

}

/// @nodoc


class _LanguageSkill implements LanguageSkill {
  const _LanguageSkill({this.id, this.name, this.read = LanguageLevel.good, this.write = LanguageLevel.good, this.speak = LanguageLevel.good});
  

@override final  String? id;
@override final  String? name;
@override@JsonKey() final  LanguageLevel read;
@override@JsonKey() final  LanguageLevel write;
@override@JsonKey() final  LanguageLevel speak;

/// Create a copy of LanguageSkill
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LanguageSkillCopyWith<_LanguageSkill> get copyWith => __$LanguageSkillCopyWithImpl<_LanguageSkill>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LanguageSkill&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.read, read) || other.read == read)&&(identical(other.write, write) || other.write == write)&&(identical(other.speak, speak) || other.speak == speak));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,read,write,speak);
}

@override
String toString() {
    return 'LanguageSkill(id: $id, name: $name, read: $read, write: $write, speak: $speak)';
}


}

/// @nodoc
abstract mixin class _$LanguageSkillCopyWith<$Res> implements $LanguageSkillCopyWith<$Res> {
  factory _$LanguageSkillCopyWith(_LanguageSkill value, $Res Function(_LanguageSkill) _then) = __$LanguageSkillCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name, LanguageLevel read, LanguageLevel write, LanguageLevel speak
});




}
/// @nodoc
class __$LanguageSkillCopyWithImpl<$Res>
    implements _$LanguageSkillCopyWith<$Res> {
  __$LanguageSkillCopyWithImpl(this._self, this._then);

  final _LanguageSkill _self;
  final $Res Function(_LanguageSkill) _then;

/// Create a copy of LanguageSkill
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? read = null,Object? write = null,Object? speak = null,}) {
  return _then(_LanguageSkill(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as LanguageLevel,write: null == write ? _self.write : write // ignore: cast_nullable_to_non_nullable
as LanguageLevel,speak: null == speak ? _self.speak : speak // ignore: cast_nullable_to_non_nullable
as LanguageLevel,
  ));
}


}

// dart format on
