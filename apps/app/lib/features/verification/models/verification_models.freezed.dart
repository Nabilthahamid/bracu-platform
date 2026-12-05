// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verification_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VerificationRecord {

 String get id; String get method; String get status; DateTime? get createdAt;
/// Create a copy of VerificationRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerificationRecordCopyWith<VerificationRecord> get copyWith => _$VerificationRecordCopyWithImpl<VerificationRecord>(this as VerificationRecord, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VerificationRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerificationRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.method, _this.method) || other.method == _this.method)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as VerificationRecord;
  return Object.hash(runtimeType,_this.id,_this.method,_this.status,_this.createdAt);
}

@override
String toString() {
  final _this = this as VerificationRecord;
  return 'VerificationRecord(id: ${_this.id}, method: ${_this.method}, status: ${_this.status}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $VerificationRecordCopyWith<$Res>  {
  factory $VerificationRecordCopyWith(VerificationRecord value, $Res Function(VerificationRecord) _then) = _$VerificationRecordCopyWithImpl;
@useResult
$Res call({
 String id, String method, String status, DateTime? createdAt
});




}
/// @nodoc
class _$VerificationRecordCopyWithImpl<$Res>
    implements $VerificationRecordCopyWith<$Res> {
  _$VerificationRecordCopyWithImpl(this._self, this._then);

  final VerificationRecord _self;
  final $Res Function(VerificationRecord) _then;

/// Create a copy of VerificationRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? method = null,Object? status = null,Object? createdAt = freezed,}) {
  return _then(VerificationRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [VerificationRecord].
extension VerificationRecordPatterns on VerificationRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerificationRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerificationRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerificationRecord value)  $default,){
final _that = this;
switch (_that) {
case _VerificationRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerificationRecord value)?  $default,){
final _that = this;
switch (_that) {
case _VerificationRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String method,  String status,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerificationRecord() when $default != null:
return $default(_that.id,_that.method,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String method,  String status,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _VerificationRecord():
return $default(_that.id,_that.method,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String method,  String status,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _VerificationRecord() when $default != null:
return $default(_that.id,_that.method,_that.status,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _VerificationRecord implements VerificationRecord {
  const _VerificationRecord({required this.id, required this.method, required this.status, this.createdAt});
  

@override final  String id;
@override final  String method;
@override final  String status;
@override final  DateTime? createdAt;

/// Create a copy of VerificationRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerificationRecordCopyWith<_VerificationRecord> get copyWith => __$VerificationRecordCopyWithImpl<_VerificationRecord>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerificationRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.method, method) || other.method == method)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,method,status,createdAt);
}

@override
String toString() {
    return 'VerificationRecord(id: $id, method: $method, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$VerificationRecordCopyWith<$Res> implements $VerificationRecordCopyWith<$Res> {
  factory _$VerificationRecordCopyWith(_VerificationRecord value, $Res Function(_VerificationRecord) _then) = __$VerificationRecordCopyWithImpl;
@override @useResult
$Res call({
 String id, String method, String status, DateTime? createdAt
});




}
/// @nodoc
class __$VerificationRecordCopyWithImpl<$Res>
    implements _$VerificationRecordCopyWith<$Res> {
  __$VerificationRecordCopyWithImpl(this._self, this._then);

  final _VerificationRecord _self;
  final $Res Function(_VerificationRecord) _then;

/// Create a copy of VerificationRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? method = null,Object? status = null,Object? createdAt = freezed,}) {
  return _then(_VerificationRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$VerificationState {

 bool get loading; bool get claiming; bool get claimed; List<VerificationRecord> get records; ClaimFailure? get claimFailure; DataFailure? get failure;
/// Create a copy of VerificationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerificationStateCopyWith<VerificationState> get copyWith => _$VerificationStateCopyWithImpl<VerificationState>(this as VerificationState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VerificationState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerificationState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.claiming, _this.claiming) || other.claiming == _this.claiming)&&(identical(other.claimed, _this.claimed) || other.claimed == _this.claimed)&&const DeepCollectionEquality().equals(other.records, _this.records)&&(identical(other.claimFailure, _this.claimFailure) || other.claimFailure == _this.claimFailure)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as VerificationState;
  return Object.hash(runtimeType,_this.loading,_this.claiming,_this.claimed,const DeepCollectionEquality().hash(_this.records),_this.claimFailure,_this.failure);
}

@override
String toString() {
  final _this = this as VerificationState;
  return 'VerificationState(loading: ${_this.loading}, claiming: ${_this.claiming}, claimed: ${_this.claimed}, records: ${_this.records}, claimFailure: ${_this.claimFailure}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $VerificationStateCopyWith<$Res>  {
  factory $VerificationStateCopyWith(VerificationState value, $Res Function(VerificationState) _then) = _$VerificationStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool claiming, bool claimed, List<VerificationRecord> records, ClaimFailure? claimFailure, DataFailure? failure
});




}
/// @nodoc
class _$VerificationStateCopyWithImpl<$Res>
    implements $VerificationStateCopyWith<$Res> {
  _$VerificationStateCopyWithImpl(this._self, this._then);

  final VerificationState _self;
  final $Res Function(VerificationState) _then;

/// Create a copy of VerificationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? claiming = null,Object? claimed = null,Object? records = null,Object? claimFailure = freezed,Object? failure = freezed,}) {
  return _then(VerificationState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,claiming: null == claiming ? _self.claiming : claiming // ignore: cast_nullable_to_non_nullable
as bool,claimed: null == claimed ? _self.claimed : claimed // ignore: cast_nullable_to_non_nullable
as bool,records: null == records ? _self.records : records // ignore: cast_nullable_to_non_nullable
as List<VerificationRecord>,claimFailure: freezed == claimFailure ? _self.claimFailure : claimFailure // ignore: cast_nullable_to_non_nullable
as ClaimFailure?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,
  ));
}

}


/// Adds pattern-matching-related methods to [VerificationState].
extension VerificationStatePatterns on VerificationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerificationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerificationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerificationState value)  $default,){
final _that = this;
switch (_that) {
case _VerificationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerificationState value)?  $default,){
final _that = this;
switch (_that) {
case _VerificationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool claiming,  bool claimed,  List<VerificationRecord> records,  ClaimFailure? claimFailure,  DataFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerificationState() when $default != null:
return $default(_that.loading,_that.claiming,_that.claimed,_that.records,_that.claimFailure,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool claiming,  bool claimed,  List<VerificationRecord> records,  ClaimFailure? claimFailure,  DataFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _VerificationState():
return $default(_that.loading,_that.claiming,_that.claimed,_that.records,_that.claimFailure,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool claiming,  bool claimed,  List<VerificationRecord> records,  ClaimFailure? claimFailure,  DataFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _VerificationState() when $default != null:
return $default(_that.loading,_that.claiming,_that.claimed,_that.records,_that.claimFailure,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _VerificationState implements VerificationState {
  const _VerificationState({this.loading = true, this.claiming = false, this.claimed = false,  List<VerificationRecord> records = const [], this.claimFailure, this.failure}): _records = records;
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool claiming;
@override@JsonKey() final  bool claimed;
 final  List<VerificationRecord> _records;
@override@JsonKey() List<VerificationRecord> get records {
  if (_records is EqualUnmodifiableListView) return _records;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_records);
}

@override final  ClaimFailure? claimFailure;
@override final  DataFailure? failure;

/// Create a copy of VerificationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerificationStateCopyWith<_VerificationState> get copyWith => __$VerificationStateCopyWithImpl<_VerificationState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerificationState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.claiming, claiming) || other.claiming == claiming)&&(identical(other.claimed, claimed) || other.claimed == claimed)&&const DeepCollectionEquality().equals(other.records, _records)&&(identical(other.claimFailure, claimFailure) || other.claimFailure == claimFailure)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,claiming,claimed,const DeepCollectionEquality().hash(_records),claimFailure,failure);
}

@override
String toString() {
    return 'VerificationState(loading: $loading, claiming: $claiming, claimed: $claimed, records: $records, claimFailure: $claimFailure, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$VerificationStateCopyWith<$Res> implements $VerificationStateCopyWith<$Res> {
  factory _$VerificationStateCopyWith(_VerificationState value, $Res Function(_VerificationState) _then) = __$VerificationStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool claiming, bool claimed, List<VerificationRecord> records, ClaimFailure? claimFailure, DataFailure? failure
});




}
/// @nodoc
class __$VerificationStateCopyWithImpl<$Res>
    implements _$VerificationStateCopyWith<$Res> {
  __$VerificationStateCopyWithImpl(this._self, this._then);

  final _VerificationState _self;
  final $Res Function(_VerificationState) _then;

/// Create a copy of VerificationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? claiming = null,Object? claimed = null,Object? records = null,Object? claimFailure = freezed,Object? failure = freezed,}) {
  return _then(_VerificationState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,claiming: null == claiming ? _self.claiming : claiming // ignore: cast_nullable_to_non_nullable
as bool,claimed: null == claimed ? _self.claimed : claimed // ignore: cast_nullable_to_non_nullable
as bool,records: null == records ? _self._records : records // ignore: cast_nullable_to_non_nullable
as List<VerificationRecord>,claimFailure: freezed == claimFailure ? _self.claimFailure : claimFailure // ignore: cast_nullable_to_non_nullable
as ClaimFailure?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,
  ));
}


}

// dart format on
