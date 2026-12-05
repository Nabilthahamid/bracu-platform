// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PendingVerification {

 String get id; String get method; String? get personName; String? get personEmail; String? get note; DateTime? get createdAt;
/// Create a copy of PendingVerification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingVerificationCopyWith<PendingVerification> get copyWith => _$PendingVerificationCopyWithImpl<PendingVerification>(this as PendingVerification, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PendingVerification;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingVerification&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.method, _this.method) || other.method == _this.method)&&(identical(other.personName, _this.personName) || other.personName == _this.personName)&&(identical(other.personEmail, _this.personEmail) || other.personEmail == _this.personEmail)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as PendingVerification;
  return Object.hash(runtimeType,_this.id,_this.method,_this.personName,_this.personEmail,_this.note,_this.createdAt);
}

@override
String toString() {
  final _this = this as PendingVerification;
  return 'PendingVerification(id: ${_this.id}, method: ${_this.method}, personName: ${_this.personName}, personEmail: ${_this.personEmail}, note: ${_this.note}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $PendingVerificationCopyWith<$Res>  {
  factory $PendingVerificationCopyWith(PendingVerification value, $Res Function(PendingVerification) _then) = _$PendingVerificationCopyWithImpl;
@useResult
$Res call({
 String id, String method, String? personName, String? personEmail, String? note, DateTime? createdAt
});




}
/// @nodoc
class _$PendingVerificationCopyWithImpl<$Res>
    implements $PendingVerificationCopyWith<$Res> {
  _$PendingVerificationCopyWithImpl(this._self, this._then);

  final PendingVerification _self;
  final $Res Function(PendingVerification) _then;

/// Create a copy of PendingVerification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? method = null,Object? personName = freezed,Object? personEmail = freezed,Object? note = freezed,Object? createdAt = freezed,}) {
  return _then(PendingVerification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,personName: freezed == personName ? _self.personName : personName // ignore: cast_nullable_to_non_nullable
as String?,personEmail: freezed == personEmail ? _self.personEmail : personEmail // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingVerification].
extension PendingVerificationPatterns on PendingVerification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingVerification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingVerification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingVerification value)  $default,){
final _that = this;
switch (_that) {
case _PendingVerification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingVerification value)?  $default,){
final _that = this;
switch (_that) {
case _PendingVerification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String method,  String? personName,  String? personEmail,  String? note,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingVerification() when $default != null:
return $default(_that.id,_that.method,_that.personName,_that.personEmail,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String method,  String? personName,  String? personEmail,  String? note,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _PendingVerification():
return $default(_that.id,_that.method,_that.personName,_that.personEmail,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String method,  String? personName,  String? personEmail,  String? note,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PendingVerification() when $default != null:
return $default(_that.id,_that.method,_that.personName,_that.personEmail,_that.note,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _PendingVerification implements PendingVerification {
  const _PendingVerification({required this.id, required this.method, this.personName, this.personEmail, this.note, this.createdAt});
  

@override final  String id;
@override final  String method;
@override final  String? personName;
@override final  String? personEmail;
@override final  String? note;
@override final  DateTime? createdAt;

/// Create a copy of PendingVerification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingVerificationCopyWith<_PendingVerification> get copyWith => __$PendingVerificationCopyWithImpl<_PendingVerification>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingVerification&&(identical(other.id, id) || other.id == id)&&(identical(other.method, method) || other.method == method)&&(identical(other.personName, personName) || other.personName == personName)&&(identical(other.personEmail, personEmail) || other.personEmail == personEmail)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,method,personName,personEmail,note,createdAt);
}

@override
String toString() {
    return 'PendingVerification(id: $id, method: $method, personName: $personName, personEmail: $personEmail, note: $note, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PendingVerificationCopyWith<$Res> implements $PendingVerificationCopyWith<$Res> {
  factory _$PendingVerificationCopyWith(_PendingVerification value, $Res Function(_PendingVerification) _then) = __$PendingVerificationCopyWithImpl;
@override @useResult
$Res call({
 String id, String method, String? personName, String? personEmail, String? note, DateTime? createdAt
});




}
/// @nodoc
class __$PendingVerificationCopyWithImpl<$Res>
    implements _$PendingVerificationCopyWith<$Res> {
  __$PendingVerificationCopyWithImpl(this._self, this._then);

  final _PendingVerification _self;
  final $Res Function(_PendingVerification) _then;

/// Create a copy of PendingVerification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? method = null,Object? personName = freezed,Object? personEmail = freezed,Object? note = freezed,Object? createdAt = freezed,}) {
  return _then(_PendingVerification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,personName: freezed == personName ? _self.personName : personName // ignore: cast_nullable_to_non_nullable
as String?,personEmail: freezed == personEmail ? _self.personEmail : personEmail // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$StaffState {

 bool get loading; List<PendingVerification> get pending; bool get reviewed; DataFailure? get failure;
/// Create a copy of StaffState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffStateCopyWith<StaffState> get copyWith => _$StaffStateCopyWithImpl<StaffState>(this as StaffState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StaffState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&const DeepCollectionEquality().equals(other.pending, _this.pending)&&(identical(other.reviewed, _this.reviewed) || other.reviewed == _this.reviewed)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as StaffState;
  return Object.hash(runtimeType,_this.loading,const DeepCollectionEquality().hash(_this.pending),_this.reviewed,_this.failure);
}

@override
String toString() {
  final _this = this as StaffState;
  return 'StaffState(loading: ${_this.loading}, pending: ${_this.pending}, reviewed: ${_this.reviewed}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $StaffStateCopyWith<$Res>  {
  factory $StaffStateCopyWith(StaffState value, $Res Function(StaffState) _then) = _$StaffStateCopyWithImpl;
@useResult
$Res call({
 bool loading, List<PendingVerification> pending, bool reviewed, DataFailure? failure
});




}
/// @nodoc
class _$StaffStateCopyWithImpl<$Res>
    implements $StaffStateCopyWith<$Res> {
  _$StaffStateCopyWithImpl(this._self, this._then);

  final StaffState _self;
  final $Res Function(StaffState) _then;

/// Create a copy of StaffState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? pending = null,Object? reviewed = null,Object? failure = freezed,}) {
  return _then(StaffState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as List<PendingVerification>,reviewed: null == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffState].
extension StaffStatePatterns on StaffState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffState value)  $default,){
final _that = this;
switch (_that) {
case _StaffState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffState value)?  $default,){
final _that = this;
switch (_that) {
case _StaffState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  List<PendingVerification> pending,  bool reviewed,  DataFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffState() when $default != null:
return $default(_that.loading,_that.pending,_that.reviewed,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  List<PendingVerification> pending,  bool reviewed,  DataFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _StaffState():
return $default(_that.loading,_that.pending,_that.reviewed,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  List<PendingVerification> pending,  bool reviewed,  DataFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _StaffState() when $default != null:
return $default(_that.loading,_that.pending,_that.reviewed,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _StaffState implements StaffState {
  const _StaffState({this.loading = true,  List<PendingVerification> pending = const [], this.reviewed = false, this.failure}): _pending = pending;
  

@override@JsonKey() final  bool loading;
 final  List<PendingVerification> _pending;
@override@JsonKey() List<PendingVerification> get pending {
  if (_pending is EqualUnmodifiableListView) return _pending;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pending);
}

@override@JsonKey() final  bool reviewed;
@override final  DataFailure? failure;

/// Create a copy of StaffState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffStateCopyWith<_StaffState> get copyWith => __$StaffStateCopyWithImpl<_StaffState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffState&&(identical(other.loading, loading) || other.loading == loading)&&const DeepCollectionEquality().equals(other.pending, _pending)&&(identical(other.reviewed, reviewed) || other.reviewed == reviewed)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,const DeepCollectionEquality().hash(_pending),reviewed,failure);
}

@override
String toString() {
    return 'StaffState(loading: $loading, pending: $pending, reviewed: $reviewed, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$StaffStateCopyWith<$Res> implements $StaffStateCopyWith<$Res> {
  factory _$StaffStateCopyWith(_StaffState value, $Res Function(_StaffState) _then) = __$StaffStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, List<PendingVerification> pending, bool reviewed, DataFailure? failure
});




}
/// @nodoc
class __$StaffStateCopyWithImpl<$Res>
    implements _$StaffStateCopyWith<$Res> {
  __$StaffStateCopyWithImpl(this._self, this._then);

  final _StaffState _self;
  final $Res Function(_StaffState) _then;

/// Create a copy of StaffState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? pending = null,Object? reviewed = null,Object? failure = freezed,}) {
  return _then(_StaffState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,pending: null == pending ? _self._pending : pending // ignore: cast_nullable_to_non_nullable
as List<PendingVerification>,reviewed: null == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,
  ));
}


}

// dart format on
