// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Training {

 String? get id; String? get title; String? get provider; int? get year; String? get fileId;
/// Create a copy of Training
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingCopyWith<Training> get copyWith => _$TrainingCopyWithImpl<Training>(this as Training, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Training;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Training&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.fileId, _this.fileId) || other.fileId == _this.fileId));
}


@override
int get hashCode {
  final _this = this as Training;
  return Object.hash(runtimeType,_this.id,_this.title,_this.provider,_this.year,_this.fileId);
}

@override
String toString() {
  final _this = this as Training;
  return 'Training(id: ${_this.id}, title: ${_this.title}, provider: ${_this.provider}, year: ${_this.year}, fileId: ${_this.fileId})';
}


}

/// @nodoc
abstract mixin class $TrainingCopyWith<$Res>  {
  factory $TrainingCopyWith(Training value, $Res Function(Training) _then) = _$TrainingCopyWithImpl;
@useResult
$Res call({
 String? id, String? title, String? provider, int? year, String? fileId
});




}
/// @nodoc
class _$TrainingCopyWithImpl<$Res>
    implements $TrainingCopyWith<$Res> {
  _$TrainingCopyWithImpl(this._self, this._then);

  final Training _self;
  final $Res Function(Training) _then;

/// Create a copy of Training
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? provider = freezed,Object? year = freezed,Object? fileId = freezed,}) {
  return _then(Training(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,provider: freezed == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String?,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Training].
extension TrainingPatterns on Training {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Training value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Training() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Training value)  $default,){
final _that = this;
switch (_that) {
case _Training():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Training value)?  $default,){
final _that = this;
switch (_that) {
case _Training() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? title,  String? provider,  int? year,  String? fileId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Training() when $default != null:
return $default(_that.id,_that.title,_that.provider,_that.year,_that.fileId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? title,  String? provider,  int? year,  String? fileId)  $default,) {final _that = this;
switch (_that) {
case _Training():
return $default(_that.id,_that.title,_that.provider,_that.year,_that.fileId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? title,  String? provider,  int? year,  String? fileId)?  $default,) {final _that = this;
switch (_that) {
case _Training() when $default != null:
return $default(_that.id,_that.title,_that.provider,_that.year,_that.fileId);case _:
  return null;

}
}

}

/// @nodoc


class _Training implements Training {
  const _Training({this.id, this.title, this.provider, this.year, this.fileId});
  

@override final  String? id;
@override final  String? title;
@override final  String? provider;
@override final  int? year;
@override final  String? fileId;

/// Create a copy of Training
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingCopyWith<_Training> get copyWith => __$TrainingCopyWithImpl<_Training>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Training&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.year, year) || other.year == year)&&(identical(other.fileId, fileId) || other.fileId == fileId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,provider,year,fileId);
}

@override
String toString() {
    return 'Training(id: $id, title: $title, provider: $provider, year: $year, fileId: $fileId)';
}


}

/// @nodoc
abstract mixin class _$TrainingCopyWith<$Res> implements $TrainingCopyWith<$Res> {
  factory _$TrainingCopyWith(_Training value, $Res Function(_Training) _then) = __$TrainingCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? title, String? provider, int? year, String? fileId
});




}
/// @nodoc
class __$TrainingCopyWithImpl<$Res>
    implements _$TrainingCopyWith<$Res> {
  __$TrainingCopyWithImpl(this._self, this._then);

  final _Training _self;
  final $Res Function(_Training) _then;

/// Create a copy of Training
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? provider = freezed,Object? year = freezed,Object? fileId = freezed,}) {
  return _then(_Training(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,provider: freezed == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String?,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
