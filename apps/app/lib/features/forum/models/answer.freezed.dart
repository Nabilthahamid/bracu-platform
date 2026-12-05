// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'answer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Answer {

 String get id; String get questionId; String get body; int get score; bool get isAccepted; DateTime? get createdAt; DateTime? get editedAt; String? get authorName; String? get authorRole; bool get isMine; int? get myVote;
/// Create a copy of Answer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnswerCopyWith<Answer> get copyWith => _$AnswerCopyWithImpl<Answer>(this as Answer, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Answer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Answer&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.questionId, _this.questionId) || other.questionId == _this.questionId)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.isAccepted, _this.isAccepted) || other.isAccepted == _this.isAccepted)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.editedAt, _this.editedAt) || other.editedAt == _this.editedAt)&&(identical(other.authorName, _this.authorName) || other.authorName == _this.authorName)&&(identical(other.authorRole, _this.authorRole) || other.authorRole == _this.authorRole)&&(identical(other.isMine, _this.isMine) || other.isMine == _this.isMine)&&(identical(other.myVote, _this.myVote) || other.myVote == _this.myVote));
}


@override
int get hashCode {
  final _this = this as Answer;
  return Object.hash(runtimeType,_this.id,_this.questionId,_this.body,_this.score,_this.isAccepted,_this.createdAt,_this.editedAt,_this.authorName,_this.authorRole,_this.isMine,_this.myVote);
}

@override
String toString() {
  final _this = this as Answer;
  return 'Answer(id: ${_this.id}, questionId: ${_this.questionId}, body: ${_this.body}, score: ${_this.score}, isAccepted: ${_this.isAccepted}, createdAt: ${_this.createdAt}, editedAt: ${_this.editedAt}, authorName: ${_this.authorName}, authorRole: ${_this.authorRole}, isMine: ${_this.isMine}, myVote: ${_this.myVote})';
}


}

/// @nodoc
abstract mixin class $AnswerCopyWith<$Res>  {
  factory $AnswerCopyWith(Answer value, $Res Function(Answer) _then) = _$AnswerCopyWithImpl;
@useResult
$Res call({
 String id, String questionId, String body, int score, bool isAccepted, DateTime? createdAt, DateTime? editedAt, String? authorName, String? authorRole, bool isMine, int? myVote
});




}
/// @nodoc
class _$AnswerCopyWithImpl<$Res>
    implements $AnswerCopyWith<$Res> {
  _$AnswerCopyWithImpl(this._self, this._then);

  final Answer _self;
  final $Res Function(Answer) _then;

/// Create a copy of Answer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? questionId = null,Object? body = null,Object? score = null,Object? isAccepted = null,Object? createdAt = freezed,Object? editedAt = freezed,Object? authorName = freezed,Object? authorRole = freezed,Object? isMine = null,Object? myVote = freezed,}) {
  return _then(Answer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,isAccepted: null == isAccepted ? _self.isAccepted : isAccepted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,editedAt: freezed == editedAt ? _self.editedAt : editedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,authorRole: freezed == authorRole ? _self.authorRole : authorRole // ignore: cast_nullable_to_non_nullable
as String?,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,myVote: freezed == myVote ? _self.myVote : myVote // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Answer].
extension AnswerPatterns on Answer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Answer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Answer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Answer value)  $default,){
final _that = this;
switch (_that) {
case _Answer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Answer value)?  $default,){
final _that = this;
switch (_that) {
case _Answer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String questionId,  String body,  int score,  bool isAccepted,  DateTime? createdAt,  DateTime? editedAt,  String? authorName,  String? authorRole,  bool isMine,  int? myVote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Answer() when $default != null:
return $default(_that.id,_that.questionId,_that.body,_that.score,_that.isAccepted,_that.createdAt,_that.editedAt,_that.authorName,_that.authorRole,_that.isMine,_that.myVote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String questionId,  String body,  int score,  bool isAccepted,  DateTime? createdAt,  DateTime? editedAt,  String? authorName,  String? authorRole,  bool isMine,  int? myVote)  $default,) {final _that = this;
switch (_that) {
case _Answer():
return $default(_that.id,_that.questionId,_that.body,_that.score,_that.isAccepted,_that.createdAt,_that.editedAt,_that.authorName,_that.authorRole,_that.isMine,_that.myVote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String questionId,  String body,  int score,  bool isAccepted,  DateTime? createdAt,  DateTime? editedAt,  String? authorName,  String? authorRole,  bool isMine,  int? myVote)?  $default,) {final _that = this;
switch (_that) {
case _Answer() when $default != null:
return $default(_that.id,_that.questionId,_that.body,_that.score,_that.isAccepted,_that.createdAt,_that.editedAt,_that.authorName,_that.authorRole,_that.isMine,_that.myVote);case _:
  return null;

}
}

}

/// @nodoc


class _Answer implements Answer {
  const _Answer({required this.id, required this.questionId, required this.body, this.score = 0, this.isAccepted = false, this.createdAt, this.editedAt, this.authorName, this.authorRole, this.isMine = false, this.myVote});
  

@override final  String id;
@override final  String questionId;
@override final  String body;
@override@JsonKey() final  int score;
@override@JsonKey() final  bool isAccepted;
@override final  DateTime? createdAt;
@override final  DateTime? editedAt;
@override final  String? authorName;
@override final  String? authorRole;
@override@JsonKey() final  bool isMine;
@override final  int? myVote;

/// Create a copy of Answer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnswerCopyWith<_Answer> get copyWith => __$AnswerCopyWithImpl<_Answer>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Answer&&(identical(other.id, id) || other.id == id)&&(identical(other.questionId, questionId) || other.questionId == questionId)&&(identical(other.body, body) || other.body == body)&&(identical(other.score, score) || other.score == score)&&(identical(other.isAccepted, isAccepted) || other.isAccepted == isAccepted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.editedAt, editedAt) || other.editedAt == editedAt)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.authorRole, authorRole) || other.authorRole == authorRole)&&(identical(other.isMine, isMine) || other.isMine == isMine)&&(identical(other.myVote, myVote) || other.myVote == myVote));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,questionId,body,score,isAccepted,createdAt,editedAt,authorName,authorRole,isMine,myVote);
}

@override
String toString() {
    return 'Answer(id: $id, questionId: $questionId, body: $body, score: $score, isAccepted: $isAccepted, createdAt: $createdAt, editedAt: $editedAt, authorName: $authorName, authorRole: $authorRole, isMine: $isMine, myVote: $myVote)';
}


}

/// @nodoc
abstract mixin class _$AnswerCopyWith<$Res> implements $AnswerCopyWith<$Res> {
  factory _$AnswerCopyWith(_Answer value, $Res Function(_Answer) _then) = __$AnswerCopyWithImpl;
@override @useResult
$Res call({
 String id, String questionId, String body, int score, bool isAccepted, DateTime? createdAt, DateTime? editedAt, String? authorName, String? authorRole, bool isMine, int? myVote
});




}
/// @nodoc
class __$AnswerCopyWithImpl<$Res>
    implements _$AnswerCopyWith<$Res> {
  __$AnswerCopyWithImpl(this._self, this._then);

  final _Answer _self;
  final $Res Function(_Answer) _then;

/// Create a copy of Answer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? questionId = null,Object? body = null,Object? score = null,Object? isAccepted = null,Object? createdAt = freezed,Object? editedAt = freezed,Object? authorName = freezed,Object? authorRole = freezed,Object? isMine = null,Object? myVote = freezed,}) {
  return _then(_Answer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,isAccepted: null == isAccepted ? _self.isAccepted : isAccepted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,editedAt: freezed == editedAt ? _self.editedAt : editedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,authorRole: freezed == authorRole ? _self.authorRole : authorRole // ignore: cast_nullable_to_non_nullable
as String?,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,myVote: freezed == myVote ? _self.myVote : myVote // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
