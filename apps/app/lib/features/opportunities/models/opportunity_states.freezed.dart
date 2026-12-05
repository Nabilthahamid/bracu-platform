// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'opportunity_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OpportunityFilters {

 OpportunityType? get type; String get query; bool? get remote; String get location; bool get hasReferral; bool get deadlineSoon; OpportunitySort get sort;
/// Create a copy of OpportunityFilters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpportunityFiltersCopyWith<OpportunityFilters> get copyWith => _$OpportunityFiltersCopyWithImpl<OpportunityFilters>(this as OpportunityFilters, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OpportunityFilters;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpportunityFilters&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.remote, _this.remote) || other.remote == _this.remote)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.hasReferral, _this.hasReferral) || other.hasReferral == _this.hasReferral)&&(identical(other.deadlineSoon, _this.deadlineSoon) || other.deadlineSoon == _this.deadlineSoon)&&(identical(other.sort, _this.sort) || other.sort == _this.sort));
}


@override
int get hashCode {
  final _this = this as OpportunityFilters;
  return Object.hash(runtimeType,_this.type,_this.query,_this.remote,_this.location,_this.hasReferral,_this.deadlineSoon,_this.sort);
}

@override
String toString() {
  final _this = this as OpportunityFilters;
  return 'OpportunityFilters(type: ${_this.type}, query: ${_this.query}, remote: ${_this.remote}, location: ${_this.location}, hasReferral: ${_this.hasReferral}, deadlineSoon: ${_this.deadlineSoon}, sort: ${_this.sort})';
}


}

/// @nodoc
abstract mixin class $OpportunityFiltersCopyWith<$Res>  {
  factory $OpportunityFiltersCopyWith(OpportunityFilters value, $Res Function(OpportunityFilters) _then) = _$OpportunityFiltersCopyWithImpl;
@useResult
$Res call({
 OpportunityType? type, String query, bool? remote, String location, bool hasReferral, bool deadlineSoon, OpportunitySort sort
});




}
/// @nodoc
class _$OpportunityFiltersCopyWithImpl<$Res>
    implements $OpportunityFiltersCopyWith<$Res> {
  _$OpportunityFiltersCopyWithImpl(this._self, this._then);

  final OpportunityFilters _self;
  final $Res Function(OpportunityFilters) _then;

/// Create a copy of OpportunityFilters
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = freezed,Object? query = null,Object? remote = freezed,Object? location = null,Object? hasReferral = null,Object? deadlineSoon = null,Object? sort = null,}) {
  return _then(OpportunityFilters(
type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OpportunityType?,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,remote: freezed == remote ? _self.remote : remote // ignore: cast_nullable_to_non_nullable
as bool?,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,hasReferral: null == hasReferral ? _self.hasReferral : hasReferral // ignore: cast_nullable_to_non_nullable
as bool,deadlineSoon: null == deadlineSoon ? _self.deadlineSoon : deadlineSoon // ignore: cast_nullable_to_non_nullable
as bool,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as OpportunitySort,
  ));
}

}


/// Adds pattern-matching-related methods to [OpportunityFilters].
extension OpportunityFiltersPatterns on OpportunityFilters {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpportunityFilters value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpportunityFilters() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpportunityFilters value)  $default,){
final _that = this;
switch (_that) {
case _OpportunityFilters():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpportunityFilters value)?  $default,){
final _that = this;
switch (_that) {
case _OpportunityFilters() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OpportunityType? type,  String query,  bool? remote,  String location,  bool hasReferral,  bool deadlineSoon,  OpportunitySort sort)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpportunityFilters() when $default != null:
return $default(_that.type,_that.query,_that.remote,_that.location,_that.hasReferral,_that.deadlineSoon,_that.sort);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OpportunityType? type,  String query,  bool? remote,  String location,  bool hasReferral,  bool deadlineSoon,  OpportunitySort sort)  $default,) {final _that = this;
switch (_that) {
case _OpportunityFilters():
return $default(_that.type,_that.query,_that.remote,_that.location,_that.hasReferral,_that.deadlineSoon,_that.sort);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OpportunityType? type,  String query,  bool? remote,  String location,  bool hasReferral,  bool deadlineSoon,  OpportunitySort sort)?  $default,) {final _that = this;
switch (_that) {
case _OpportunityFilters() when $default != null:
return $default(_that.type,_that.query,_that.remote,_that.location,_that.hasReferral,_that.deadlineSoon,_that.sort);case _:
  return null;

}
}

}

/// @nodoc


class _OpportunityFilters extends OpportunityFilters {
  const _OpportunityFilters({this.type, this.query = '', this.remote, this.location = '', this.hasReferral = false, this.deadlineSoon = false, this.sort = OpportunitySort.newest}): super._();
  

@override final  OpportunityType? type;
@override@JsonKey() final  String query;
@override final  bool? remote;
@override@JsonKey() final  String location;
@override@JsonKey() final  bool hasReferral;
@override@JsonKey() final  bool deadlineSoon;
@override@JsonKey() final  OpportunitySort sort;

/// Create a copy of OpportunityFilters
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpportunityFiltersCopyWith<_OpportunityFilters> get copyWith => __$OpportunityFiltersCopyWithImpl<_OpportunityFilters>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpportunityFilters&&(identical(other.type, type) || other.type == type)&&(identical(other.query, query) || other.query == query)&&(identical(other.remote, remote) || other.remote == remote)&&(identical(other.location, location) || other.location == location)&&(identical(other.hasReferral, hasReferral) || other.hasReferral == hasReferral)&&(identical(other.deadlineSoon, deadlineSoon) || other.deadlineSoon == deadlineSoon)&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,query,remote,location,hasReferral,deadlineSoon,sort);
}

@override
String toString() {
    return 'OpportunityFilters(type: $type, query: $query, remote: $remote, location: $location, hasReferral: $hasReferral, deadlineSoon: $deadlineSoon, sort: $sort)';
}


}

/// @nodoc
abstract mixin class _$OpportunityFiltersCopyWith<$Res> implements $OpportunityFiltersCopyWith<$Res> {
  factory _$OpportunityFiltersCopyWith(_OpportunityFilters value, $Res Function(_OpportunityFilters) _then) = __$OpportunityFiltersCopyWithImpl;
@override @useResult
$Res call({
 OpportunityType? type, String query, bool? remote, String location, bool hasReferral, bool deadlineSoon, OpportunitySort sort
});




}
/// @nodoc
class __$OpportunityFiltersCopyWithImpl<$Res>
    implements _$OpportunityFiltersCopyWith<$Res> {
  __$OpportunityFiltersCopyWithImpl(this._self, this._then);

  final _OpportunityFilters _self;
  final $Res Function(_OpportunityFilters) _then;

/// Create a copy of OpportunityFilters
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = freezed,Object? query = null,Object? remote = freezed,Object? location = null,Object? hasReferral = null,Object? deadlineSoon = null,Object? sort = null,}) {
  return _then(_OpportunityFilters(
type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OpportunityType?,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,remote: freezed == remote ? _self.remote : remote // ignore: cast_nullable_to_non_nullable
as bool?,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,hasReferral: null == hasReferral ? _self.hasReferral : hasReferral // ignore: cast_nullable_to_non_nullable
as bool,deadlineSoon: null == deadlineSoon ? _self.deadlineSoon : deadlineSoon // ignore: cast_nullable_to_non_nullable
as bool,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as OpportunitySort,
  ));
}


}

/// @nodoc
mixin _$OpportunityListState {

 OpportunityFilters get filters; List<Opportunity> get items; bool get loading; bool get loadingMore; bool get hasMore; bool get canPost; OpportunityError? get error;
/// Create a copy of OpportunityListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpportunityListStateCopyWith<OpportunityListState> get copyWith => _$OpportunityListStateCopyWithImpl<OpportunityListState>(this as OpportunityListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OpportunityListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpportunityListState&&(identical(other.filters, _this.filters) || other.filters == _this.filters)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.loadingMore, _this.loadingMore) || other.loadingMore == _this.loadingMore)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.canPost, _this.canPost) || other.canPost == _this.canPost)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as OpportunityListState;
  return Object.hash(runtimeType,_this.filters,const DeepCollectionEquality().hash(_this.items),_this.loading,_this.loadingMore,_this.hasMore,_this.canPost,_this.error);
}

@override
String toString() {
  final _this = this as OpportunityListState;
  return 'OpportunityListState(filters: ${_this.filters}, items: ${_this.items}, loading: ${_this.loading}, loadingMore: ${_this.loadingMore}, hasMore: ${_this.hasMore}, canPost: ${_this.canPost}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $OpportunityListStateCopyWith<$Res>  {
  factory $OpportunityListStateCopyWith(OpportunityListState value, $Res Function(OpportunityListState) _then) = _$OpportunityListStateCopyWithImpl;
@useResult
$Res call({
 OpportunityFilters filters, List<Opportunity> items, bool loading, bool loadingMore, bool hasMore, bool canPost, OpportunityError? error
});


$OpportunityFiltersCopyWith<$Res> get filters;

}
/// @nodoc
class _$OpportunityListStateCopyWithImpl<$Res>
    implements $OpportunityListStateCopyWith<$Res> {
  _$OpportunityListStateCopyWithImpl(this._self, this._then);

  final OpportunityListState _self;
  final $Res Function(OpportunityListState) _then;

/// Create a copy of OpportunityListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filters = null,Object? items = null,Object? loading = null,Object? loadingMore = null,Object? hasMore = null,Object? canPost = null,Object? error = freezed,}) {
  return _then(OpportunityListState(
filters: null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as OpportunityFilters,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Opportunity>,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,canPost: null == canPost ? _self.canPost : canPost // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}
/// Create a copy of OpportunityListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpportunityFiltersCopyWith<$Res> get filters {
  
  return $OpportunityFiltersCopyWith<$Res>(_self.filters, (value) {
    return _then(_self.copyWith(filters: value));
  });
}
}


/// Adds pattern-matching-related methods to [OpportunityListState].
extension OpportunityListStatePatterns on OpportunityListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpportunityListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpportunityListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpportunityListState value)  $default,){
final _that = this;
switch (_that) {
case _OpportunityListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpportunityListState value)?  $default,){
final _that = this;
switch (_that) {
case _OpportunityListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OpportunityFilters filters,  List<Opportunity> items,  bool loading,  bool loadingMore,  bool hasMore,  bool canPost,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpportunityListState() when $default != null:
return $default(_that.filters,_that.items,_that.loading,_that.loadingMore,_that.hasMore,_that.canPost,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OpportunityFilters filters,  List<Opportunity> items,  bool loading,  bool loadingMore,  bool hasMore,  bool canPost,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _OpportunityListState():
return $default(_that.filters,_that.items,_that.loading,_that.loadingMore,_that.hasMore,_that.canPost,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OpportunityFilters filters,  List<Opportunity> items,  bool loading,  bool loadingMore,  bool hasMore,  bool canPost,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _OpportunityListState() when $default != null:
return $default(_that.filters,_that.items,_that.loading,_that.loadingMore,_that.hasMore,_that.canPost,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _OpportunityListState implements OpportunityListState {
  const _OpportunityListState({this.filters = const OpportunityFilters(),  List<Opportunity> items = const [], this.loading = true, this.loadingMore = false, this.hasMore = true, this.canPost = false, this.error}): _items = items;
  

@override@JsonKey() final  OpportunityFilters filters;
 final  List<Opportunity> _items;
@override@JsonKey() List<Opportunity> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool loadingMore;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool canPost;
@override final  OpportunityError? error;

/// Create a copy of OpportunityListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpportunityListStateCopyWith<_OpportunityListState> get copyWith => __$OpportunityListStateCopyWithImpl<_OpportunityListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpportunityListState&&(identical(other.filters, filters) || other.filters == filters)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.canPost, canPost) || other.canPost == canPost)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filters,const DeepCollectionEquality().hash(_items),loading,loadingMore,hasMore,canPost,error);
}

@override
String toString() {
    return 'OpportunityListState(filters: $filters, items: $items, loading: $loading, loadingMore: $loadingMore, hasMore: $hasMore, canPost: $canPost, error: $error)';
}


}

/// @nodoc
abstract mixin class _$OpportunityListStateCopyWith<$Res> implements $OpportunityListStateCopyWith<$Res> {
  factory _$OpportunityListStateCopyWith(_OpportunityListState value, $Res Function(_OpportunityListState) _then) = __$OpportunityListStateCopyWithImpl;
@override @useResult
$Res call({
 OpportunityFilters filters, List<Opportunity> items, bool loading, bool loadingMore, bool hasMore, bool canPost, OpportunityError? error
});


@override $OpportunityFiltersCopyWith<$Res> get filters;

}
/// @nodoc
class __$OpportunityListStateCopyWithImpl<$Res>
    implements _$OpportunityListStateCopyWith<$Res> {
  __$OpportunityListStateCopyWithImpl(this._self, this._then);

  final _OpportunityListState _self;
  final $Res Function(_OpportunityListState) _then;

/// Create a copy of OpportunityListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filters = null,Object? items = null,Object? loading = null,Object? loadingMore = null,Object? hasMore = null,Object? canPost = null,Object? error = freezed,}) {
  return _then(_OpportunityListState(
filters: null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as OpportunityFilters,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Opportunity>,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,canPost: null == canPost ? _self.canPost : canPost // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

/// Create a copy of OpportunityListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpportunityFiltersCopyWith<$Res> get filters {
  
  return $OpportunityFiltersCopyWith<$Res>(_self.filters, (value) {
    return _then(_self.copyWith(filters: value));
  });
}
}

/// @nodoc
mixin _$OpportunityDetailState {

 bool get loading; Opportunity? get opportunity; OpportunityFit? get fit;/// true when at least one person can be asked for a referral.
 bool get hasCandidates; DetailNotice? get notice; OpportunityError? get error;
/// Create a copy of OpportunityDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpportunityDetailStateCopyWith<OpportunityDetailState> get copyWith => _$OpportunityDetailStateCopyWithImpl<OpportunityDetailState>(this as OpportunityDetailState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OpportunityDetailState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpportunityDetailState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.opportunity, _this.opportunity) || other.opportunity == _this.opportunity)&&(identical(other.fit, _this.fit) || other.fit == _this.fit)&&(identical(other.hasCandidates, _this.hasCandidates) || other.hasCandidates == _this.hasCandidates)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as OpportunityDetailState;
  return Object.hash(runtimeType,_this.loading,_this.opportunity,_this.fit,_this.hasCandidates,_this.notice,_this.error);
}

@override
String toString() {
  final _this = this as OpportunityDetailState;
  return 'OpportunityDetailState(loading: ${_this.loading}, opportunity: ${_this.opportunity}, fit: ${_this.fit}, hasCandidates: ${_this.hasCandidates}, notice: ${_this.notice}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $OpportunityDetailStateCopyWith<$Res>  {
  factory $OpportunityDetailStateCopyWith(OpportunityDetailState value, $Res Function(OpportunityDetailState) _then) = _$OpportunityDetailStateCopyWithImpl;
@useResult
$Res call({
 bool loading, Opportunity? opportunity, OpportunityFit? fit, bool hasCandidates, DetailNotice? notice, OpportunityError? error
});


$OpportunityCopyWith<$Res>? get opportunity;$OpportunityFitCopyWith<$Res>? get fit;

}
/// @nodoc
class _$OpportunityDetailStateCopyWithImpl<$Res>
    implements $OpportunityDetailStateCopyWith<$Res> {
  _$OpportunityDetailStateCopyWithImpl(this._self, this._then);

  final OpportunityDetailState _self;
  final $Res Function(OpportunityDetailState) _then;

/// Create a copy of OpportunityDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? opportunity = freezed,Object? fit = freezed,Object? hasCandidates = null,Object? notice = freezed,Object? error = freezed,}) {
  return _then(OpportunityDetailState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,opportunity: freezed == opportunity ? _self.opportunity : opportunity // ignore: cast_nullable_to_non_nullable
as Opportunity?,fit: freezed == fit ? _self.fit : fit // ignore: cast_nullable_to_non_nullable
as OpportunityFit?,hasCandidates: null == hasCandidates ? _self.hasCandidates : hasCandidates // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as DetailNotice?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}
/// Create a copy of OpportunityDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpportunityCopyWith<$Res>? get opportunity {
    if (_self.opportunity == null) {
    return null;
  }

  return $OpportunityCopyWith<$Res>(_self.opportunity!, (value) {
    return _then(_self.copyWith(opportunity: value));
  });
}/// Create a copy of OpportunityDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpportunityFitCopyWith<$Res>? get fit {
    if (_self.fit == null) {
    return null;
  }

  return $OpportunityFitCopyWith<$Res>(_self.fit!, (value) {
    return _then(_self.copyWith(fit: value));
  });
}
}


/// Adds pattern-matching-related methods to [OpportunityDetailState].
extension OpportunityDetailStatePatterns on OpportunityDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpportunityDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpportunityDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpportunityDetailState value)  $default,){
final _that = this;
switch (_that) {
case _OpportunityDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpportunityDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _OpportunityDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  Opportunity? opportunity,  OpportunityFit? fit,  bool hasCandidates,  DetailNotice? notice,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpportunityDetailState() when $default != null:
return $default(_that.loading,_that.opportunity,_that.fit,_that.hasCandidates,_that.notice,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  Opportunity? opportunity,  OpportunityFit? fit,  bool hasCandidates,  DetailNotice? notice,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _OpportunityDetailState():
return $default(_that.loading,_that.opportunity,_that.fit,_that.hasCandidates,_that.notice,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  Opportunity? opportunity,  OpportunityFit? fit,  bool hasCandidates,  DetailNotice? notice,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _OpportunityDetailState() when $default != null:
return $default(_that.loading,_that.opportunity,_that.fit,_that.hasCandidates,_that.notice,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _OpportunityDetailState implements OpportunityDetailState {
  const _OpportunityDetailState({this.loading = true, this.opportunity, this.fit, this.hasCandidates = false, this.notice, this.error});
  

@override@JsonKey() final  bool loading;
@override final  Opportunity? opportunity;
@override final  OpportunityFit? fit;
/// true when at least one person can be asked for a referral.
@override@JsonKey() final  bool hasCandidates;
@override final  DetailNotice? notice;
@override final  OpportunityError? error;

/// Create a copy of OpportunityDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpportunityDetailStateCopyWith<_OpportunityDetailState> get copyWith => __$OpportunityDetailStateCopyWithImpl<_OpportunityDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpportunityDetailState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.opportunity, opportunity) || other.opportunity == opportunity)&&(identical(other.fit, fit) || other.fit == fit)&&(identical(other.hasCandidates, hasCandidates) || other.hasCandidates == hasCandidates)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,opportunity,fit,hasCandidates,notice,error);
}

@override
String toString() {
    return 'OpportunityDetailState(loading: $loading, opportunity: $opportunity, fit: $fit, hasCandidates: $hasCandidates, notice: $notice, error: $error)';
}


}

/// @nodoc
abstract mixin class _$OpportunityDetailStateCopyWith<$Res> implements $OpportunityDetailStateCopyWith<$Res> {
  factory _$OpportunityDetailStateCopyWith(_OpportunityDetailState value, $Res Function(_OpportunityDetailState) _then) = __$OpportunityDetailStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, Opportunity? opportunity, OpportunityFit? fit, bool hasCandidates, DetailNotice? notice, OpportunityError? error
});


@override $OpportunityCopyWith<$Res>? get opportunity;@override $OpportunityFitCopyWith<$Res>? get fit;

}
/// @nodoc
class __$OpportunityDetailStateCopyWithImpl<$Res>
    implements _$OpportunityDetailStateCopyWith<$Res> {
  __$OpportunityDetailStateCopyWithImpl(this._self, this._then);

  final _OpportunityDetailState _self;
  final $Res Function(_OpportunityDetailState) _then;

/// Create a copy of OpportunityDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? opportunity = freezed,Object? fit = freezed,Object? hasCandidates = null,Object? notice = freezed,Object? error = freezed,}) {
  return _then(_OpportunityDetailState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,opportunity: freezed == opportunity ? _self.opportunity : opportunity // ignore: cast_nullable_to_non_nullable
as Opportunity?,fit: freezed == fit ? _self.fit : fit // ignore: cast_nullable_to_non_nullable
as OpportunityFit?,hasCandidates: null == hasCandidates ? _self.hasCandidates : hasCandidates // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as DetailNotice?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

/// Create a copy of OpportunityDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpportunityCopyWith<$Res>? get opportunity {
    if (_self.opportunity == null) {
    return null;
  }

  return $OpportunityCopyWith<$Res>(_self.opportunity!, (value) {
    return _then(_self.copyWith(opportunity: value));
  });
}/// Create a copy of OpportunityDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpportunityFitCopyWith<$Res>? get fit {
    if (_self.fit == null) {
    return null;
  }

  return $OpportunityFitCopyWith<$Res>(_self.fit!, (value) {
    return _then(_self.copyWith(fit: value));
  });
}
}

/// @nodoc
mixin _$PostState {

 OpportunityDraft get draft;/// null for a new post; the id when editing.
 String? get editingId; Set<DraftIssue> get issues; bool get showPreview; bool get submitting; bool get submitted; bool get canPost; bool get isAlumni; OpportunityError? get error;
/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostStateCopyWith<PostState> get copyWith => _$PostStateCopyWithImpl<PostState>(this as PostState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PostState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostState&&(identical(other.draft, _this.draft) || other.draft == _this.draft)&&(identical(other.editingId, _this.editingId) || other.editingId == _this.editingId)&&const DeepCollectionEquality().equals(other.issues, _this.issues)&&(identical(other.showPreview, _this.showPreview) || other.showPreview == _this.showPreview)&&(identical(other.submitting, _this.submitting) || other.submitting == _this.submitting)&&(identical(other.submitted, _this.submitted) || other.submitted == _this.submitted)&&(identical(other.canPost, _this.canPost) || other.canPost == _this.canPost)&&(identical(other.isAlumni, _this.isAlumni) || other.isAlumni == _this.isAlumni)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as PostState;
  return Object.hash(runtimeType,_this.draft,_this.editingId,const DeepCollectionEquality().hash(_this.issues),_this.showPreview,_this.submitting,_this.submitted,_this.canPost,_this.isAlumni,_this.error);
}

@override
String toString() {
  final _this = this as PostState;
  return 'PostState(draft: ${_this.draft}, editingId: ${_this.editingId}, issues: ${_this.issues}, showPreview: ${_this.showPreview}, submitting: ${_this.submitting}, submitted: ${_this.submitted}, canPost: ${_this.canPost}, isAlumni: ${_this.isAlumni}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $PostStateCopyWith<$Res>  {
  factory $PostStateCopyWith(PostState value, $Res Function(PostState) _then) = _$PostStateCopyWithImpl;
@useResult
$Res call({
 OpportunityDraft draft, String? editingId, Set<DraftIssue> issues, bool showPreview, bool submitting, bool submitted, bool canPost, bool isAlumni, OpportunityError? error
});


$OpportunityDraftCopyWith<$Res> get draft;

}
/// @nodoc
class _$PostStateCopyWithImpl<$Res>
    implements $PostStateCopyWith<$Res> {
  _$PostStateCopyWithImpl(this._self, this._then);

  final PostState _self;
  final $Res Function(PostState) _then;

/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? draft = null,Object? editingId = freezed,Object? issues = null,Object? showPreview = null,Object? submitting = null,Object? submitted = null,Object? canPost = null,Object? isAlumni = null,Object? error = freezed,}) {
  return _then(PostState(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as OpportunityDraft,editingId: freezed == editingId ? _self.editingId : editingId // ignore: cast_nullable_to_non_nullable
as String?,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as Set<DraftIssue>,showPreview: null == showPreview ? _self.showPreview : showPreview // ignore: cast_nullable_to_non_nullable
as bool,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as bool,canPost: null == canPost ? _self.canPost : canPost // ignore: cast_nullable_to_non_nullable
as bool,isAlumni: null == isAlumni ? _self.isAlumni : isAlumni // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}
/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpportunityDraftCopyWith<$Res> get draft {
  
  return $OpportunityDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}


/// Adds pattern-matching-related methods to [PostState].
extension PostStatePatterns on PostState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostState value)  $default,){
final _that = this;
switch (_that) {
case _PostState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostState value)?  $default,){
final _that = this;
switch (_that) {
case _PostState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OpportunityDraft draft,  String? editingId,  Set<DraftIssue> issues,  bool showPreview,  bool submitting,  bool submitted,  bool canPost,  bool isAlumni,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostState() when $default != null:
return $default(_that.draft,_that.editingId,_that.issues,_that.showPreview,_that.submitting,_that.submitted,_that.canPost,_that.isAlumni,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OpportunityDraft draft,  String? editingId,  Set<DraftIssue> issues,  bool showPreview,  bool submitting,  bool submitted,  bool canPost,  bool isAlumni,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _PostState():
return $default(_that.draft,_that.editingId,_that.issues,_that.showPreview,_that.submitting,_that.submitted,_that.canPost,_that.isAlumni,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OpportunityDraft draft,  String? editingId,  Set<DraftIssue> issues,  bool showPreview,  bool submitting,  bool submitted,  bool canPost,  bool isAlumni,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _PostState() when $default != null:
return $default(_that.draft,_that.editingId,_that.issues,_that.showPreview,_that.submitting,_that.submitted,_that.canPost,_that.isAlumni,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _PostState implements PostState {
  const _PostState({this.draft = const OpportunityDraft(), this.editingId,  Set<DraftIssue> issues = const {}, this.showPreview = false, this.submitting = false, this.submitted = false, this.canPost = true, this.isAlumni = false, this.error}): _issues = issues;
  

@override@JsonKey() final  OpportunityDraft draft;
/// null for a new post; the id when editing.
@override final  String? editingId;
 final  Set<DraftIssue> _issues;
@override@JsonKey() Set<DraftIssue> get issues {
  if (_issues is EqualUnmodifiableSetView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_issues);
}

@override@JsonKey() final  bool showPreview;
@override@JsonKey() final  bool submitting;
@override@JsonKey() final  bool submitted;
@override@JsonKey() final  bool canPost;
@override@JsonKey() final  bool isAlumni;
@override final  OpportunityError? error;

/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostStateCopyWith<_PostState> get copyWith => __$PostStateCopyWithImpl<_PostState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostState&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.editingId, editingId) || other.editingId == editingId)&&const DeepCollectionEquality().equals(other.issues, _issues)&&(identical(other.showPreview, showPreview) || other.showPreview == showPreview)&&(identical(other.submitting, submitting) || other.submitting == submitting)&&(identical(other.submitted, submitted) || other.submitted == submitted)&&(identical(other.canPost, canPost) || other.canPost == canPost)&&(identical(other.isAlumni, isAlumni) || other.isAlumni == isAlumni)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,draft,editingId,const DeepCollectionEquality().hash(_issues),showPreview,submitting,submitted,canPost,isAlumni,error);
}

@override
String toString() {
    return 'PostState(draft: $draft, editingId: $editingId, issues: $issues, showPreview: $showPreview, submitting: $submitting, submitted: $submitted, canPost: $canPost, isAlumni: $isAlumni, error: $error)';
}


}

/// @nodoc
abstract mixin class _$PostStateCopyWith<$Res> implements $PostStateCopyWith<$Res> {
  factory _$PostStateCopyWith(_PostState value, $Res Function(_PostState) _then) = __$PostStateCopyWithImpl;
@override @useResult
$Res call({
 OpportunityDraft draft, String? editingId, Set<DraftIssue> issues, bool showPreview, bool submitting, bool submitted, bool canPost, bool isAlumni, OpportunityError? error
});


@override $OpportunityDraftCopyWith<$Res> get draft;

}
/// @nodoc
class __$PostStateCopyWithImpl<$Res>
    implements _$PostStateCopyWith<$Res> {
  __$PostStateCopyWithImpl(this._self, this._then);

  final _PostState _self;
  final $Res Function(_PostState) _then;

/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? draft = null,Object? editingId = freezed,Object? issues = null,Object? showPreview = null,Object? submitting = null,Object? submitted = null,Object? canPost = null,Object? isAlumni = null,Object? error = freezed,}) {
  return _then(_PostState(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as OpportunityDraft,editingId: freezed == editingId ? _self.editingId : editingId // ignore: cast_nullable_to_non_nullable
as String?,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as Set<DraftIssue>,showPreview: null == showPreview ? _self.showPreview : showPreview // ignore: cast_nullable_to_non_nullable
as bool,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as bool,canPost: null == canPost ? _self.canPost : canPost // ignore: cast_nullable_to_non_nullable
as bool,isAlumni: null == isAlumni ? _self.isAlumni : isAlumni // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpportunityDraftCopyWith<$Res> get draft {
  
  return $OpportunityDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

/// @nodoc
mixin _$MyPostsState {

 bool get loading; List<Opportunity> get items; PostStatus? get filter; OpportunityError? get error;
/// Create a copy of MyPostsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyPostsStateCopyWith<MyPostsState> get copyWith => _$MyPostsStateCopyWithImpl<MyPostsState>(this as MyPostsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MyPostsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyPostsState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as MyPostsState;
  return Object.hash(runtimeType,_this.loading,const DeepCollectionEquality().hash(_this.items),_this.filter,_this.error);
}

@override
String toString() {
  final _this = this as MyPostsState;
  return 'MyPostsState(loading: ${_this.loading}, items: ${_this.items}, filter: ${_this.filter}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $MyPostsStateCopyWith<$Res>  {
  factory $MyPostsStateCopyWith(MyPostsState value, $Res Function(MyPostsState) _then) = _$MyPostsStateCopyWithImpl;
@useResult
$Res call({
 bool loading, List<Opportunity> items, PostStatus? filter, OpportunityError? error
});




}
/// @nodoc
class _$MyPostsStateCopyWithImpl<$Res>
    implements $MyPostsStateCopyWith<$Res> {
  _$MyPostsStateCopyWithImpl(this._self, this._then);

  final MyPostsState _self;
  final $Res Function(MyPostsState) _then;

/// Create a copy of MyPostsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? items = null,Object? filter = freezed,Object? error = freezed,}) {
  return _then(MyPostsState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Opportunity>,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as PostStatus?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

}


/// Adds pattern-matching-related methods to [MyPostsState].
extension MyPostsStatePatterns on MyPostsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyPostsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyPostsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyPostsState value)  $default,){
final _that = this;
switch (_that) {
case _MyPostsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyPostsState value)?  $default,){
final _that = this;
switch (_that) {
case _MyPostsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  List<Opportunity> items,  PostStatus? filter,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyPostsState() when $default != null:
return $default(_that.loading,_that.items,_that.filter,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  List<Opportunity> items,  PostStatus? filter,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _MyPostsState():
return $default(_that.loading,_that.items,_that.filter,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  List<Opportunity> items,  PostStatus? filter,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _MyPostsState() when $default != null:
return $default(_that.loading,_that.items,_that.filter,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _MyPostsState implements MyPostsState {
  const _MyPostsState({this.loading = true,  List<Opportunity> items = const [], this.filter, this.error}): _items = items;
  

@override@JsonKey() final  bool loading;
 final  List<Opportunity> _items;
@override@JsonKey() List<Opportunity> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  PostStatus? filter;
@override final  OpportunityError? error;

/// Create a copy of MyPostsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyPostsStateCopyWith<_MyPostsState> get copyWith => __$MyPostsStateCopyWithImpl<_MyPostsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyPostsState&&(identical(other.loading, loading) || other.loading == loading)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,const DeepCollectionEquality().hash(_items),filter,error);
}

@override
String toString() {
    return 'MyPostsState(loading: $loading, items: $items, filter: $filter, error: $error)';
}


}

/// @nodoc
abstract mixin class _$MyPostsStateCopyWith<$Res> implements $MyPostsStateCopyWith<$Res> {
  factory _$MyPostsStateCopyWith(_MyPostsState value, $Res Function(_MyPostsState) _then) = __$MyPostsStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, List<Opportunity> items, PostStatus? filter, OpportunityError? error
});




}
/// @nodoc
class __$MyPostsStateCopyWithImpl<$Res>
    implements _$MyPostsStateCopyWith<$Res> {
  __$MyPostsStateCopyWithImpl(this._self, this._then);

  final _MyPostsState _self;
  final $Res Function(_MyPostsState) _then;

/// Create a copy of MyPostsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? items = null,Object? filter = freezed,Object? error = freezed,}) {
  return _then(_MyPostsState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Opportunity>,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as PostStatus?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}


}

/// @nodoc
mixin _$ModerationState {

 bool get loading; bool get busy; List<QueueItem> get items; OpportunityError? get error;
/// Create a copy of ModerationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModerationStateCopyWith<ModerationState> get copyWith => _$ModerationStateCopyWithImpl<ModerationState>(this as ModerationState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ModerationState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModerationState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as ModerationState;
  return Object.hash(runtimeType,_this.loading,_this.busy,const DeepCollectionEquality().hash(_this.items),_this.error);
}

@override
String toString() {
  final _this = this as ModerationState;
  return 'ModerationState(loading: ${_this.loading}, busy: ${_this.busy}, items: ${_this.items}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $ModerationStateCopyWith<$Res>  {
  factory $ModerationStateCopyWith(ModerationState value, $Res Function(ModerationState) _then) = _$ModerationStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool busy, List<QueueItem> items, OpportunityError? error
});




}
/// @nodoc
class _$ModerationStateCopyWithImpl<$Res>
    implements $ModerationStateCopyWith<$Res> {
  _$ModerationStateCopyWithImpl(this._self, this._then);

  final ModerationState _self;
  final $Res Function(ModerationState) _then;

/// Create a copy of ModerationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? busy = null,Object? items = null,Object? error = freezed,}) {
  return _then(ModerationState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<QueueItem>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

}


/// Adds pattern-matching-related methods to [ModerationState].
extension ModerationStatePatterns on ModerationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ModerationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ModerationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ModerationState value)  $default,){
final _that = this;
switch (_that) {
case _ModerationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ModerationState value)?  $default,){
final _that = this;
switch (_that) {
case _ModerationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool busy,  List<QueueItem> items,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ModerationState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool busy,  List<QueueItem> items,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _ModerationState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool busy,  List<QueueItem> items,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _ModerationState() when $default != null:
return $default(_that.loading,_that.busy,_that.items,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _ModerationState implements ModerationState {
  const _ModerationState({this.loading = true, this.busy = false,  List<QueueItem> items = const [], this.error}): _items = items;
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool busy;
 final  List<QueueItem> _items;
@override@JsonKey() List<QueueItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  OpportunityError? error;

/// Create a copy of ModerationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ModerationStateCopyWith<_ModerationState> get copyWith => __$ModerationStateCopyWithImpl<_ModerationState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ModerationState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.busy, busy) || other.busy == busy)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,busy,const DeepCollectionEquality().hash(_items),error);
}

@override
String toString() {
    return 'ModerationState(loading: $loading, busy: $busy, items: $items, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ModerationStateCopyWith<$Res> implements $ModerationStateCopyWith<$Res> {
  factory _$ModerationStateCopyWith(_ModerationState value, $Res Function(_ModerationState) _then) = __$ModerationStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool busy, List<QueueItem> items, OpportunityError? error
});




}
/// @nodoc
class __$ModerationStateCopyWithImpl<$Res>
    implements _$ModerationStateCopyWith<$Res> {
  __$ModerationStateCopyWithImpl(this._self, this._then);

  final _ModerationState _self;
  final $Res Function(_ModerationState) _then;

/// Create a copy of ModerationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? busy = null,Object? items = null,Object? error = freezed,}) {
  return _then(_ModerationState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<QueueItem>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}


}

/// @nodoc
mixin _$PostingSettingState {

 bool get loading; String get value; bool get saved; OpportunityError? get error;
/// Create a copy of PostingSettingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostingSettingStateCopyWith<PostingSettingState> get copyWith => _$PostingSettingStateCopyWithImpl<PostingSettingState>(this as PostingSettingState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PostingSettingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostingSettingState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.saved, _this.saved) || other.saved == _this.saved)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as PostingSettingState;
  return Object.hash(runtimeType,_this.loading,_this.value,_this.saved,_this.error);
}

@override
String toString() {
  final _this = this as PostingSettingState;
  return 'PostingSettingState(loading: ${_this.loading}, value: ${_this.value}, saved: ${_this.saved}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $PostingSettingStateCopyWith<$Res>  {
  factory $PostingSettingStateCopyWith(PostingSettingState value, $Res Function(PostingSettingState) _then) = _$PostingSettingStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String value, bool saved, OpportunityError? error
});




}
/// @nodoc
class _$PostingSettingStateCopyWithImpl<$Res>
    implements $PostingSettingStateCopyWith<$Res> {
  _$PostingSettingStateCopyWithImpl(this._self, this._then);

  final PostingSettingState _self;
  final $Res Function(PostingSettingState) _then;

/// Create a copy of PostingSettingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? value = null,Object? saved = null,Object? error = freezed,}) {
  return _then(PostingSettingState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

}


/// Adds pattern-matching-related methods to [PostingSettingState].
extension PostingSettingStatePatterns on PostingSettingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostingSettingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostingSettingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostingSettingState value)  $default,){
final _that = this;
switch (_that) {
case _PostingSettingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostingSettingState value)?  $default,){
final _that = this;
switch (_that) {
case _PostingSettingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String value,  bool saved,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostingSettingState() when $default != null:
return $default(_that.loading,_that.value,_that.saved,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String value,  bool saved,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _PostingSettingState():
return $default(_that.loading,_that.value,_that.saved,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String value,  bool saved,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _PostingSettingState() when $default != null:
return $default(_that.loading,_that.value,_that.saved,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _PostingSettingState implements PostingSettingState {
  const _PostingSettingState({this.loading = true, this.value = 'verified_users', this.saved = false, this.error});
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  String value;
@override@JsonKey() final  bool saved;
@override final  OpportunityError? error;

/// Create a copy of PostingSettingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostingSettingStateCopyWith<_PostingSettingState> get copyWith => __$PostingSettingStateCopyWithImpl<_PostingSettingState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostingSettingState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.value, value) || other.value == value)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,value,saved,error);
}

@override
String toString() {
    return 'PostingSettingState(loading: $loading, value: $value, saved: $saved, error: $error)';
}


}

/// @nodoc
abstract mixin class _$PostingSettingStateCopyWith<$Res> implements $PostingSettingStateCopyWith<$Res> {
  factory _$PostingSettingStateCopyWith(_PostingSettingState value, $Res Function(_PostingSettingState) _then) = __$PostingSettingStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String value, bool saved, OpportunityError? error
});




}
/// @nodoc
class __$PostingSettingStateCopyWithImpl<$Res>
    implements _$PostingSettingStateCopyWith<$Res> {
  __$PostingSettingStateCopyWithImpl(this._self, this._then);

  final _PostingSettingState _self;
  final $Res Function(_PostingSettingState) _then;

/// Create a copy of PostingSettingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? value = null,Object? saved = null,Object? error = freezed,}) {
  return _then(_PostingSettingState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}


}

// dart format on
