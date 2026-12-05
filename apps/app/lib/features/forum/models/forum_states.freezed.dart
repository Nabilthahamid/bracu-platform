// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'forum_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ForumListState {

 List<Question> get items; List<Tag> get tags; String get query; String? get tagId; QuestionSort get sort; bool get loading; bool get loadingMore; bool get hasMore; ForumError? get error;
/// Create a copy of ForumListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForumListStateCopyWith<ForumListState> get copyWith => _$ForumListStateCopyWithImpl<ForumListState>(this as ForumListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ForumListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForumListState&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.tagId, _this.tagId) || other.tagId == _this.tagId)&&(identical(other.sort, _this.sort) || other.sort == _this.sort)&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.loadingMore, _this.loadingMore) || other.loadingMore == _this.loadingMore)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as ForumListState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.tags),_this.query,_this.tagId,_this.sort,_this.loading,_this.loadingMore,_this.hasMore,_this.error);
}

@override
String toString() {
  final _this = this as ForumListState;
  return 'ForumListState(items: ${_this.items}, tags: ${_this.tags}, query: ${_this.query}, tagId: ${_this.tagId}, sort: ${_this.sort}, loading: ${_this.loading}, loadingMore: ${_this.loadingMore}, hasMore: ${_this.hasMore}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $ForumListStateCopyWith<$Res>  {
  factory $ForumListStateCopyWith(ForumListState value, $Res Function(ForumListState) _then) = _$ForumListStateCopyWithImpl;
@useResult
$Res call({
 List<Question> items, List<Tag> tags, String query, String? tagId, QuestionSort sort, bool loading, bool loadingMore, bool hasMore, ForumError? error
});




}
/// @nodoc
class _$ForumListStateCopyWithImpl<$Res>
    implements $ForumListStateCopyWith<$Res> {
  _$ForumListStateCopyWithImpl(this._self, this._then);

  final ForumListState _self;
  final $Res Function(ForumListState) _then;

/// Create a copy of ForumListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? tags = null,Object? query = null,Object? tagId = freezed,Object? sort = null,Object? loading = null,Object? loadingMore = null,Object? hasMore = null,Object? error = freezed,}) {
  return _then(ForumListState(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Question>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,tagId: freezed == tagId ? _self.tagId : tagId // ignore: cast_nullable_to_non_nullable
as String?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as QuestionSort,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ForumError?,
  ));
}

}


/// Adds pattern-matching-related methods to [ForumListState].
extension ForumListStatePatterns on ForumListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ForumListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ForumListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ForumListState value)  $default,){
final _that = this;
switch (_that) {
case _ForumListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ForumListState value)?  $default,){
final _that = this;
switch (_that) {
case _ForumListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Question> items,  List<Tag> tags,  String query,  String? tagId,  QuestionSort sort,  bool loading,  bool loadingMore,  bool hasMore,  ForumError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ForumListState() when $default != null:
return $default(_that.items,_that.tags,_that.query,_that.tagId,_that.sort,_that.loading,_that.loadingMore,_that.hasMore,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Question> items,  List<Tag> tags,  String query,  String? tagId,  QuestionSort sort,  bool loading,  bool loadingMore,  bool hasMore,  ForumError? error)  $default,) {final _that = this;
switch (_that) {
case _ForumListState():
return $default(_that.items,_that.tags,_that.query,_that.tagId,_that.sort,_that.loading,_that.loadingMore,_that.hasMore,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Question> items,  List<Tag> tags,  String query,  String? tagId,  QuestionSort sort,  bool loading,  bool loadingMore,  bool hasMore,  ForumError? error)?  $default,) {final _that = this;
switch (_that) {
case _ForumListState() when $default != null:
return $default(_that.items,_that.tags,_that.query,_that.tagId,_that.sort,_that.loading,_that.loadingMore,_that.hasMore,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _ForumListState implements ForumListState {
  const _ForumListState({ List<Question> items = const [],  List<Tag> tags = const [], this.query = '', this.tagId, this.sort = QuestionSort.newest, this.loading = true, this.loadingMore = false, this.hasMore = true, this.error}): _items = items,_tags = tags;
  

 final  List<Question> _items;
@override@JsonKey() List<Question> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<Tag> _tags;
@override@JsonKey() List<Tag> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey() final  String query;
@override final  String? tagId;
@override@JsonKey() final  QuestionSort sort;
@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool loadingMore;
@override@JsonKey() final  bool hasMore;
@override final  ForumError? error;

/// Create a copy of ForumListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForumListStateCopyWith<_ForumListState> get copyWith => __$ForumListStateCopyWithImpl<_ForumListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ForumListState&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.query, query) || other.query == query)&&(identical(other.tagId, tagId) || other.tagId == tagId)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_tags),query,tagId,sort,loading,loadingMore,hasMore,error);
}

@override
String toString() {
    return 'ForumListState(items: $items, tags: $tags, query: $query, tagId: $tagId, sort: $sort, loading: $loading, loadingMore: $loadingMore, hasMore: $hasMore, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ForumListStateCopyWith<$Res> implements $ForumListStateCopyWith<$Res> {
  factory _$ForumListStateCopyWith(_ForumListState value, $Res Function(_ForumListState) _then) = __$ForumListStateCopyWithImpl;
@override @useResult
$Res call({
 List<Question> items, List<Tag> tags, String query, String? tagId, QuestionSort sort, bool loading, bool loadingMore, bool hasMore, ForumError? error
});




}
/// @nodoc
class __$ForumListStateCopyWithImpl<$Res>
    implements _$ForumListStateCopyWith<$Res> {
  __$ForumListStateCopyWithImpl(this._self, this._then);

  final _ForumListState _self;
  final $Res Function(_ForumListState) _then;

/// Create a copy of ForumListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? tags = null,Object? query = null,Object? tagId = freezed,Object? sort = null,Object? loading = null,Object? loadingMore = null,Object? hasMore = null,Object? error = freezed,}) {
  return _then(_ForumListState(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Question>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,tagId: freezed == tagId ? _self.tagId : tagId // ignore: cast_nullable_to_non_nullable
as String?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as QuestionSort,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ForumError?,
  ));
}


}

/// @nodoc
mixin _$AskState {

 List<Tag> get tags; Set<String> get selectedTagIds; Set<AskIssue> get issues; bool get submitting; String? get createdId; ForumError? get error;
/// Create a copy of AskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AskStateCopyWith<AskState> get copyWith => _$AskStateCopyWithImpl<AskState>(this as AskState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AskState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AskState&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.selectedTagIds, _this.selectedTagIds)&&const DeepCollectionEquality().equals(other.issues, _this.issues)&&(identical(other.submitting, _this.submitting) || other.submitting == _this.submitting)&&(identical(other.createdId, _this.createdId) || other.createdId == _this.createdId)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as AskState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.selectedTagIds),const DeepCollectionEquality().hash(_this.issues),_this.submitting,_this.createdId,_this.error);
}

@override
String toString() {
  final _this = this as AskState;
  return 'AskState(tags: ${_this.tags}, selectedTagIds: ${_this.selectedTagIds}, issues: ${_this.issues}, submitting: ${_this.submitting}, createdId: ${_this.createdId}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $AskStateCopyWith<$Res>  {
  factory $AskStateCopyWith(AskState value, $Res Function(AskState) _then) = _$AskStateCopyWithImpl;
@useResult
$Res call({
 List<Tag> tags, Set<String> selectedTagIds, Set<AskIssue> issues, bool submitting, String? createdId, ForumError? error
});




}
/// @nodoc
class _$AskStateCopyWithImpl<$Res>
    implements $AskStateCopyWith<$Res> {
  _$AskStateCopyWithImpl(this._self, this._then);

  final AskState _self;
  final $Res Function(AskState) _then;

/// Create a copy of AskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tags = null,Object? selectedTagIds = null,Object? issues = null,Object? submitting = null,Object? createdId = freezed,Object? error = freezed,}) {
  return _then(AskState(
tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>,selectedTagIds: null == selectedTagIds ? _self.selectedTagIds : selectedTagIds // ignore: cast_nullable_to_non_nullable
as Set<String>,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as Set<AskIssue>,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,createdId: freezed == createdId ? _self.createdId : createdId // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ForumError?,
  ));
}

}


/// Adds pattern-matching-related methods to [AskState].
extension AskStatePatterns on AskState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AskState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AskState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AskState value)  $default,){
final _that = this;
switch (_that) {
case _AskState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AskState value)?  $default,){
final _that = this;
switch (_that) {
case _AskState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Tag> tags,  Set<String> selectedTagIds,  Set<AskIssue> issues,  bool submitting,  String? createdId,  ForumError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AskState() when $default != null:
return $default(_that.tags,_that.selectedTagIds,_that.issues,_that.submitting,_that.createdId,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Tag> tags,  Set<String> selectedTagIds,  Set<AskIssue> issues,  bool submitting,  String? createdId,  ForumError? error)  $default,) {final _that = this;
switch (_that) {
case _AskState():
return $default(_that.tags,_that.selectedTagIds,_that.issues,_that.submitting,_that.createdId,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Tag> tags,  Set<String> selectedTagIds,  Set<AskIssue> issues,  bool submitting,  String? createdId,  ForumError? error)?  $default,) {final _that = this;
switch (_that) {
case _AskState() when $default != null:
return $default(_that.tags,_that.selectedTagIds,_that.issues,_that.submitting,_that.createdId,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _AskState implements AskState {
  const _AskState({ List<Tag> tags = const [],  Set<String> selectedTagIds = const {},  Set<AskIssue> issues = const {}, this.submitting = false, this.createdId, this.error}): _tags = tags,_selectedTagIds = selectedTagIds,_issues = issues;
  

 final  List<Tag> _tags;
@override@JsonKey() List<Tag> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  Set<String> _selectedTagIds;
@override@JsonKey() Set<String> get selectedTagIds {
  if (_selectedTagIds is EqualUnmodifiableSetView) return _selectedTagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_selectedTagIds);
}

 final  Set<AskIssue> _issues;
@override@JsonKey() Set<AskIssue> get issues {
  if (_issues is EqualUnmodifiableSetView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_issues);
}

@override@JsonKey() final  bool submitting;
@override final  String? createdId;
@override final  ForumError? error;

/// Create a copy of AskState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AskStateCopyWith<_AskState> get copyWith => __$AskStateCopyWithImpl<_AskState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AskState&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.selectedTagIds, _selectedTagIds)&&const DeepCollectionEquality().equals(other.issues, _issues)&&(identical(other.submitting, submitting) || other.submitting == submitting)&&(identical(other.createdId, createdId) || other.createdId == createdId)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_selectedTagIds),const DeepCollectionEquality().hash(_issues),submitting,createdId,error);
}

@override
String toString() {
    return 'AskState(tags: $tags, selectedTagIds: $selectedTagIds, issues: $issues, submitting: $submitting, createdId: $createdId, error: $error)';
}


}

/// @nodoc
abstract mixin class _$AskStateCopyWith<$Res> implements $AskStateCopyWith<$Res> {
  factory _$AskStateCopyWith(_AskState value, $Res Function(_AskState) _then) = __$AskStateCopyWithImpl;
@override @useResult
$Res call({
 List<Tag> tags, Set<String> selectedTagIds, Set<AskIssue> issues, bool submitting, String? createdId, ForumError? error
});




}
/// @nodoc
class __$AskStateCopyWithImpl<$Res>
    implements _$AskStateCopyWith<$Res> {
  __$AskStateCopyWithImpl(this._self, this._then);

  final _AskState _self;
  final $Res Function(_AskState) _then;

/// Create a copy of AskState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tags = null,Object? selectedTagIds = null,Object? issues = null,Object? submitting = null,Object? createdId = freezed,Object? error = freezed,}) {
  return _then(_AskState(
tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>,selectedTagIds: null == selectedTagIds ? _self._selectedTagIds : selectedTagIds // ignore: cast_nullable_to_non_nullable
as Set<String>,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as Set<AskIssue>,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,createdId: freezed == createdId ? _self.createdId : createdId // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ForumError?,
  ));
}


}

/// @nodoc
mixin _$QuestionDetailState {

 Question? get question; List<Answer> get answers;/// Comments grouped by the id of the question or answer they belong to.
 Map<String, List<Comment>> get comments; bool get loading; bool get busy; ForumNotice? get notice; ForumError? get error;
/// Create a copy of QuestionDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionDetailStateCopyWith<QuestionDetailState> get copyWith => _$QuestionDetailStateCopyWithImpl<QuestionDetailState>(this as QuestionDetailState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as QuestionDetailState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionDetailState&&(identical(other.question, _this.question) || other.question == _this.question)&&const DeepCollectionEquality().equals(other.answers, _this.answers)&&const DeepCollectionEquality().equals(other.comments, _this.comments)&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as QuestionDetailState;
  return Object.hash(runtimeType,_this.question,const DeepCollectionEquality().hash(_this.answers),const DeepCollectionEquality().hash(_this.comments),_this.loading,_this.busy,_this.notice,_this.error);
}

@override
String toString() {
  final _this = this as QuestionDetailState;
  return 'QuestionDetailState(question: ${_this.question}, answers: ${_this.answers}, comments: ${_this.comments}, loading: ${_this.loading}, busy: ${_this.busy}, notice: ${_this.notice}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $QuestionDetailStateCopyWith<$Res>  {
  factory $QuestionDetailStateCopyWith(QuestionDetailState value, $Res Function(QuestionDetailState) _then) = _$QuestionDetailStateCopyWithImpl;
@useResult
$Res call({
 Question? question, List<Answer> answers, Map<String, List<Comment>> comments, bool loading, bool busy, ForumNotice? notice, ForumError? error
});


$QuestionCopyWith<$Res>? get question;

}
/// @nodoc
class _$QuestionDetailStateCopyWithImpl<$Res>
    implements $QuestionDetailStateCopyWith<$Res> {
  _$QuestionDetailStateCopyWithImpl(this._self, this._then);

  final QuestionDetailState _self;
  final $Res Function(QuestionDetailState) _then;

/// Create a copy of QuestionDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? question = freezed,Object? answers = null,Object? comments = null,Object? loading = null,Object? busy = null,Object? notice = freezed,Object? error = freezed,}) {
  return _then(QuestionDetailState(
question: freezed == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as Question?,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as List<Answer>,comments: null == comments ? _self.comments : comments // ignore: cast_nullable_to_non_nullable
as Map<String, List<Comment>>,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as ForumNotice?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ForumError?,
  ));
}
/// Create a copy of QuestionDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuestionCopyWith<$Res>? get question {
    if (_self.question == null) {
    return null;
  }

  return $QuestionCopyWith<$Res>(_self.question!, (value) {
    return _then(_self.copyWith(question: value));
  });
}
}


/// Adds pattern-matching-related methods to [QuestionDetailState].
extension QuestionDetailStatePatterns on QuestionDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionDetailState value)  $default,){
final _that = this;
switch (_that) {
case _QuestionDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Question? question,  List<Answer> answers,  Map<String, List<Comment>> comments,  bool loading,  bool busy,  ForumNotice? notice,  ForumError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionDetailState() when $default != null:
return $default(_that.question,_that.answers,_that.comments,_that.loading,_that.busy,_that.notice,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Question? question,  List<Answer> answers,  Map<String, List<Comment>> comments,  bool loading,  bool busy,  ForumNotice? notice,  ForumError? error)  $default,) {final _that = this;
switch (_that) {
case _QuestionDetailState():
return $default(_that.question,_that.answers,_that.comments,_that.loading,_that.busy,_that.notice,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Question? question,  List<Answer> answers,  Map<String, List<Comment>> comments,  bool loading,  bool busy,  ForumNotice? notice,  ForumError? error)?  $default,) {final _that = this;
switch (_that) {
case _QuestionDetailState() when $default != null:
return $default(_that.question,_that.answers,_that.comments,_that.loading,_that.busy,_that.notice,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _QuestionDetailState implements QuestionDetailState {
  const _QuestionDetailState({this.question,  List<Answer> answers = const [],  Map<String, List<Comment>> comments = const {}, this.loading = true, this.busy = false, this.notice, this.error}): _answers = answers,_comments = comments;
  

@override final  Question? question;
 final  List<Answer> _answers;
@override@JsonKey() List<Answer> get answers {
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_answers);
}

/// Comments grouped by the id of the question or answer they belong to.
 final  Map<String, List<Comment>> _comments;
/// Comments grouped by the id of the question or answer they belong to.
@override@JsonKey() Map<String, List<Comment>> get comments {
  if (_comments is EqualUnmodifiableMapView) return _comments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_comments);
}

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool busy;
@override final  ForumNotice? notice;
@override final  ForumError? error;

/// Create a copy of QuestionDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionDetailStateCopyWith<_QuestionDetailState> get copyWith => __$QuestionDetailStateCopyWithImpl<_QuestionDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionDetailState&&(identical(other.question, question) || other.question == question)&&const DeepCollectionEquality().equals(other.answers, _answers)&&const DeepCollectionEquality().equals(other.comments, _comments)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,question,const DeepCollectionEquality().hash(_answers),const DeepCollectionEquality().hash(_comments),loading,busy,notice,error);
}

@override
String toString() {
    return 'QuestionDetailState(question: $question, answers: $answers, comments: $comments, loading: $loading, busy: $busy, notice: $notice, error: $error)';
}


}

/// @nodoc
abstract mixin class _$QuestionDetailStateCopyWith<$Res> implements $QuestionDetailStateCopyWith<$Res> {
  factory _$QuestionDetailStateCopyWith(_QuestionDetailState value, $Res Function(_QuestionDetailState) _then) = __$QuestionDetailStateCopyWithImpl;
@override @useResult
$Res call({
 Question? question, List<Answer> answers, Map<String, List<Comment>> comments, bool loading, bool busy, ForumNotice? notice, ForumError? error
});


@override $QuestionCopyWith<$Res>? get question;

}
/// @nodoc
class __$QuestionDetailStateCopyWithImpl<$Res>
    implements _$QuestionDetailStateCopyWith<$Res> {
  __$QuestionDetailStateCopyWithImpl(this._self, this._then);

  final _QuestionDetailState _self;
  final $Res Function(_QuestionDetailState) _then;

/// Create a copy of QuestionDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? question = freezed,Object? answers = null,Object? comments = null,Object? loading = null,Object? busy = null,Object? notice = freezed,Object? error = freezed,}) {
  return _then(_QuestionDetailState(
question: freezed == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as Question?,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<Answer>,comments: null == comments ? _self._comments : comments // ignore: cast_nullable_to_non_nullable
as Map<String, List<Comment>>,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as ForumNotice?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ForumError?,
  ));
}

/// Create a copy of QuestionDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuestionCopyWith<$Res>? get question {
    if (_self.question == null) {
    return null;
  }

  return $QuestionCopyWith<$Res>(_self.question!, (value) {
    return _then(_self.copyWith(question: value));
  });
}
}

/// @nodoc
mixin _$ModerationState {

 List<ForumReport> get items; List<Tag> get tags;/// Names revealed this session, by question id. Each reveal was logged by the server.
 Map<String, String> get revealed; bool get loading; ForumNotice? get notice; ForumError? get error;
/// Create a copy of ModerationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModerationStateCopyWith<ModerationState> get copyWith => _$ModerationStateCopyWithImpl<ModerationState>(this as ModerationState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ModerationState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModerationState&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.revealed, _this.revealed)&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as ModerationState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.revealed),_this.loading,_this.notice,_this.error);
}

@override
String toString() {
  final _this = this as ModerationState;
  return 'ModerationState(items: ${_this.items}, tags: ${_this.tags}, revealed: ${_this.revealed}, loading: ${_this.loading}, notice: ${_this.notice}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $ModerationStateCopyWith<$Res>  {
  factory $ModerationStateCopyWith(ModerationState value, $Res Function(ModerationState) _then) = _$ModerationStateCopyWithImpl;
@useResult
$Res call({
 List<ForumReport> items, List<Tag> tags, Map<String, String> revealed, bool loading, ForumNotice? notice, ForumError? error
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
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? tags = null,Object? revealed = null,Object? loading = null,Object? notice = freezed,Object? error = freezed,}) {
  return _then(ModerationState(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ForumReport>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>,revealed: null == revealed ? _self.revealed : revealed // ignore: cast_nullable_to_non_nullable
as Map<String, String>,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as ForumNotice?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ForumError?,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ForumReport> items,  List<Tag> tags,  Map<String, String> revealed,  bool loading,  ForumNotice? notice,  ForumError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ModerationState() when $default != null:
return $default(_that.items,_that.tags,_that.revealed,_that.loading,_that.notice,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ForumReport> items,  List<Tag> tags,  Map<String, String> revealed,  bool loading,  ForumNotice? notice,  ForumError? error)  $default,) {final _that = this;
switch (_that) {
case _ModerationState():
return $default(_that.items,_that.tags,_that.revealed,_that.loading,_that.notice,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ForumReport> items,  List<Tag> tags,  Map<String, String> revealed,  bool loading,  ForumNotice? notice,  ForumError? error)?  $default,) {final _that = this;
switch (_that) {
case _ModerationState() when $default != null:
return $default(_that.items,_that.tags,_that.revealed,_that.loading,_that.notice,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _ModerationState implements ModerationState {
  const _ModerationState({ List<ForumReport> items = const [],  List<Tag> tags = const [],  Map<String, String> revealed = const {}, this.loading = true, this.notice, this.error}): _items = items,_tags = tags,_revealed = revealed;
  

 final  List<ForumReport> _items;
@override@JsonKey() List<ForumReport> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<Tag> _tags;
@override@JsonKey() List<Tag> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

/// Names revealed this session, by question id. Each reveal was logged by the server.
 final  Map<String, String> _revealed;
/// Names revealed this session, by question id. Each reveal was logged by the server.
@override@JsonKey() Map<String, String> get revealed {
  if (_revealed is EqualUnmodifiableMapView) return _revealed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_revealed);
}

@override@JsonKey() final  bool loading;
@override final  ForumNotice? notice;
@override final  ForumError? error;

/// Create a copy of ModerationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ModerationStateCopyWith<_ModerationState> get copyWith => __$ModerationStateCopyWithImpl<_ModerationState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ModerationState&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.revealed, _revealed)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_revealed),loading,notice,error);
}

@override
String toString() {
    return 'ModerationState(items: $items, tags: $tags, revealed: $revealed, loading: $loading, notice: $notice, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ModerationStateCopyWith<$Res> implements $ModerationStateCopyWith<$Res> {
  factory _$ModerationStateCopyWith(_ModerationState value, $Res Function(_ModerationState) _then) = __$ModerationStateCopyWithImpl;
@override @useResult
$Res call({
 List<ForumReport> items, List<Tag> tags, Map<String, String> revealed, bool loading, ForumNotice? notice, ForumError? error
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
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? tags = null,Object? revealed = null,Object? loading = null,Object? notice = freezed,Object? error = freezed,}) {
  return _then(_ModerationState(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ForumReport>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>,revealed: null == revealed ? _self._revealed : revealed // ignore: cast_nullable_to_non_nullable
as Map<String, String>,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as ForumNotice?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ForumError?,
  ));
}


}

// dart format on
