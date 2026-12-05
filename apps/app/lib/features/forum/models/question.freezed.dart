// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Question {

 String get id; String get title; String? get body; String get status; bool get isAnonymous; int get score; int get answerCount; String? get acceptedAnswerId; DateTime? get createdAt; DateTime? get editedAt; String? get authorName;/// 'student' or 'alumnus'; null when the question is anonymous.
 String? get authorRole; bool get isMine;/// My own vote: 1, -1 or null.
 int? get myVote; List<Tag> get tags;
/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionCopyWith<Question> get copyWith => _$QuestionCopyWithImpl<Question>(this as Question, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Question;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Question&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.isAnonymous, _this.isAnonymous) || other.isAnonymous == _this.isAnonymous)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.answerCount, _this.answerCount) || other.answerCount == _this.answerCount)&&(identical(other.acceptedAnswerId, _this.acceptedAnswerId) || other.acceptedAnswerId == _this.acceptedAnswerId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.editedAt, _this.editedAt) || other.editedAt == _this.editedAt)&&(identical(other.authorName, _this.authorName) || other.authorName == _this.authorName)&&(identical(other.authorRole, _this.authorRole) || other.authorRole == _this.authorRole)&&(identical(other.isMine, _this.isMine) || other.isMine == _this.isMine)&&(identical(other.myVote, _this.myVote) || other.myVote == _this.myVote)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}


@override
int get hashCode {
  final _this = this as Question;
  return Object.hash(runtimeType,_this.id,_this.title,_this.body,_this.status,_this.isAnonymous,_this.score,_this.answerCount,_this.acceptedAnswerId,_this.createdAt,_this.editedAt,_this.authorName,_this.authorRole,_this.isMine,_this.myVote,const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as Question;
  return 'Question(id: ${_this.id}, title: ${_this.title}, body: ${_this.body}, status: ${_this.status}, isAnonymous: ${_this.isAnonymous}, score: ${_this.score}, answerCount: ${_this.answerCount}, acceptedAnswerId: ${_this.acceptedAnswerId}, createdAt: ${_this.createdAt}, editedAt: ${_this.editedAt}, authorName: ${_this.authorName}, authorRole: ${_this.authorRole}, isMine: ${_this.isMine}, myVote: ${_this.myVote}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $QuestionCopyWith<$Res>  {
  factory $QuestionCopyWith(Question value, $Res Function(Question) _then) = _$QuestionCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? body, String status, bool isAnonymous, int score, int answerCount, String? acceptedAnswerId, DateTime? createdAt, DateTime? editedAt, String? authorName, String? authorRole, bool isMine, int? myVote, List<Tag> tags
});




}
/// @nodoc
class _$QuestionCopyWithImpl<$Res>
    implements $QuestionCopyWith<$Res> {
  _$QuestionCopyWithImpl(this._self, this._then);

  final Question _self;
  final $Res Function(Question) _then;

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? body = freezed,Object? status = null,Object? isAnonymous = null,Object? score = null,Object? answerCount = null,Object? acceptedAnswerId = freezed,Object? createdAt = freezed,Object? editedAt = freezed,Object? authorName = freezed,Object? authorRole = freezed,Object? isMine = null,Object? myVote = freezed,Object? tags = null,}) {
  return _then(Question(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,isAnonymous: null == isAnonymous ? _self.isAnonymous : isAnonymous // ignore: cast_nullable_to_non_nullable
as bool,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,answerCount: null == answerCount ? _self.answerCount : answerCount // ignore: cast_nullable_to_non_nullable
as int,acceptedAnswerId: freezed == acceptedAnswerId ? _self.acceptedAnswerId : acceptedAnswerId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,editedAt: freezed == editedAt ? _self.editedAt : editedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,authorRole: freezed == authorRole ? _self.authorRole : authorRole // ignore: cast_nullable_to_non_nullable
as String?,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,myVote: freezed == myVote ? _self.myVote : myVote // ignore: cast_nullable_to_non_nullable
as int?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>,
  ));
}

}


/// Adds pattern-matching-related methods to [Question].
extension QuestionPatterns on Question {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Question value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Question() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Question value)  $default,){
final _that = this;
switch (_that) {
case _Question():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Question value)?  $default,){
final _that = this;
switch (_that) {
case _Question() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? body,  String status,  bool isAnonymous,  int score,  int answerCount,  String? acceptedAnswerId,  DateTime? createdAt,  DateTime? editedAt,  String? authorName,  String? authorRole,  bool isMine,  int? myVote,  List<Tag> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Question() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.status,_that.isAnonymous,_that.score,_that.answerCount,_that.acceptedAnswerId,_that.createdAt,_that.editedAt,_that.authorName,_that.authorRole,_that.isMine,_that.myVote,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? body,  String status,  bool isAnonymous,  int score,  int answerCount,  String? acceptedAnswerId,  DateTime? createdAt,  DateTime? editedAt,  String? authorName,  String? authorRole,  bool isMine,  int? myVote,  List<Tag> tags)  $default,) {final _that = this;
switch (_that) {
case _Question():
return $default(_that.id,_that.title,_that.body,_that.status,_that.isAnonymous,_that.score,_that.answerCount,_that.acceptedAnswerId,_that.createdAt,_that.editedAt,_that.authorName,_that.authorRole,_that.isMine,_that.myVote,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? body,  String status,  bool isAnonymous,  int score,  int answerCount,  String? acceptedAnswerId,  DateTime? createdAt,  DateTime? editedAt,  String? authorName,  String? authorRole,  bool isMine,  int? myVote,  List<Tag> tags)?  $default,) {final _that = this;
switch (_that) {
case _Question() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.status,_that.isAnonymous,_that.score,_that.answerCount,_that.acceptedAnswerId,_that.createdAt,_that.editedAt,_that.authorName,_that.authorRole,_that.isMine,_that.myVote,_that.tags);case _:
  return null;

}
}

}

/// @nodoc


class _Question implements Question {
  const _Question({required this.id, required this.title, this.body, required this.status, this.isAnonymous = false, this.score = 0, this.answerCount = 0, this.acceptedAnswerId, this.createdAt, this.editedAt, this.authorName, this.authorRole, this.isMine = false, this.myVote,  List<Tag> tags = const []}): _tags = tags;
  

@override final  String id;
@override final  String title;
@override final  String? body;
@override final  String status;
@override@JsonKey() final  bool isAnonymous;
@override@JsonKey() final  int score;
@override@JsonKey() final  int answerCount;
@override final  String? acceptedAnswerId;
@override final  DateTime? createdAt;
@override final  DateTime? editedAt;
@override final  String? authorName;
/// 'student' or 'alumnus'; null when the question is anonymous.
@override final  String? authorRole;
@override@JsonKey() final  bool isMine;
/// My own vote: 1, -1 or null.
@override final  int? myVote;
 final  List<Tag> _tags;
@override@JsonKey() List<Tag> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionCopyWith<_Question> get copyWith => __$QuestionCopyWithImpl<_Question>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Question&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.status, status) || other.status == status)&&(identical(other.isAnonymous, isAnonymous) || other.isAnonymous == isAnonymous)&&(identical(other.score, score) || other.score == score)&&(identical(other.answerCount, answerCount) || other.answerCount == answerCount)&&(identical(other.acceptedAnswerId, acceptedAnswerId) || other.acceptedAnswerId == acceptedAnswerId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.editedAt, editedAt) || other.editedAt == editedAt)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.authorRole, authorRole) || other.authorRole == authorRole)&&(identical(other.isMine, isMine) || other.isMine == isMine)&&(identical(other.myVote, myVote) || other.myVote == myVote)&&const DeepCollectionEquality().equals(other.tags, _tags));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,body,status,isAnonymous,score,answerCount,acceptedAnswerId,createdAt,editedAt,authorName,authorRole,isMine,myVote,const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'Question(id: $id, title: $title, body: $body, status: $status, isAnonymous: $isAnonymous, score: $score, answerCount: $answerCount, acceptedAnswerId: $acceptedAnswerId, createdAt: $createdAt, editedAt: $editedAt, authorName: $authorName, authorRole: $authorRole, isMine: $isMine, myVote: $myVote, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$QuestionCopyWith<$Res> implements $QuestionCopyWith<$Res> {
  factory _$QuestionCopyWith(_Question value, $Res Function(_Question) _then) = __$QuestionCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? body, String status, bool isAnonymous, int score, int answerCount, String? acceptedAnswerId, DateTime? createdAt, DateTime? editedAt, String? authorName, String? authorRole, bool isMine, int? myVote, List<Tag> tags
});




}
/// @nodoc
class __$QuestionCopyWithImpl<$Res>
    implements _$QuestionCopyWith<$Res> {
  __$QuestionCopyWithImpl(this._self, this._then);

  final _Question _self;
  final $Res Function(_Question) _then;

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? body = freezed,Object? status = null,Object? isAnonymous = null,Object? score = null,Object? answerCount = null,Object? acceptedAnswerId = freezed,Object? createdAt = freezed,Object? editedAt = freezed,Object? authorName = freezed,Object? authorRole = freezed,Object? isMine = null,Object? myVote = freezed,Object? tags = null,}) {
  return _then(_Question(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,isAnonymous: null == isAnonymous ? _self.isAnonymous : isAnonymous // ignore: cast_nullable_to_non_nullable
as bool,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,answerCount: null == answerCount ? _self.answerCount : answerCount // ignore: cast_nullable_to_non_nullable
as int,acceptedAnswerId: freezed == acceptedAnswerId ? _self.acceptedAnswerId : acceptedAnswerId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,editedAt: freezed == editedAt ? _self.editedAt : editedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,authorRole: freezed == authorRole ? _self.authorRole : authorRole // ignore: cast_nullable_to_non_nullable
as String?,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,myVote: freezed == myVote ? _self.myVote : myVote // ignore: cast_nullable_to_non_nullable
as int?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>,
  ));
}


}

// dart format on
