// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'skills_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SkillsState {

 bool get loading; bool get saving; List<UserSkill> get items; List<Skill> get catalog; DataFailure? get failure; ProfileFieldError? get fieldError;
/// Create a copy of SkillsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkillsStateCopyWith<SkillsState> get copyWith => _$SkillsStateCopyWithImpl<SkillsState>(this as SkillsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SkillsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkillsState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.saving, _this.saving) || other.saving == _this.saving)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.catalog, _this.catalog)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.fieldError, _this.fieldError) || other.fieldError == _this.fieldError));
}


@override
int get hashCode {
  final _this = this as SkillsState;
  return Object.hash(runtimeType,_this.loading,_this.saving,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.catalog),_this.failure,_this.fieldError);
}

@override
String toString() {
  final _this = this as SkillsState;
  return 'SkillsState(loading: ${_this.loading}, saving: ${_this.saving}, items: ${_this.items}, catalog: ${_this.catalog}, failure: ${_this.failure}, fieldError: ${_this.fieldError})';
}


}

/// @nodoc
abstract mixin class $SkillsStateCopyWith<$Res>  {
  factory $SkillsStateCopyWith(SkillsState value, $Res Function(SkillsState) _then) = _$SkillsStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool saving, List<UserSkill> items, List<Skill> catalog, DataFailure? failure, ProfileFieldError? fieldError
});




}
/// @nodoc
class _$SkillsStateCopyWithImpl<$Res>
    implements $SkillsStateCopyWith<$Res> {
  _$SkillsStateCopyWithImpl(this._self, this._then);

  final SkillsState _self;
  final $Res Function(SkillsState) _then;

/// Create a copy of SkillsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? saving = null,Object? items = null,Object? catalog = null,Object? failure = freezed,Object? fieldError = freezed,}) {
  return _then(SkillsState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<UserSkill>,catalog: null == catalog ? _self.catalog : catalog // ignore: cast_nullable_to_non_nullable
as List<Skill>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,fieldError: freezed == fieldError ? _self.fieldError : fieldError // ignore: cast_nullable_to_non_nullable
as ProfileFieldError?,
  ));
}

}


/// Adds pattern-matching-related methods to [SkillsState].
extension SkillsStatePatterns on SkillsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SkillsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SkillsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SkillsState value)  $default,){
final _that = this;
switch (_that) {
case _SkillsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SkillsState value)?  $default,){
final _that = this;
switch (_that) {
case _SkillsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool saving,  List<UserSkill> items,  List<Skill> catalog,  DataFailure? failure,  ProfileFieldError? fieldError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SkillsState() when $default != null:
return $default(_that.loading,_that.saving,_that.items,_that.catalog,_that.failure,_that.fieldError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool saving,  List<UserSkill> items,  List<Skill> catalog,  DataFailure? failure,  ProfileFieldError? fieldError)  $default,) {final _that = this;
switch (_that) {
case _SkillsState():
return $default(_that.loading,_that.saving,_that.items,_that.catalog,_that.failure,_that.fieldError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool saving,  List<UserSkill> items,  List<Skill> catalog,  DataFailure? failure,  ProfileFieldError? fieldError)?  $default,) {final _that = this;
switch (_that) {
case _SkillsState() when $default != null:
return $default(_that.loading,_that.saving,_that.items,_that.catalog,_that.failure,_that.fieldError);case _:
  return null;

}
}

}

/// @nodoc


class _SkillsState implements SkillsState {
  const _SkillsState({this.loading = true, this.saving = false,  List<UserSkill> items = const [],  List<Skill> catalog = const [], this.failure, this.fieldError}): _items = items,_catalog = catalog;
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool saving;
 final  List<UserSkill> _items;
@override@JsonKey() List<UserSkill> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<Skill> _catalog;
@override@JsonKey() List<Skill> get catalog {
  if (_catalog is EqualUnmodifiableListView) return _catalog;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_catalog);
}

@override final  DataFailure? failure;
@override final  ProfileFieldError? fieldError;

/// Create a copy of SkillsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkillsStateCopyWith<_SkillsState> get copyWith => __$SkillsStateCopyWithImpl<_SkillsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkillsState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.saving, saving) || other.saving == saving)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.catalog, _catalog)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.fieldError, fieldError) || other.fieldError == fieldError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,saving,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_catalog),failure,fieldError);
}

@override
String toString() {
    return 'SkillsState(loading: $loading, saving: $saving, items: $items, catalog: $catalog, failure: $failure, fieldError: $fieldError)';
}


}

/// @nodoc
abstract mixin class _$SkillsStateCopyWith<$Res> implements $SkillsStateCopyWith<$Res> {
  factory _$SkillsStateCopyWith(_SkillsState value, $Res Function(_SkillsState) _then) = __$SkillsStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool saving, List<UserSkill> items, List<Skill> catalog, DataFailure? failure, ProfileFieldError? fieldError
});




}
/// @nodoc
class __$SkillsStateCopyWithImpl<$Res>
    implements _$SkillsStateCopyWith<$Res> {
  __$SkillsStateCopyWithImpl(this._self, this._then);

  final _SkillsState _self;
  final $Res Function(_SkillsState) _then;

/// Create a copy of SkillsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? saving = null,Object? items = null,Object? catalog = null,Object? failure = freezed,Object? fieldError = freezed,}) {
  return _then(_SkillsState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<UserSkill>,catalog: null == catalog ? _self._catalog : catalog // ignore: cast_nullable_to_non_nullable
as List<Skill>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,fieldError: freezed == fieldError ? _self.fieldError : fieldError // ignore: cast_nullable_to_non_nullable
as ProfileFieldError?,
  ));
}


}

// dart format on
