// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileState {

 bool get loading; bool get saving; bool get saved; ProfileBundle? get bundle;/// A 60-second link to the profile photo, or null when there is none.
 String? get photoUrl; DataFailure? get failure; ProfileFieldError? get fieldError;
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileStateCopyWith<ProfileState> get copyWith => _$ProfileStateCopyWithImpl<ProfileState>(this as ProfileState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProfileState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.saving, _this.saving) || other.saving == _this.saving)&&(identical(other.saved, _this.saved) || other.saved == _this.saved)&&(identical(other.bundle, _this.bundle) || other.bundle == _this.bundle)&&(identical(other.photoUrl, _this.photoUrl) || other.photoUrl == _this.photoUrl)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.fieldError, _this.fieldError) || other.fieldError == _this.fieldError));
}


@override
int get hashCode {
  final _this = this as ProfileState;
  return Object.hash(runtimeType,_this.loading,_this.saving,_this.saved,_this.bundle,_this.photoUrl,_this.failure,_this.fieldError);
}

@override
String toString() {
  final _this = this as ProfileState;
  return 'ProfileState(loading: ${_this.loading}, saving: ${_this.saving}, saved: ${_this.saved}, bundle: ${_this.bundle}, photoUrl: ${_this.photoUrl}, failure: ${_this.failure}, fieldError: ${_this.fieldError})';
}


}

/// @nodoc
abstract mixin class $ProfileStateCopyWith<$Res>  {
  factory $ProfileStateCopyWith(ProfileState value, $Res Function(ProfileState) _then) = _$ProfileStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool saving, bool saved, ProfileBundle? bundle, String? photoUrl, DataFailure? failure, ProfileFieldError? fieldError
});


$ProfileBundleCopyWith<$Res>? get bundle;

}
/// @nodoc
class _$ProfileStateCopyWithImpl<$Res>
    implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._self, this._then);

  final ProfileState _self;
  final $Res Function(ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? saving = null,Object? saved = null,Object? bundle = freezed,Object? photoUrl = freezed,Object? failure = freezed,Object? fieldError = freezed,}) {
  return _then(ProfileState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,bundle: freezed == bundle ? _self.bundle : bundle // ignore: cast_nullable_to_non_nullable
as ProfileBundle?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,fieldError: freezed == fieldError ? _self.fieldError : fieldError // ignore: cast_nullable_to_non_nullable
as ProfileFieldError?,
  ));
}
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileBundleCopyWith<$Res>? get bundle {
    if (_self.bundle == null) {
    return null;
  }

  return $ProfileBundleCopyWith<$Res>(_self.bundle!, (value) {
    return _then(_self.copyWith(bundle: value));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool saving,  bool saved,  ProfileBundle? bundle,  String? photoUrl,  DataFailure? failure,  ProfileFieldError? fieldError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.loading,_that.saving,_that.saved,_that.bundle,_that.photoUrl,_that.failure,_that.fieldError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool saving,  bool saved,  ProfileBundle? bundle,  String? photoUrl,  DataFailure? failure,  ProfileFieldError? fieldError)  $default,) {final _that = this;
switch (_that) {
case _ProfileState():
return $default(_that.loading,_that.saving,_that.saved,_that.bundle,_that.photoUrl,_that.failure,_that.fieldError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool saving,  bool saved,  ProfileBundle? bundle,  String? photoUrl,  DataFailure? failure,  ProfileFieldError? fieldError)?  $default,) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.loading,_that.saving,_that.saved,_that.bundle,_that.photoUrl,_that.failure,_that.fieldError);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileState implements ProfileState {
  const _ProfileState({this.loading = true, this.saving = false, this.saved = false, this.bundle, this.photoUrl, this.failure, this.fieldError});
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool saving;
@override@JsonKey() final  bool saved;
@override final  ProfileBundle? bundle;
/// A 60-second link to the profile photo, or null when there is none.
@override final  String? photoUrl;
@override final  DataFailure? failure;
@override final  ProfileFieldError? fieldError;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileStateCopyWith<_ProfileState> get copyWith => __$ProfileStateCopyWithImpl<_ProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.bundle, bundle) || other.bundle == bundle)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.fieldError, fieldError) || other.fieldError == fieldError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,saving,saved,bundle,photoUrl,failure,fieldError);
}

@override
String toString() {
    return 'ProfileState(loading: $loading, saving: $saving, saved: $saved, bundle: $bundle, photoUrl: $photoUrl, failure: $failure, fieldError: $fieldError)';
}


}

/// @nodoc
abstract mixin class _$ProfileStateCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileStateCopyWith(_ProfileState value, $Res Function(_ProfileState) _then) = __$ProfileStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool saving, bool saved, ProfileBundle? bundle, String? photoUrl, DataFailure? failure, ProfileFieldError? fieldError
});


@override $ProfileBundleCopyWith<$Res>? get bundle;

}
/// @nodoc
class __$ProfileStateCopyWithImpl<$Res>
    implements _$ProfileStateCopyWith<$Res> {
  __$ProfileStateCopyWithImpl(this._self, this._then);

  final _ProfileState _self;
  final $Res Function(_ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? saving = null,Object? saved = null,Object? bundle = freezed,Object? photoUrl = freezed,Object? failure = freezed,Object? fieldError = freezed,}) {
  return _then(_ProfileState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,bundle: freezed == bundle ? _self.bundle : bundle // ignore: cast_nullable_to_non_nullable
as ProfileBundle?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,fieldError: freezed == fieldError ? _self.fieldError : fieldError // ignore: cast_nullable_to_non_nullable
as ProfileFieldError?,
  ));
}

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileBundleCopyWith<$Res>? get bundle {
    if (_self.bundle == null) {
    return null;
  }

  return $ProfileBundleCopyWith<$Res>(_self.bundle!, (value) {
    return _then(_self.copyWith(bundle: value));
  });
}
}

/// @nodoc
mixin _$SectionListState<T> {

 bool get loading; bool get saving; bool get saved; List<T> get items; DataFailure? get failure; ProfileFieldError? get fieldError;
/// Create a copy of SectionListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SectionListStateCopyWith<T, SectionListState<T>> get copyWith => _$SectionListStateCopyWithImpl<T, SectionListState<T>>(this as SectionListState<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SectionListState<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SectionListState<T>&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.saving, _this.saving) || other.saving == _this.saving)&&(identical(other.saved, _this.saved) || other.saved == _this.saved)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.fieldError, _this.fieldError) || other.fieldError == _this.fieldError));
}


@override
int get hashCode {
  final _this = this as SectionListState<T>;
  return Object.hash(runtimeType,_this.loading,_this.saving,_this.saved,const DeepCollectionEquality().hash(_this.items),_this.failure,_this.fieldError);
}

@override
String toString() {
  final _this = this as SectionListState<T>;
  return 'SectionListState<$T>(loading: ${_this.loading}, saving: ${_this.saving}, saved: ${_this.saved}, items: ${_this.items}, failure: ${_this.failure}, fieldError: ${_this.fieldError})';
}


}

/// @nodoc
abstract mixin class $SectionListStateCopyWith<T,$Res>  {
  factory $SectionListStateCopyWith(SectionListState<T> value, $Res Function(SectionListState<T>) _then) = _$SectionListStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool saving, bool saved, List<T> items, DataFailure? failure, ProfileFieldError? fieldError
});




}
/// @nodoc
class _$SectionListStateCopyWithImpl<T,$Res>
    implements $SectionListStateCopyWith<T, $Res> {
  _$SectionListStateCopyWithImpl(this._self, this._then);

  final SectionListState<T> _self;
  final $Res Function(SectionListState<T>) _then;

/// Create a copy of SectionListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? saving = null,Object? saved = null,Object? items = null,Object? failure = freezed,Object? fieldError = freezed,}) {
  return _then(SectionListState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<T>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,fieldError: freezed == fieldError ? _self.fieldError : fieldError // ignore: cast_nullable_to_non_nullable
as ProfileFieldError?,
  ));
}

}


/// Adds pattern-matching-related methods to [SectionListState].
extension SectionListStatePatterns<T> on SectionListState<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SectionListState<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SectionListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SectionListState<T> value)  $default,){
final _that = this;
switch (_that) {
case _SectionListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SectionListState<T> value)?  $default,){
final _that = this;
switch (_that) {
case _SectionListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool saving,  bool saved,  List<T> items,  DataFailure? failure,  ProfileFieldError? fieldError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SectionListState() when $default != null:
return $default(_that.loading,_that.saving,_that.saved,_that.items,_that.failure,_that.fieldError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool saving,  bool saved,  List<T> items,  DataFailure? failure,  ProfileFieldError? fieldError)  $default,) {final _that = this;
switch (_that) {
case _SectionListState():
return $default(_that.loading,_that.saving,_that.saved,_that.items,_that.failure,_that.fieldError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool saving,  bool saved,  List<T> items,  DataFailure? failure,  ProfileFieldError? fieldError)?  $default,) {final _that = this;
switch (_that) {
case _SectionListState() when $default != null:
return $default(_that.loading,_that.saving,_that.saved,_that.items,_that.failure,_that.fieldError);case _:
  return null;

}
}

}

/// @nodoc


class _SectionListState<T> implements SectionListState<T> {
  const _SectionListState({this.loading = true, this.saving = false, this.saved = false,  List<T> items = const [], this.failure, this.fieldError}): _items = items;
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool saving;
@override@JsonKey() final  bool saved;
 final  List<T> _items;
@override@JsonKey() List<T> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  DataFailure? failure;
@override final  ProfileFieldError? fieldError;

/// Create a copy of SectionListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SectionListStateCopyWith<T, _SectionListState<T>> get copyWith => __$SectionListStateCopyWithImpl<T, _SectionListState<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SectionListState<T>&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.saved, saved) || other.saved == saved)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.fieldError, fieldError) || other.fieldError == fieldError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,saving,saved,const DeepCollectionEquality().hash(_items),failure,fieldError);
}

@override
String toString() {
    return 'SectionListState<$T>(loading: $loading, saving: $saving, saved: $saved, items: $items, failure: $failure, fieldError: $fieldError)';
}


}

/// @nodoc
abstract mixin class _$SectionListStateCopyWith<T,$Res> implements $SectionListStateCopyWith<T, $Res> {
  factory _$SectionListStateCopyWith(_SectionListState<T> value, $Res Function(_SectionListState<T>) _then) = __$SectionListStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool saving, bool saved, List<T> items, DataFailure? failure, ProfileFieldError? fieldError
});




}
/// @nodoc
class __$SectionListStateCopyWithImpl<T,$Res>
    implements _$SectionListStateCopyWith<T, $Res> {
  __$SectionListStateCopyWithImpl(this._self, this._then);

  final _SectionListState<T> _self;
  final $Res Function(_SectionListState<T>) _then;

/// Create a copy of SectionListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? saving = null,Object? saved = null,Object? items = null,Object? failure = freezed,Object? fieldError = freezed,}) {
  return _then(_SectionListState<T>(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<T>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,fieldError: freezed == fieldError ? _self.fieldError : fieldError // ignore: cast_nullable_to_non_nullable
as ProfileFieldError?,
  ));
}


}

/// @nodoc
mixin _$CompletenessState {

 int get score; List<String> get missing; bool get loaded;
/// Create a copy of CompletenessState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompletenessStateCopyWith<CompletenessState> get copyWith => _$CompletenessStateCopyWithImpl<CompletenessState>(this as CompletenessState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CompletenessState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompletenessState&&(identical(other.score, _this.score) || other.score == _this.score)&&const DeepCollectionEquality().equals(other.missing, _this.missing)&&(identical(other.loaded, _this.loaded) || other.loaded == _this.loaded));
}


@override
int get hashCode {
  final _this = this as CompletenessState;
  return Object.hash(runtimeType,_this.score,const DeepCollectionEquality().hash(_this.missing),_this.loaded);
}

@override
String toString() {
  final _this = this as CompletenessState;
  return 'CompletenessState(score: ${_this.score}, missing: ${_this.missing}, loaded: ${_this.loaded})';
}


}

/// @nodoc
abstract mixin class $CompletenessStateCopyWith<$Res>  {
  factory $CompletenessStateCopyWith(CompletenessState value, $Res Function(CompletenessState) _then) = _$CompletenessStateCopyWithImpl;
@useResult
$Res call({
 int score, List<String> missing, bool loaded
});




}
/// @nodoc
class _$CompletenessStateCopyWithImpl<$Res>
    implements $CompletenessStateCopyWith<$Res> {
  _$CompletenessStateCopyWithImpl(this._self, this._then);

  final CompletenessState _self;
  final $Res Function(CompletenessState) _then;

/// Create a copy of CompletenessState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? score = null,Object? missing = null,Object? loaded = null,}) {
  return _then(CompletenessState(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,missing: null == missing ? _self.missing : missing // ignore: cast_nullable_to_non_nullable
as List<String>,loaded: null == loaded ? _self.loaded : loaded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CompletenessState].
extension CompletenessStatePatterns on CompletenessState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompletenessState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompletenessState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompletenessState value)  $default,){
final _that = this;
switch (_that) {
case _CompletenessState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompletenessState value)?  $default,){
final _that = this;
switch (_that) {
case _CompletenessState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int score,  List<String> missing,  bool loaded)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompletenessState() when $default != null:
return $default(_that.score,_that.missing,_that.loaded);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int score,  List<String> missing,  bool loaded)  $default,) {final _that = this;
switch (_that) {
case _CompletenessState():
return $default(_that.score,_that.missing,_that.loaded);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int score,  List<String> missing,  bool loaded)?  $default,) {final _that = this;
switch (_that) {
case _CompletenessState() when $default != null:
return $default(_that.score,_that.missing,_that.loaded);case _:
  return null;

}
}

}

/// @nodoc


class _CompletenessState implements CompletenessState {
  const _CompletenessState({this.score = 0,  List<String> missing = const [], this.loaded = false}): _missing = missing;
  

@override@JsonKey() final  int score;
 final  List<String> _missing;
@override@JsonKey() List<String> get missing {
  if (_missing is EqualUnmodifiableListView) return _missing;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_missing);
}

@override@JsonKey() final  bool loaded;

/// Create a copy of CompletenessState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompletenessStateCopyWith<_CompletenessState> get copyWith => __$CompletenessStateCopyWithImpl<_CompletenessState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompletenessState&&(identical(other.score, score) || other.score == score)&&const DeepCollectionEquality().equals(other.missing, _missing)&&(identical(other.loaded, loaded) || other.loaded == loaded));
}


@override
int get hashCode {
    return Object.hash(runtimeType,score,const DeepCollectionEquality().hash(_missing),loaded);
}

@override
String toString() {
    return 'CompletenessState(score: $score, missing: $missing, loaded: $loaded)';
}


}

/// @nodoc
abstract mixin class _$CompletenessStateCopyWith<$Res> implements $CompletenessStateCopyWith<$Res> {
  factory _$CompletenessStateCopyWith(_CompletenessState value, $Res Function(_CompletenessState) _then) = __$CompletenessStateCopyWithImpl;
@override @useResult
$Res call({
 int score, List<String> missing, bool loaded
});




}
/// @nodoc
class __$CompletenessStateCopyWithImpl<$Res>
    implements _$CompletenessStateCopyWith<$Res> {
  __$CompletenessStateCopyWithImpl(this._self, this._then);

  final _CompletenessState _self;
  final $Res Function(_CompletenessState) _then;

/// Create a copy of CompletenessState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? score = null,Object? missing = null,Object? loaded = null,}) {
  return _then(_CompletenessState(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,missing: null == missing ? _self._missing : missing // ignore: cast_nullable_to_non_nullable
as List<String>,loaded: null == loaded ? _self.loaded : loaded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$CvState {

 String? get fileId; bool get uploading; bool get uploaded; ProfileFieldError? get fieldError; DataFailure? get failure;
/// Create a copy of CvState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CvStateCopyWith<CvState> get copyWith => _$CvStateCopyWithImpl<CvState>(this as CvState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CvState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CvState&&(identical(other.fileId, _this.fileId) || other.fileId == _this.fileId)&&(identical(other.uploading, _this.uploading) || other.uploading == _this.uploading)&&(identical(other.uploaded, _this.uploaded) || other.uploaded == _this.uploaded)&&(identical(other.fieldError, _this.fieldError) || other.fieldError == _this.fieldError)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as CvState;
  return Object.hash(runtimeType,_this.fileId,_this.uploading,_this.uploaded,_this.fieldError,_this.failure);
}

@override
String toString() {
  final _this = this as CvState;
  return 'CvState(fileId: ${_this.fileId}, uploading: ${_this.uploading}, uploaded: ${_this.uploaded}, fieldError: ${_this.fieldError}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $CvStateCopyWith<$Res>  {
  factory $CvStateCopyWith(CvState value, $Res Function(CvState) _then) = _$CvStateCopyWithImpl;
@useResult
$Res call({
 String? fileId, bool uploading, bool uploaded, ProfileFieldError? fieldError, DataFailure? failure
});




}
/// @nodoc
class _$CvStateCopyWithImpl<$Res>
    implements $CvStateCopyWith<$Res> {
  _$CvStateCopyWithImpl(this._self, this._then);

  final CvState _self;
  final $Res Function(CvState) _then;

/// Create a copy of CvState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fileId = freezed,Object? uploading = null,Object? uploaded = null,Object? fieldError = freezed,Object? failure = freezed,}) {
  return _then(CvState(
fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,uploading: null == uploading ? _self.uploading : uploading // ignore: cast_nullable_to_non_nullable
as bool,uploaded: null == uploaded ? _self.uploaded : uploaded // ignore: cast_nullable_to_non_nullable
as bool,fieldError: freezed == fieldError ? _self.fieldError : fieldError // ignore: cast_nullable_to_non_nullable
as ProfileFieldError?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,
  ));
}

}


/// Adds pattern-matching-related methods to [CvState].
extension CvStatePatterns on CvState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CvState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CvState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CvState value)  $default,){
final _that = this;
switch (_that) {
case _CvState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CvState value)?  $default,){
final _that = this;
switch (_that) {
case _CvState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? fileId,  bool uploading,  bool uploaded,  ProfileFieldError? fieldError,  DataFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CvState() when $default != null:
return $default(_that.fileId,_that.uploading,_that.uploaded,_that.fieldError,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? fileId,  bool uploading,  bool uploaded,  ProfileFieldError? fieldError,  DataFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _CvState():
return $default(_that.fileId,_that.uploading,_that.uploaded,_that.fieldError,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? fileId,  bool uploading,  bool uploaded,  ProfileFieldError? fieldError,  DataFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _CvState() when $default != null:
return $default(_that.fileId,_that.uploading,_that.uploaded,_that.fieldError,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _CvState implements CvState {
  const _CvState({this.fileId, this.uploading = false, this.uploaded = false, this.fieldError, this.failure});
  

@override final  String? fileId;
@override@JsonKey() final  bool uploading;
@override@JsonKey() final  bool uploaded;
@override final  ProfileFieldError? fieldError;
@override final  DataFailure? failure;

/// Create a copy of CvState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CvStateCopyWith<_CvState> get copyWith => __$CvStateCopyWithImpl<_CvState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CvState&&(identical(other.fileId, fileId) || other.fileId == fileId)&&(identical(other.uploading, uploading) || other.uploading == uploading)&&(identical(other.uploaded, uploaded) || other.uploaded == uploaded)&&(identical(other.fieldError, fieldError) || other.fieldError == fieldError)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,fileId,uploading,uploaded,fieldError,failure);
}

@override
String toString() {
    return 'CvState(fileId: $fileId, uploading: $uploading, uploaded: $uploaded, fieldError: $fieldError, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$CvStateCopyWith<$Res> implements $CvStateCopyWith<$Res> {
  factory _$CvStateCopyWith(_CvState value, $Res Function(_CvState) _then) = __$CvStateCopyWithImpl;
@override @useResult
$Res call({
 String? fileId, bool uploading, bool uploaded, ProfileFieldError? fieldError, DataFailure? failure
});




}
/// @nodoc
class __$CvStateCopyWithImpl<$Res>
    implements _$CvStateCopyWith<$Res> {
  __$CvStateCopyWithImpl(this._self, this._then);

  final _CvState _self;
  final $Res Function(_CvState) _then;

/// Create a copy of CvState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fileId = freezed,Object? uploading = null,Object? uploaded = null,Object? fieldError = freezed,Object? failure = freezed,}) {
  return _then(_CvState(
fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,uploading: null == uploading ? _self.uploading : uploading // ignore: cast_nullable_to_non_nullable
as bool,uploaded: null == uploaded ? _self.uploaded : uploaded // ignore: cast_nullable_to_non_nullable
as bool,fieldError: freezed == fieldError ? _self.fieldError : fieldError // ignore: cast_nullable_to_non_nullable
as ProfileFieldError?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,
  ));
}


}

/// @nodoc
mixin _$MemberProfileState {

 bool get loading; ProfileBundle? get bundle; DataFailure? get failure;
/// Create a copy of MemberProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberProfileStateCopyWith<MemberProfileState> get copyWith => _$MemberProfileStateCopyWithImpl<MemberProfileState>(this as MemberProfileState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MemberProfileState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberProfileState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.bundle, _this.bundle) || other.bundle == _this.bundle)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as MemberProfileState;
  return Object.hash(runtimeType,_this.loading,_this.bundle,_this.failure);
}

@override
String toString() {
  final _this = this as MemberProfileState;
  return 'MemberProfileState(loading: ${_this.loading}, bundle: ${_this.bundle}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $MemberProfileStateCopyWith<$Res>  {
  factory $MemberProfileStateCopyWith(MemberProfileState value, $Res Function(MemberProfileState) _then) = _$MemberProfileStateCopyWithImpl;
@useResult
$Res call({
 bool loading, ProfileBundle? bundle, DataFailure? failure
});


$ProfileBundleCopyWith<$Res>? get bundle;

}
/// @nodoc
class _$MemberProfileStateCopyWithImpl<$Res>
    implements $MemberProfileStateCopyWith<$Res> {
  _$MemberProfileStateCopyWithImpl(this._self, this._then);

  final MemberProfileState _self;
  final $Res Function(MemberProfileState) _then;

/// Create a copy of MemberProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? bundle = freezed,Object? failure = freezed,}) {
  return _then(MemberProfileState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,bundle: freezed == bundle ? _self.bundle : bundle // ignore: cast_nullable_to_non_nullable
as ProfileBundle?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,
  ));
}
/// Create a copy of MemberProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileBundleCopyWith<$Res>? get bundle {
    if (_self.bundle == null) {
    return null;
  }

  return $ProfileBundleCopyWith<$Res>(_self.bundle!, (value) {
    return _then(_self.copyWith(bundle: value));
  });
}
}


/// Adds pattern-matching-related methods to [MemberProfileState].
extension MemberProfileStatePatterns on MemberProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberProfileState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberProfileState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberProfileState value)  $default,){
final _that = this;
switch (_that) {
case _MemberProfileState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberProfileState value)?  $default,){
final _that = this;
switch (_that) {
case _MemberProfileState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  ProfileBundle? bundle,  DataFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberProfileState() when $default != null:
return $default(_that.loading,_that.bundle,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  ProfileBundle? bundle,  DataFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _MemberProfileState():
return $default(_that.loading,_that.bundle,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  ProfileBundle? bundle,  DataFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _MemberProfileState() when $default != null:
return $default(_that.loading,_that.bundle,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _MemberProfileState implements MemberProfileState {
  const _MemberProfileState({this.loading = true, this.bundle, this.failure});
  

@override@JsonKey() final  bool loading;
@override final  ProfileBundle? bundle;
@override final  DataFailure? failure;

/// Create a copy of MemberProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberProfileStateCopyWith<_MemberProfileState> get copyWith => __$MemberProfileStateCopyWithImpl<_MemberProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberProfileState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.bundle, bundle) || other.bundle == bundle)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,bundle,failure);
}

@override
String toString() {
    return 'MemberProfileState(loading: $loading, bundle: $bundle, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$MemberProfileStateCopyWith<$Res> implements $MemberProfileStateCopyWith<$Res> {
  factory _$MemberProfileStateCopyWith(_MemberProfileState value, $Res Function(_MemberProfileState) _then) = __$MemberProfileStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, ProfileBundle? bundle, DataFailure? failure
});


@override $ProfileBundleCopyWith<$Res>? get bundle;

}
/// @nodoc
class __$MemberProfileStateCopyWithImpl<$Res>
    implements _$MemberProfileStateCopyWith<$Res> {
  __$MemberProfileStateCopyWithImpl(this._self, this._then);

  final _MemberProfileState _self;
  final $Res Function(_MemberProfileState) _then;

/// Create a copy of MemberProfileState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? bundle = freezed,Object? failure = freezed,}) {
  return _then(_MemberProfileState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,bundle: freezed == bundle ? _self.bundle : bundle // ignore: cast_nullable_to_non_nullable
as ProfileBundle?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,
  ));
}

/// Create a copy of MemberProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileBundleCopyWith<$Res>? get bundle {
    if (_self.bundle == null) {
    return null;
  }

  return $ProfileBundleCopyWith<$Res>(_self.bundle!, (value) {
    return _then(_self.copyWith(bundle: value));
  });
}
}

// dart format on
