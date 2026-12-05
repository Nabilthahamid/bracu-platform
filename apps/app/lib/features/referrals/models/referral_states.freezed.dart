// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'referral_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReferralRequestState {

 bool get loading; List<Candidate> get candidates; List<ResumeFile> get files; String? get candidateId; String? get fileId; String get message; Set<RequestIssue> get issues; bool get submitting; bool get submitted; OpportunityError? get error;
/// Create a copy of ReferralRequestState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReferralRequestStateCopyWith<ReferralRequestState> get copyWith => _$ReferralRequestStateCopyWithImpl<ReferralRequestState>(this as ReferralRequestState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReferralRequestState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReferralRequestState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&const DeepCollectionEquality().equals(other.candidates, _this.candidates)&&const DeepCollectionEquality().equals(other.files, _this.files)&&(identical(other.candidateId, _this.candidateId) || other.candidateId == _this.candidateId)&&(identical(other.fileId, _this.fileId) || other.fileId == _this.fileId)&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.issues, _this.issues)&&(identical(other.submitting, _this.submitting) || other.submitting == _this.submitting)&&(identical(other.submitted, _this.submitted) || other.submitted == _this.submitted)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as ReferralRequestState;
  return Object.hash(runtimeType,_this.loading,const DeepCollectionEquality().hash(_this.candidates),const DeepCollectionEquality().hash(_this.files),_this.candidateId,_this.fileId,_this.message,const DeepCollectionEquality().hash(_this.issues),_this.submitting,_this.submitted,_this.error);
}

@override
String toString() {
  final _this = this as ReferralRequestState;
  return 'ReferralRequestState(loading: ${_this.loading}, candidates: ${_this.candidates}, files: ${_this.files}, candidateId: ${_this.candidateId}, fileId: ${_this.fileId}, message: ${_this.message}, issues: ${_this.issues}, submitting: ${_this.submitting}, submitted: ${_this.submitted}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $ReferralRequestStateCopyWith<$Res>  {
  factory $ReferralRequestStateCopyWith(ReferralRequestState value, $Res Function(ReferralRequestState) _then) = _$ReferralRequestStateCopyWithImpl;
@useResult
$Res call({
 bool loading, List<Candidate> candidates, List<ResumeFile> files, String? candidateId, String? fileId, String message, Set<RequestIssue> issues, bool submitting, bool submitted, OpportunityError? error
});




}
/// @nodoc
class _$ReferralRequestStateCopyWithImpl<$Res>
    implements $ReferralRequestStateCopyWith<$Res> {
  _$ReferralRequestStateCopyWithImpl(this._self, this._then);

  final ReferralRequestState _self;
  final $Res Function(ReferralRequestState) _then;

/// Create a copy of ReferralRequestState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? candidates = null,Object? files = null,Object? candidateId = freezed,Object? fileId = freezed,Object? message = null,Object? issues = null,Object? submitting = null,Object? submitted = null,Object? error = freezed,}) {
  return _then(ReferralRequestState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<Candidate>,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<ResumeFile>,candidateId: freezed == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as String?,fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as Set<RequestIssue>,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReferralRequestState].
extension ReferralRequestStatePatterns on ReferralRequestState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReferralRequestState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReferralRequestState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReferralRequestState value)  $default,){
final _that = this;
switch (_that) {
case _ReferralRequestState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReferralRequestState value)?  $default,){
final _that = this;
switch (_that) {
case _ReferralRequestState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  List<Candidate> candidates,  List<ResumeFile> files,  String? candidateId,  String? fileId,  String message,  Set<RequestIssue> issues,  bool submitting,  bool submitted,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReferralRequestState() when $default != null:
return $default(_that.loading,_that.candidates,_that.files,_that.candidateId,_that.fileId,_that.message,_that.issues,_that.submitting,_that.submitted,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  List<Candidate> candidates,  List<ResumeFile> files,  String? candidateId,  String? fileId,  String message,  Set<RequestIssue> issues,  bool submitting,  bool submitted,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _ReferralRequestState():
return $default(_that.loading,_that.candidates,_that.files,_that.candidateId,_that.fileId,_that.message,_that.issues,_that.submitting,_that.submitted,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  List<Candidate> candidates,  List<ResumeFile> files,  String? candidateId,  String? fileId,  String message,  Set<RequestIssue> issues,  bool submitting,  bool submitted,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _ReferralRequestState() when $default != null:
return $default(_that.loading,_that.candidates,_that.files,_that.candidateId,_that.fileId,_that.message,_that.issues,_that.submitting,_that.submitted,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _ReferralRequestState implements ReferralRequestState {
  const _ReferralRequestState({this.loading = true,  List<Candidate> candidates = const [],  List<ResumeFile> files = const [], this.candidateId, this.fileId, this.message = '',  Set<RequestIssue> issues = const {}, this.submitting = false, this.submitted = false, this.error}): _candidates = candidates,_files = files,_issues = issues;
  

@override@JsonKey() final  bool loading;
 final  List<Candidate> _candidates;
@override@JsonKey() List<Candidate> get candidates {
  if (_candidates is EqualUnmodifiableListView) return _candidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_candidates);
}

 final  List<ResumeFile> _files;
@override@JsonKey() List<ResumeFile> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}

@override final  String? candidateId;
@override final  String? fileId;
@override@JsonKey() final  String message;
 final  Set<RequestIssue> _issues;
@override@JsonKey() Set<RequestIssue> get issues {
  if (_issues is EqualUnmodifiableSetView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_issues);
}

@override@JsonKey() final  bool submitting;
@override@JsonKey() final  bool submitted;
@override final  OpportunityError? error;

/// Create a copy of ReferralRequestState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReferralRequestStateCopyWith<_ReferralRequestState> get copyWith => __$ReferralRequestStateCopyWithImpl<_ReferralRequestState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReferralRequestState&&(identical(other.loading, loading) || other.loading == loading)&&const DeepCollectionEquality().equals(other.candidates, _candidates)&&const DeepCollectionEquality().equals(other.files, _files)&&(identical(other.candidateId, candidateId) || other.candidateId == candidateId)&&(identical(other.fileId, fileId) || other.fileId == fileId)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.issues, _issues)&&(identical(other.submitting, submitting) || other.submitting == submitting)&&(identical(other.submitted, submitted) || other.submitted == submitted)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,const DeepCollectionEquality().hash(_candidates),const DeepCollectionEquality().hash(_files),candidateId,fileId,message,const DeepCollectionEquality().hash(_issues),submitting,submitted,error);
}

@override
String toString() {
    return 'ReferralRequestState(loading: $loading, candidates: $candidates, files: $files, candidateId: $candidateId, fileId: $fileId, message: $message, issues: $issues, submitting: $submitting, submitted: $submitted, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ReferralRequestStateCopyWith<$Res> implements $ReferralRequestStateCopyWith<$Res> {
  factory _$ReferralRequestStateCopyWith(_ReferralRequestState value, $Res Function(_ReferralRequestState) _then) = __$ReferralRequestStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, List<Candidate> candidates, List<ResumeFile> files, String? candidateId, String? fileId, String message, Set<RequestIssue> issues, bool submitting, bool submitted, OpportunityError? error
});




}
/// @nodoc
class __$ReferralRequestStateCopyWithImpl<$Res>
    implements _$ReferralRequestStateCopyWith<$Res> {
  __$ReferralRequestStateCopyWithImpl(this._self, this._then);

  final _ReferralRequestState _self;
  final $Res Function(_ReferralRequestState) _then;

/// Create a copy of ReferralRequestState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? candidates = null,Object? files = null,Object? candidateId = freezed,Object? fileId = freezed,Object? message = null,Object? issues = null,Object? submitting = null,Object? submitted = null,Object? error = freezed,}) {
  return _then(_ReferralRequestState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<Candidate>,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<ResumeFile>,candidateId: freezed == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as String?,fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as Set<RequestIssue>,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}


}

/// @nodoc
mixin _$ReferralListState {

 bool get loading; bool get busy; List<ReferralRequest> get items; OpportunityError? get error;
/// Create a copy of ReferralListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReferralListStateCopyWith<ReferralListState> get copyWith => _$ReferralListStateCopyWithImpl<ReferralListState>(this as ReferralListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReferralListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReferralListState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as ReferralListState;
  return Object.hash(runtimeType,_this.loading,_this.busy,const DeepCollectionEquality().hash(_this.items),_this.error);
}

@override
String toString() {
  final _this = this as ReferralListState;
  return 'ReferralListState(loading: ${_this.loading}, busy: ${_this.busy}, items: ${_this.items}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $ReferralListStateCopyWith<$Res>  {
  factory $ReferralListStateCopyWith(ReferralListState value, $Res Function(ReferralListState) _then) = _$ReferralListStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool busy, List<ReferralRequest> items, OpportunityError? error
});




}
/// @nodoc
class _$ReferralListStateCopyWithImpl<$Res>
    implements $ReferralListStateCopyWith<$Res> {
  _$ReferralListStateCopyWithImpl(this._self, this._then);

  final ReferralListState _self;
  final $Res Function(ReferralListState) _then;

/// Create a copy of ReferralListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? busy = null,Object? items = null,Object? error = freezed,}) {
  return _then(ReferralListState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ReferralRequest>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReferralListState].
extension ReferralListStatePatterns on ReferralListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReferralListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReferralListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReferralListState value)  $default,){
final _that = this;
switch (_that) {
case _ReferralListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReferralListState value)?  $default,){
final _that = this;
switch (_that) {
case _ReferralListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool busy,  List<ReferralRequest> items,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReferralListState() when $default != null:
return $default(_that.loading,_that.busy,_that.items,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool busy,  List<ReferralRequest> items,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _ReferralListState():
return $default(_that.loading,_that.busy,_that.items,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool busy,  List<ReferralRequest> items,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _ReferralListState() when $default != null:
return $default(_that.loading,_that.busy,_that.items,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _ReferralListState implements ReferralListState {
  const _ReferralListState({this.loading = true, this.busy = false,  List<ReferralRequest> items = const [], this.error}): _items = items;
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool busy;
 final  List<ReferralRequest> _items;
@override@JsonKey() List<ReferralRequest> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  OpportunityError? error;

/// Create a copy of ReferralListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReferralListStateCopyWith<_ReferralListState> get copyWith => __$ReferralListStateCopyWithImpl<_ReferralListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReferralListState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.busy, busy) || other.busy == busy)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,busy,const DeepCollectionEquality().hash(_items),error);
}

@override
String toString() {
    return 'ReferralListState(loading: $loading, busy: $busy, items: $items, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ReferralListStateCopyWith<$Res> implements $ReferralListStateCopyWith<$Res> {
  factory _$ReferralListStateCopyWith(_ReferralListState value, $Res Function(_ReferralListState) _then) = __$ReferralListStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool busy, List<ReferralRequest> items, OpportunityError? error
});




}
/// @nodoc
class __$ReferralListStateCopyWithImpl<$Res>
    implements _$ReferralListStateCopyWith<$Res> {
  __$ReferralListStateCopyWithImpl(this._self, this._then);

  final _ReferralListState _self;
  final $Res Function(_ReferralListState) _then;

/// Create a copy of ReferralListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? busy = null,Object? items = null,Object? error = freezed,}) {
  return _then(_ReferralListState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ReferralRequest>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}


}

/// @nodoc
mixin _$PlacementReviewState {

 bool get loading; bool get busy; List<Placement> get items; OpportunityError? get error;
/// Create a copy of PlacementReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacementReviewStateCopyWith<PlacementReviewState> get copyWith => _$PlacementReviewStateCopyWithImpl<PlacementReviewState>(this as PlacementReviewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlacementReviewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacementReviewState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as PlacementReviewState;
  return Object.hash(runtimeType,_this.loading,_this.busy,const DeepCollectionEquality().hash(_this.items),_this.error);
}

@override
String toString() {
  final _this = this as PlacementReviewState;
  return 'PlacementReviewState(loading: ${_this.loading}, busy: ${_this.busy}, items: ${_this.items}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $PlacementReviewStateCopyWith<$Res>  {
  factory $PlacementReviewStateCopyWith(PlacementReviewState value, $Res Function(PlacementReviewState) _then) = _$PlacementReviewStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool busy, List<Placement> items, OpportunityError? error
});




}
/// @nodoc
class _$PlacementReviewStateCopyWithImpl<$Res>
    implements $PlacementReviewStateCopyWith<$Res> {
  _$PlacementReviewStateCopyWithImpl(this._self, this._then);

  final PlacementReviewState _self;
  final $Res Function(PlacementReviewState) _then;

/// Create a copy of PlacementReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? busy = null,Object? items = null,Object? error = freezed,}) {
  return _then(PlacementReviewState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Placement>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

}


/// Adds pattern-matching-related methods to [PlacementReviewState].
extension PlacementReviewStatePatterns on PlacementReviewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlacementReviewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlacementReviewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlacementReviewState value)  $default,){
final _that = this;
switch (_that) {
case _PlacementReviewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlacementReviewState value)?  $default,){
final _that = this;
switch (_that) {
case _PlacementReviewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool busy,  List<Placement> items,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlacementReviewState() when $default != null:
return $default(_that.loading,_that.busy,_that.items,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool busy,  List<Placement> items,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _PlacementReviewState():
return $default(_that.loading,_that.busy,_that.items,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool busy,  List<Placement> items,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _PlacementReviewState() when $default != null:
return $default(_that.loading,_that.busy,_that.items,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _PlacementReviewState implements PlacementReviewState {
  const _PlacementReviewState({this.loading = true, this.busy = false,  List<Placement> items = const [], this.error}): _items = items;
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool busy;
 final  List<Placement> _items;
@override@JsonKey() List<Placement> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  OpportunityError? error;

/// Create a copy of PlacementReviewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlacementReviewStateCopyWith<_PlacementReviewState> get copyWith => __$PlacementReviewStateCopyWithImpl<_PlacementReviewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlacementReviewState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.busy, busy) || other.busy == busy)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,busy,const DeepCollectionEquality().hash(_items),error);
}

@override
String toString() {
    return 'PlacementReviewState(loading: $loading, busy: $busy, items: $items, error: $error)';
}


}

/// @nodoc
abstract mixin class _$PlacementReviewStateCopyWith<$Res> implements $PlacementReviewStateCopyWith<$Res> {
  factory _$PlacementReviewStateCopyWith(_PlacementReviewState value, $Res Function(_PlacementReviewState) _then) = __$PlacementReviewStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool busy, List<Placement> items, OpportunityError? error
});




}
/// @nodoc
class __$PlacementReviewStateCopyWithImpl<$Res>
    implements _$PlacementReviewStateCopyWith<$Res> {
  __$PlacementReviewStateCopyWithImpl(this._self, this._then);

  final _PlacementReviewState _self;
  final $Res Function(_PlacementReviewState) _then;

/// Create a copy of PlacementReviewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? busy = null,Object? items = null,Object? error = freezed,}) {
  return _then(_PlacementReviewState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Placement>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}


}

// dart format on
