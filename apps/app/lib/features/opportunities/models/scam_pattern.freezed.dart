// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scam_pattern.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScamPattern {

 String get id; String get signal; String get pattern; bool get isActive;
/// Create a copy of ScamPattern
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScamPatternCopyWith<ScamPattern> get copyWith => _$ScamPatternCopyWithImpl<ScamPattern>(this as ScamPattern, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScamPattern;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScamPattern&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.signal, _this.signal) || other.signal == _this.signal)&&(identical(other.pattern, _this.pattern) || other.pattern == _this.pattern)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive));
}


@override
int get hashCode {
  final _this = this as ScamPattern;
  return Object.hash(runtimeType,_this.id,_this.signal,_this.pattern,_this.isActive);
}

@override
String toString() {
  final _this = this as ScamPattern;
  return 'ScamPattern(id: ${_this.id}, signal: ${_this.signal}, pattern: ${_this.pattern}, isActive: ${_this.isActive})';
}


}

/// @nodoc
abstract mixin class $ScamPatternCopyWith<$Res>  {
  factory $ScamPatternCopyWith(ScamPattern value, $Res Function(ScamPattern) _then) = _$ScamPatternCopyWithImpl;
@useResult
$Res call({
 String id, String signal, String pattern, bool isActive
});




}
/// @nodoc
class _$ScamPatternCopyWithImpl<$Res>
    implements $ScamPatternCopyWith<$Res> {
  _$ScamPatternCopyWithImpl(this._self, this._then);

  final ScamPattern _self;
  final $Res Function(ScamPattern) _then;

/// Create a copy of ScamPattern
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? signal = null,Object? pattern = null,Object? isActive = null,}) {
  return _then(ScamPattern(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,signal: null == signal ? _self.signal : signal // ignore: cast_nullable_to_non_nullable
as String,pattern: null == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ScamPattern].
extension ScamPatternPatterns on ScamPattern {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScamPattern value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScamPattern() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScamPattern value)  $default,){
final _that = this;
switch (_that) {
case _ScamPattern():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScamPattern value)?  $default,){
final _that = this;
switch (_that) {
case _ScamPattern() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String signal,  String pattern,  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScamPattern() when $default != null:
return $default(_that.id,_that.signal,_that.pattern,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String signal,  String pattern,  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _ScamPattern():
return $default(_that.id,_that.signal,_that.pattern,_that.isActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String signal,  String pattern,  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _ScamPattern() when $default != null:
return $default(_that.id,_that.signal,_that.pattern,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc


class _ScamPattern implements ScamPattern {
  const _ScamPattern({required this.id, required this.signal, required this.pattern, this.isActive = true});
  

@override final  String id;
@override final  String signal;
@override final  String pattern;
@override@JsonKey() final  bool isActive;

/// Create a copy of ScamPattern
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScamPatternCopyWith<_ScamPattern> get copyWith => __$ScamPatternCopyWithImpl<_ScamPattern>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScamPattern&&(identical(other.id, id) || other.id == id)&&(identical(other.signal, signal) || other.signal == signal)&&(identical(other.pattern, pattern) || other.pattern == pattern)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,signal,pattern,isActive);
}

@override
String toString() {
    return 'ScamPattern(id: $id, signal: $signal, pattern: $pattern, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$ScamPatternCopyWith<$Res> implements $ScamPatternCopyWith<$Res> {
  factory _$ScamPatternCopyWith(_ScamPattern value, $Res Function(_ScamPattern) _then) = __$ScamPatternCopyWithImpl;
@override @useResult
$Res call({
 String id, String signal, String pattern, bool isActive
});




}
/// @nodoc
class __$ScamPatternCopyWithImpl<$Res>
    implements _$ScamPatternCopyWith<$Res> {
  __$ScamPatternCopyWithImpl(this._self, this._then);

  final _ScamPattern _self;
  final $Res Function(_ScamPattern) _then;

/// Create a copy of ScamPattern
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? signal = null,Object? pattern = null,Object? isActive = null,}) {
  return _then(_ScamPattern(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,signal: null == signal ? _self.signal : signal // ignore: cast_nullable_to_non_nullable
as String,pattern: null == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$ScamKeywordState {

 bool get loading; List<ScamPattern> get items; OpportunityError? get error;
/// Create a copy of ScamKeywordState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScamKeywordStateCopyWith<ScamKeywordState> get copyWith => _$ScamKeywordStateCopyWithImpl<ScamKeywordState>(this as ScamKeywordState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScamKeywordState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScamKeywordState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as ScamKeywordState;
  return Object.hash(runtimeType,_this.loading,const DeepCollectionEquality().hash(_this.items),_this.error);
}

@override
String toString() {
  final _this = this as ScamKeywordState;
  return 'ScamKeywordState(loading: ${_this.loading}, items: ${_this.items}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $ScamKeywordStateCopyWith<$Res>  {
  factory $ScamKeywordStateCopyWith(ScamKeywordState value, $Res Function(ScamKeywordState) _then) = _$ScamKeywordStateCopyWithImpl;
@useResult
$Res call({
 bool loading, List<ScamPattern> items, OpportunityError? error
});




}
/// @nodoc
class _$ScamKeywordStateCopyWithImpl<$Res>
    implements $ScamKeywordStateCopyWith<$Res> {
  _$ScamKeywordStateCopyWithImpl(this._self, this._then);

  final ScamKeywordState _self;
  final $Res Function(ScamKeywordState) _then;

/// Create a copy of ScamKeywordState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? items = null,Object? error = freezed,}) {
  return _then(ScamKeywordState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ScamPattern>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

}


/// Adds pattern-matching-related methods to [ScamKeywordState].
extension ScamKeywordStatePatterns on ScamKeywordState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScamKeywordState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScamKeywordState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScamKeywordState value)  $default,){
final _that = this;
switch (_that) {
case _ScamKeywordState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScamKeywordState value)?  $default,){
final _that = this;
switch (_that) {
case _ScamKeywordState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  List<ScamPattern> items,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScamKeywordState() when $default != null:
return $default(_that.loading,_that.items,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  List<ScamPattern> items,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _ScamKeywordState():
return $default(_that.loading,_that.items,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  List<ScamPattern> items,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _ScamKeywordState() when $default != null:
return $default(_that.loading,_that.items,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _ScamKeywordState implements ScamKeywordState {
  const _ScamKeywordState({this.loading = true,  List<ScamPattern> items = const [], this.error}): _items = items;
  

@override@JsonKey() final  bool loading;
 final  List<ScamPattern> _items;
@override@JsonKey() List<ScamPattern> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  OpportunityError? error;

/// Create a copy of ScamKeywordState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScamKeywordStateCopyWith<_ScamKeywordState> get copyWith => __$ScamKeywordStateCopyWithImpl<_ScamKeywordState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScamKeywordState&&(identical(other.loading, loading) || other.loading == loading)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,const DeepCollectionEquality().hash(_items),error);
}

@override
String toString() {
    return 'ScamKeywordState(loading: $loading, items: $items, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ScamKeywordStateCopyWith<$Res> implements $ScamKeywordStateCopyWith<$Res> {
  factory _$ScamKeywordStateCopyWith(_ScamKeywordState value, $Res Function(_ScamKeywordState) _then) = __$ScamKeywordStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, List<ScamPattern> items, OpportunityError? error
});




}
/// @nodoc
class __$ScamKeywordStateCopyWithImpl<$Res>
    implements _$ScamKeywordStateCopyWith<$Res> {
  __$ScamKeywordStateCopyWithImpl(this._self, this._then);

  final _ScamKeywordState _self;
  final $Res Function(_ScamKeywordState) _then;

/// Create a copy of ScamKeywordState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? items = null,Object? error = freezed,}) {
  return _then(_ScamKeywordState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ScamPattern>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}


}

// dart format on
