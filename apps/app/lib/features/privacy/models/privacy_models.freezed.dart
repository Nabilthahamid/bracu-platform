// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'privacy_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DataRequest {

 String get id; RequestKind get kind; String get status; DateTime? get requestedAt;
/// Create a copy of DataRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DataRequestCopyWith<DataRequest> get copyWith => _$DataRequestCopyWithImpl<DataRequest>(this as DataRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DataRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DataRequest&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.requestedAt, _this.requestedAt) || other.requestedAt == _this.requestedAt));
}


@override
int get hashCode {
  final _this = this as DataRequest;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.status,_this.requestedAt);
}

@override
String toString() {
  final _this = this as DataRequest;
  return 'DataRequest(id: ${_this.id}, kind: ${_this.kind}, status: ${_this.status}, requestedAt: ${_this.requestedAt})';
}


}

/// @nodoc
abstract mixin class $DataRequestCopyWith<$Res>  {
  factory $DataRequestCopyWith(DataRequest value, $Res Function(DataRequest) _then) = _$DataRequestCopyWithImpl;
@useResult
$Res call({
 String id, RequestKind kind, String status, DateTime? requestedAt
});




}
/// @nodoc
class _$DataRequestCopyWithImpl<$Res>
    implements $DataRequestCopyWith<$Res> {
  _$DataRequestCopyWithImpl(this._self, this._then);

  final DataRequest _self;
  final $Res Function(DataRequest) _then;

/// Create a copy of DataRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? status = null,Object? requestedAt = freezed,}) {
  return _then(DataRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RequestKind,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,requestedAt: freezed == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [DataRequest].
extension DataRequestPatterns on DataRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DataRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DataRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DataRequest value)  $default,){
final _that = this;
switch (_that) {
case _DataRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DataRequest value)?  $default,){
final _that = this;
switch (_that) {
case _DataRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  RequestKind kind,  String status,  DateTime? requestedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DataRequest() when $default != null:
return $default(_that.id,_that.kind,_that.status,_that.requestedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  RequestKind kind,  String status,  DateTime? requestedAt)  $default,) {final _that = this;
switch (_that) {
case _DataRequest():
return $default(_that.id,_that.kind,_that.status,_that.requestedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  RequestKind kind,  String status,  DateTime? requestedAt)?  $default,) {final _that = this;
switch (_that) {
case _DataRequest() when $default != null:
return $default(_that.id,_that.kind,_that.status,_that.requestedAt);case _:
  return null;

}
}

}

/// @nodoc


class _DataRequest implements DataRequest {
  const _DataRequest({required this.id, required this.kind, required this.status, this.requestedAt});
  

@override final  String id;
@override final  RequestKind kind;
@override final  String status;
@override final  DateTime? requestedAt;

/// Create a copy of DataRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DataRequestCopyWith<_DataRequest> get copyWith => __$DataRequestCopyWithImpl<_DataRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DataRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.status, status) || other.status == status)&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,status,requestedAt);
}

@override
String toString() {
    return 'DataRequest(id: $id, kind: $kind, status: $status, requestedAt: $requestedAt)';
}


}

/// @nodoc
abstract mixin class _$DataRequestCopyWith<$Res> implements $DataRequestCopyWith<$Res> {
  factory _$DataRequestCopyWith(_DataRequest value, $Res Function(_DataRequest) _then) = __$DataRequestCopyWithImpl;
@override @useResult
$Res call({
 String id, RequestKind kind, String status, DateTime? requestedAt
});




}
/// @nodoc
class __$DataRequestCopyWithImpl<$Res>
    implements _$DataRequestCopyWith<$Res> {
  __$DataRequestCopyWithImpl(this._self, this._then);

  final _DataRequest _self;
  final $Res Function(_DataRequest) _then;

/// Create a copy of DataRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? status = null,Object? requestedAt = freezed,}) {
  return _then(_DataRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RequestKind,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,requestedAt: freezed == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$PrivacyState {

 bool get loading; Map<ConsentPurpose, bool> get consents; List<DataRequest> get requests; bool get requestSent; DataFailure? get failure;
/// Create a copy of PrivacyState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrivacyStateCopyWith<PrivacyState> get copyWith => _$PrivacyStateCopyWithImpl<PrivacyState>(this as PrivacyState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PrivacyState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrivacyState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&const DeepCollectionEquality().equals(other.consents, _this.consents)&&const DeepCollectionEquality().equals(other.requests, _this.requests)&&(identical(other.requestSent, _this.requestSent) || other.requestSent == _this.requestSent)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as PrivacyState;
  return Object.hash(runtimeType,_this.loading,const DeepCollectionEquality().hash(_this.consents),const DeepCollectionEquality().hash(_this.requests),_this.requestSent,_this.failure);
}

@override
String toString() {
  final _this = this as PrivacyState;
  return 'PrivacyState(loading: ${_this.loading}, consents: ${_this.consents}, requests: ${_this.requests}, requestSent: ${_this.requestSent}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $PrivacyStateCopyWith<$Res>  {
  factory $PrivacyStateCopyWith(PrivacyState value, $Res Function(PrivacyState) _then) = _$PrivacyStateCopyWithImpl;
@useResult
$Res call({
 bool loading, Map<ConsentPurpose, bool> consents, List<DataRequest> requests, bool requestSent, DataFailure? failure
});




}
/// @nodoc
class _$PrivacyStateCopyWithImpl<$Res>
    implements $PrivacyStateCopyWith<$Res> {
  _$PrivacyStateCopyWithImpl(this._self, this._then);

  final PrivacyState _self;
  final $Res Function(PrivacyState) _then;

/// Create a copy of PrivacyState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? consents = null,Object? requests = null,Object? requestSent = null,Object? failure = freezed,}) {
  return _then(PrivacyState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,consents: null == consents ? _self.consents : consents // ignore: cast_nullable_to_non_nullable
as Map<ConsentPurpose, bool>,requests: null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as List<DataRequest>,requestSent: null == requestSent ? _self.requestSent : requestSent // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,
  ));
}

}


/// Adds pattern-matching-related methods to [PrivacyState].
extension PrivacyStatePatterns on PrivacyState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrivacyState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrivacyState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrivacyState value)  $default,){
final _that = this;
switch (_that) {
case _PrivacyState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrivacyState value)?  $default,){
final _that = this;
switch (_that) {
case _PrivacyState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  Map<ConsentPurpose, bool> consents,  List<DataRequest> requests,  bool requestSent,  DataFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrivacyState() when $default != null:
return $default(_that.loading,_that.consents,_that.requests,_that.requestSent,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  Map<ConsentPurpose, bool> consents,  List<DataRequest> requests,  bool requestSent,  DataFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _PrivacyState():
return $default(_that.loading,_that.consents,_that.requests,_that.requestSent,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  Map<ConsentPurpose, bool> consents,  List<DataRequest> requests,  bool requestSent,  DataFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _PrivacyState() when $default != null:
return $default(_that.loading,_that.consents,_that.requests,_that.requestSent,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _PrivacyState implements PrivacyState {
  const _PrivacyState({this.loading = true,  Map<ConsentPurpose, bool> consents = const {},  List<DataRequest> requests = const [], this.requestSent = false, this.failure}): _consents = consents,_requests = requests;
  

@override@JsonKey() final  bool loading;
 final  Map<ConsentPurpose, bool> _consents;
@override@JsonKey() Map<ConsentPurpose, bool> get consents {
  if (_consents is EqualUnmodifiableMapView) return _consents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_consents);
}

 final  List<DataRequest> _requests;
@override@JsonKey() List<DataRequest> get requests {
  if (_requests is EqualUnmodifiableListView) return _requests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requests);
}

@override@JsonKey() final  bool requestSent;
@override final  DataFailure? failure;

/// Create a copy of PrivacyState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrivacyStateCopyWith<_PrivacyState> get copyWith => __$PrivacyStateCopyWithImpl<_PrivacyState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrivacyState&&(identical(other.loading, loading) || other.loading == loading)&&const DeepCollectionEquality().equals(other.consents, _consents)&&const DeepCollectionEquality().equals(other.requests, _requests)&&(identical(other.requestSent, requestSent) || other.requestSent == requestSent)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,const DeepCollectionEquality().hash(_consents),const DeepCollectionEquality().hash(_requests),requestSent,failure);
}

@override
String toString() {
    return 'PrivacyState(loading: $loading, consents: $consents, requests: $requests, requestSent: $requestSent, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$PrivacyStateCopyWith<$Res> implements $PrivacyStateCopyWith<$Res> {
  factory _$PrivacyStateCopyWith(_PrivacyState value, $Res Function(_PrivacyState) _then) = __$PrivacyStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, Map<ConsentPurpose, bool> consents, List<DataRequest> requests, bool requestSent, DataFailure? failure
});




}
/// @nodoc
class __$PrivacyStateCopyWithImpl<$Res>
    implements _$PrivacyStateCopyWith<$Res> {
  __$PrivacyStateCopyWithImpl(this._self, this._then);

  final _PrivacyState _self;
  final $Res Function(_PrivacyState) _then;

/// Create a copy of PrivacyState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? consents = null,Object? requests = null,Object? requestSent = null,Object? failure = freezed,}) {
  return _then(_PrivacyState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,consents: null == consents ? _self._consents : consents // ignore: cast_nullable_to_non_nullable
as Map<ConsentPurpose, bool>,requests: null == requests ? _self._requests : requests // ignore: cast_nullable_to_non_nullable
as List<DataRequest>,requestSent: null == requestSent ? _self.requestSent : requestSent // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DataFailure?,
  ));
}


}

// dart format on
