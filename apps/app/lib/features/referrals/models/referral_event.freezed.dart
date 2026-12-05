// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'referral_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReferralEvent {

 ReferralStatus? get from; ReferralStatus get to; DateTime? get at; String? get note; bool get byMe;
/// Create a copy of ReferralEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReferralEventCopyWith<ReferralEvent> get copyWith => _$ReferralEventCopyWithImpl<ReferralEvent>(this as ReferralEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReferralEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReferralEvent&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to)&&(identical(other.at, _this.at) || other.at == _this.at)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.byMe, _this.byMe) || other.byMe == _this.byMe));
}


@override
int get hashCode {
  final _this = this as ReferralEvent;
  return Object.hash(runtimeType,_this.from,_this.to,_this.at,_this.note,_this.byMe);
}

@override
String toString() {
  final _this = this as ReferralEvent;
  return 'ReferralEvent(from: ${_this.from}, to: ${_this.to}, at: ${_this.at}, note: ${_this.note}, byMe: ${_this.byMe})';
}


}

/// @nodoc
abstract mixin class $ReferralEventCopyWith<$Res>  {
  factory $ReferralEventCopyWith(ReferralEvent value, $Res Function(ReferralEvent) _then) = _$ReferralEventCopyWithImpl;
@useResult
$Res call({
 ReferralStatus? from, ReferralStatus to, DateTime? at, String? note, bool byMe
});




}
/// @nodoc
class _$ReferralEventCopyWithImpl<$Res>
    implements $ReferralEventCopyWith<$Res> {
  _$ReferralEventCopyWithImpl(this._self, this._then);

  final ReferralEvent _self;
  final $Res Function(ReferralEvent) _then;

/// Create a copy of ReferralEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = freezed,Object? to = null,Object? at = freezed,Object? note = freezed,Object? byMe = null,}) {
  return _then(ReferralEvent(
from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as ReferralStatus?,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as ReferralStatus,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,byMe: null == byMe ? _self.byMe : byMe // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ReferralEvent].
extension ReferralEventPatterns on ReferralEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReferralEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReferralEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReferralEvent value)  $default,){
final _that = this;
switch (_that) {
case _ReferralEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReferralEvent value)?  $default,){
final _that = this;
switch (_that) {
case _ReferralEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReferralStatus? from,  ReferralStatus to,  DateTime? at,  String? note,  bool byMe)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReferralEvent() when $default != null:
return $default(_that.from,_that.to,_that.at,_that.note,_that.byMe);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReferralStatus? from,  ReferralStatus to,  DateTime? at,  String? note,  bool byMe)  $default,) {final _that = this;
switch (_that) {
case _ReferralEvent():
return $default(_that.from,_that.to,_that.at,_that.note,_that.byMe);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReferralStatus? from,  ReferralStatus to,  DateTime? at,  String? note,  bool byMe)?  $default,) {final _that = this;
switch (_that) {
case _ReferralEvent() when $default != null:
return $default(_that.from,_that.to,_that.at,_that.note,_that.byMe);case _:
  return null;

}
}

}

/// @nodoc


class _ReferralEvent implements ReferralEvent {
  const _ReferralEvent({this.from, required this.to, this.at, this.note, this.byMe = false});
  

@override final  ReferralStatus? from;
@override final  ReferralStatus to;
@override final  DateTime? at;
@override final  String? note;
@override@JsonKey() final  bool byMe;

/// Create a copy of ReferralEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReferralEventCopyWith<_ReferralEvent> get copyWith => __$ReferralEventCopyWithImpl<_ReferralEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReferralEvent&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.at, at) || other.at == at)&&(identical(other.note, note) || other.note == note)&&(identical(other.byMe, byMe) || other.byMe == byMe));
}


@override
int get hashCode {
    return Object.hash(runtimeType,from,to,at,note,byMe);
}

@override
String toString() {
    return 'ReferralEvent(from: $from, to: $to, at: $at, note: $note, byMe: $byMe)';
}


}

/// @nodoc
abstract mixin class _$ReferralEventCopyWith<$Res> implements $ReferralEventCopyWith<$Res> {
  factory _$ReferralEventCopyWith(_ReferralEvent value, $Res Function(_ReferralEvent) _then) = __$ReferralEventCopyWithImpl;
@override @useResult
$Res call({
 ReferralStatus? from, ReferralStatus to, DateTime? at, String? note, bool byMe
});




}
/// @nodoc
class __$ReferralEventCopyWithImpl<$Res>
    implements _$ReferralEventCopyWith<$Res> {
  __$ReferralEventCopyWithImpl(this._self, this._then);

  final _ReferralEvent _self;
  final $Res Function(_ReferralEvent) _then;

/// Create a copy of ReferralEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? from = freezed,Object? to = null,Object? at = freezed,Object? note = freezed,Object? byMe = null,}) {
  return _then(_ReferralEvent(
from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as ReferralStatus?,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as ReferralStatus,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,byMe: null == byMe ? _self.byMe : byMe // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
