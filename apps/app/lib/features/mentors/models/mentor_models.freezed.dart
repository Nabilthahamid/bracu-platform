// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mentor_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Goal {

 String get id; GoalType get type; String get text; DateTime? get targetDate;
/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalCopyWith<Goal> get copyWith => _$GoalCopyWithImpl<Goal>(this as Goal, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Goal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Goal&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.targetDate, _this.targetDate) || other.targetDate == _this.targetDate));
}


@override
int get hashCode {
  final _this = this as Goal;
  return Object.hash(runtimeType,_this.id,_this.type,_this.text,_this.targetDate);
}

@override
String toString() {
  final _this = this as Goal;
  return 'Goal(id: ${_this.id}, type: ${_this.type}, text: ${_this.text}, targetDate: ${_this.targetDate})';
}


}

/// @nodoc
abstract mixin class $GoalCopyWith<$Res>  {
  factory $GoalCopyWith(Goal value, $Res Function(Goal) _then) = _$GoalCopyWithImpl;
@useResult
$Res call({
 String id, GoalType type, String text, DateTime? targetDate
});




}
/// @nodoc
class _$GoalCopyWithImpl<$Res>
    implements $GoalCopyWith<$Res> {
  _$GoalCopyWithImpl(this._self, this._then);

  final Goal _self;
  final $Res Function(Goal) _then;

/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? text = null,Object? targetDate = freezed,}) {
  return _then(Goal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as GoalType,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,targetDate: freezed == targetDate ? _self.targetDate : targetDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Goal].
extension GoalPatterns on Goal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Goal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Goal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Goal value)  $default,){
final _that = this;
switch (_that) {
case _Goal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Goal value)?  $default,){
final _that = this;
switch (_that) {
case _Goal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  GoalType type,  String text,  DateTime? targetDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Goal() when $default != null:
return $default(_that.id,_that.type,_that.text,_that.targetDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  GoalType type,  String text,  DateTime? targetDate)  $default,) {final _that = this;
switch (_that) {
case _Goal():
return $default(_that.id,_that.type,_that.text,_that.targetDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  GoalType type,  String text,  DateTime? targetDate)?  $default,) {final _that = this;
switch (_that) {
case _Goal() when $default != null:
return $default(_that.id,_that.type,_that.text,_that.targetDate);case _:
  return null;

}
}

}

/// @nodoc


class _Goal implements Goal {
  const _Goal({required this.id, this.type = GoalType.other, required this.text, this.targetDate});
  

@override final  String id;
@override@JsonKey() final  GoalType type;
@override final  String text;
@override final  DateTime? targetDate;

/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoalCopyWith<_Goal> get copyWith => __$GoalCopyWithImpl<_Goal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Goal&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.text, text) || other.text == text)&&(identical(other.targetDate, targetDate) || other.targetDate == targetDate));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,type,text,targetDate);
}

@override
String toString() {
    return 'Goal(id: $id, type: $type, text: $text, targetDate: $targetDate)';
}


}

/// @nodoc
abstract mixin class _$GoalCopyWith<$Res> implements $GoalCopyWith<$Res> {
  factory _$GoalCopyWith(_Goal value, $Res Function(_Goal) _then) = __$GoalCopyWithImpl;
@override @useResult
$Res call({
 String id, GoalType type, String text, DateTime? targetDate
});




}
/// @nodoc
class __$GoalCopyWithImpl<$Res>
    implements _$GoalCopyWith<$Res> {
  __$GoalCopyWithImpl(this._self, this._then);

  final _Goal _self;
  final $Res Function(_Goal) _then;

/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? text = null,Object? targetDate = freezed,}) {
  return _then(_Goal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as GoalType,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,targetDate: freezed == targetDate ? _self.targetDate : targetDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$MentorSuggestion {

 String get mentorId; String get fullName; String? get headline; int? get batchYear; double get score; List<String> get reasons; String? get matchId; MatchStatus? get matchStatus;
/// Create a copy of MentorSuggestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MentorSuggestionCopyWith<MentorSuggestion> get copyWith => _$MentorSuggestionCopyWithImpl<MentorSuggestion>(this as MentorSuggestion, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MentorSuggestion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MentorSuggestion&&(identical(other.mentorId, _this.mentorId) || other.mentorId == _this.mentorId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.headline, _this.headline) || other.headline == _this.headline)&&(identical(other.batchYear, _this.batchYear) || other.batchYear == _this.batchYear)&&(identical(other.score, _this.score) || other.score == _this.score)&&const DeepCollectionEquality().equals(other.reasons, _this.reasons)&&(identical(other.matchId, _this.matchId) || other.matchId == _this.matchId)&&(identical(other.matchStatus, _this.matchStatus) || other.matchStatus == _this.matchStatus));
}


@override
int get hashCode {
  final _this = this as MentorSuggestion;
  return Object.hash(runtimeType,_this.mentorId,_this.fullName,_this.headline,_this.batchYear,_this.score,const DeepCollectionEquality().hash(_this.reasons),_this.matchId,_this.matchStatus);
}

@override
String toString() {
  final _this = this as MentorSuggestion;
  return 'MentorSuggestion(mentorId: ${_this.mentorId}, fullName: ${_this.fullName}, headline: ${_this.headline}, batchYear: ${_this.batchYear}, score: ${_this.score}, reasons: ${_this.reasons}, matchId: ${_this.matchId}, matchStatus: ${_this.matchStatus})';
}


}

/// @nodoc
abstract mixin class $MentorSuggestionCopyWith<$Res>  {
  factory $MentorSuggestionCopyWith(MentorSuggestion value, $Res Function(MentorSuggestion) _then) = _$MentorSuggestionCopyWithImpl;
@useResult
$Res call({
 String mentorId, String fullName, String? headline, int? batchYear, double score, List<String> reasons, String? matchId, MatchStatus? matchStatus
});




}
/// @nodoc
class _$MentorSuggestionCopyWithImpl<$Res>
    implements $MentorSuggestionCopyWith<$Res> {
  _$MentorSuggestionCopyWithImpl(this._self, this._then);

  final MentorSuggestion _self;
  final $Res Function(MentorSuggestion) _then;

/// Create a copy of MentorSuggestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mentorId = null,Object? fullName = null,Object? headline = freezed,Object? batchYear = freezed,Object? score = null,Object? reasons = null,Object? matchId = freezed,Object? matchStatus = freezed,}) {
  return _then(MentorSuggestion(
mentorId: null == mentorId ? _self.mentorId : mentorId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,headline: freezed == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String?,batchYear: freezed == batchYear ? _self.batchYear : batchYear // ignore: cast_nullable_to_non_nullable
as int?,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,reasons: null == reasons ? _self.reasons : reasons // ignore: cast_nullable_to_non_nullable
as List<String>,matchId: freezed == matchId ? _self.matchId : matchId // ignore: cast_nullable_to_non_nullable
as String?,matchStatus: freezed == matchStatus ? _self.matchStatus : matchStatus // ignore: cast_nullable_to_non_nullable
as MatchStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [MentorSuggestion].
extension MentorSuggestionPatterns on MentorSuggestion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MentorSuggestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MentorSuggestion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MentorSuggestion value)  $default,){
final _that = this;
switch (_that) {
case _MentorSuggestion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MentorSuggestion value)?  $default,){
final _that = this;
switch (_that) {
case _MentorSuggestion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String mentorId,  String fullName,  String? headline,  int? batchYear,  double score,  List<String> reasons,  String? matchId,  MatchStatus? matchStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MentorSuggestion() when $default != null:
return $default(_that.mentorId,_that.fullName,_that.headline,_that.batchYear,_that.score,_that.reasons,_that.matchId,_that.matchStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String mentorId,  String fullName,  String? headline,  int? batchYear,  double score,  List<String> reasons,  String? matchId,  MatchStatus? matchStatus)  $default,) {final _that = this;
switch (_that) {
case _MentorSuggestion():
return $default(_that.mentorId,_that.fullName,_that.headline,_that.batchYear,_that.score,_that.reasons,_that.matchId,_that.matchStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String mentorId,  String fullName,  String? headline,  int? batchYear,  double score,  List<String> reasons,  String? matchId,  MatchStatus? matchStatus)?  $default,) {final _that = this;
switch (_that) {
case _MentorSuggestion() when $default != null:
return $default(_that.mentorId,_that.fullName,_that.headline,_that.batchYear,_that.score,_that.reasons,_that.matchId,_that.matchStatus);case _:
  return null;

}
}

}

/// @nodoc


class _MentorSuggestion extends MentorSuggestion {
  const _MentorSuggestion({required this.mentorId, required this.fullName, this.headline, this.batchYear, this.score = 0,  List<String> reasons = const [], this.matchId, this.matchStatus}): _reasons = reasons,super._();
  

@override final  String mentorId;
@override final  String fullName;
@override final  String? headline;
@override final  int? batchYear;
@override@JsonKey() final  double score;
 final  List<String> _reasons;
@override@JsonKey() List<String> get reasons {
  if (_reasons is EqualUnmodifiableListView) return _reasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reasons);
}

@override final  String? matchId;
@override final  MatchStatus? matchStatus;

/// Create a copy of MentorSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MentorSuggestionCopyWith<_MentorSuggestion> get copyWith => __$MentorSuggestionCopyWithImpl<_MentorSuggestion>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MentorSuggestion&&(identical(other.mentorId, mentorId) || other.mentorId == mentorId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.batchYear, batchYear) || other.batchYear == batchYear)&&(identical(other.score, score) || other.score == score)&&const DeepCollectionEquality().equals(other.reasons, _reasons)&&(identical(other.matchId, matchId) || other.matchId == matchId)&&(identical(other.matchStatus, matchStatus) || other.matchStatus == matchStatus));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mentorId,fullName,headline,batchYear,score,const DeepCollectionEquality().hash(_reasons),matchId,matchStatus);
}

@override
String toString() {
    return 'MentorSuggestion(mentorId: $mentorId, fullName: $fullName, headline: $headline, batchYear: $batchYear, score: $score, reasons: $reasons, matchId: $matchId, matchStatus: $matchStatus)';
}


}

/// @nodoc
abstract mixin class _$MentorSuggestionCopyWith<$Res> implements $MentorSuggestionCopyWith<$Res> {
  factory _$MentorSuggestionCopyWith(_MentorSuggestion value, $Res Function(_MentorSuggestion) _then) = __$MentorSuggestionCopyWithImpl;
@override @useResult
$Res call({
 String mentorId, String fullName, String? headline, int? batchYear, double score, List<String> reasons, String? matchId, MatchStatus? matchStatus
});




}
/// @nodoc
class __$MentorSuggestionCopyWithImpl<$Res>
    implements _$MentorSuggestionCopyWith<$Res> {
  __$MentorSuggestionCopyWithImpl(this._self, this._then);

  final _MentorSuggestion _self;
  final $Res Function(_MentorSuggestion) _then;

/// Create a copy of MentorSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mentorId = null,Object? fullName = null,Object? headline = freezed,Object? batchYear = freezed,Object? score = null,Object? reasons = null,Object? matchId = freezed,Object? matchStatus = freezed,}) {
  return _then(_MentorSuggestion(
mentorId: null == mentorId ? _self.mentorId : mentorId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,headline: freezed == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String?,batchYear: freezed == batchYear ? _self.batchYear : batchYear // ignore: cast_nullable_to_non_nullable
as int?,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,reasons: null == reasons ? _self._reasons : reasons // ignore: cast_nullable_to_non_nullable
as List<String>,matchId: freezed == matchId ? _self.matchId : matchId // ignore: cast_nullable_to_non_nullable
as String?,matchStatus: freezed == matchStatus ? _self.matchStatus : matchStatus // ignore: cast_nullable_to_non_nullable
as MatchStatus?,
  ));
}


}

/// @nodoc
mixin _$MentorMatch {

 String get id;/// 'student' or 'mentor': what the signed-in person is in this match.
 String get myRole; String get otherId; String get otherName; String? get otherHeadline; GoalType? get goalType; String? get goalText; double get score; List<String> get reasons; String? get message; MatchStatus get status; DateTime? get createdAt; DateTime? get respondedAt;
/// Create a copy of MentorMatch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MentorMatchCopyWith<MentorMatch> get copyWith => _$MentorMatchCopyWithImpl<MentorMatch>(this as MentorMatch, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MentorMatch;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MentorMatch&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.myRole, _this.myRole) || other.myRole == _this.myRole)&&(identical(other.otherId, _this.otherId) || other.otherId == _this.otherId)&&(identical(other.otherName, _this.otherName) || other.otherName == _this.otherName)&&(identical(other.otherHeadline, _this.otherHeadline) || other.otherHeadline == _this.otherHeadline)&&(identical(other.goalType, _this.goalType) || other.goalType == _this.goalType)&&(identical(other.goalText, _this.goalText) || other.goalText == _this.goalText)&&(identical(other.score, _this.score) || other.score == _this.score)&&const DeepCollectionEquality().equals(other.reasons, _this.reasons)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.respondedAt, _this.respondedAt) || other.respondedAt == _this.respondedAt));
}


@override
int get hashCode {
  final _this = this as MentorMatch;
  return Object.hash(runtimeType,_this.id,_this.myRole,_this.otherId,_this.otherName,_this.otherHeadline,_this.goalType,_this.goalText,_this.score,const DeepCollectionEquality().hash(_this.reasons),_this.message,_this.status,_this.createdAt,_this.respondedAt);
}

@override
String toString() {
  final _this = this as MentorMatch;
  return 'MentorMatch(id: ${_this.id}, myRole: ${_this.myRole}, otherId: ${_this.otherId}, otherName: ${_this.otherName}, otherHeadline: ${_this.otherHeadline}, goalType: ${_this.goalType}, goalText: ${_this.goalText}, score: ${_this.score}, reasons: ${_this.reasons}, message: ${_this.message}, status: ${_this.status}, createdAt: ${_this.createdAt}, respondedAt: ${_this.respondedAt})';
}


}

/// @nodoc
abstract mixin class $MentorMatchCopyWith<$Res>  {
  factory $MentorMatchCopyWith(MentorMatch value, $Res Function(MentorMatch) _then) = _$MentorMatchCopyWithImpl;
@useResult
$Res call({
 String id, String myRole, String otherId, String otherName, String? otherHeadline, GoalType? goalType, String? goalText, double score, List<String> reasons, String? message, MatchStatus status, DateTime? createdAt, DateTime? respondedAt
});




}
/// @nodoc
class _$MentorMatchCopyWithImpl<$Res>
    implements $MentorMatchCopyWith<$Res> {
  _$MentorMatchCopyWithImpl(this._self, this._then);

  final MentorMatch _self;
  final $Res Function(MentorMatch) _then;

/// Create a copy of MentorMatch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? myRole = null,Object? otherId = null,Object? otherName = null,Object? otherHeadline = freezed,Object? goalType = freezed,Object? goalText = freezed,Object? score = null,Object? reasons = null,Object? message = freezed,Object? status = null,Object? createdAt = freezed,Object? respondedAt = freezed,}) {
  return _then(MentorMatch(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,myRole: null == myRole ? _self.myRole : myRole // ignore: cast_nullable_to_non_nullable
as String,otherId: null == otherId ? _self.otherId : otherId // ignore: cast_nullable_to_non_nullable
as String,otherName: null == otherName ? _self.otherName : otherName // ignore: cast_nullable_to_non_nullable
as String,otherHeadline: freezed == otherHeadline ? _self.otherHeadline : otherHeadline // ignore: cast_nullable_to_non_nullable
as String?,goalType: freezed == goalType ? _self.goalType : goalType // ignore: cast_nullable_to_non_nullable
as GoalType?,goalText: freezed == goalText ? _self.goalText : goalText // ignore: cast_nullable_to_non_nullable
as String?,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,reasons: null == reasons ? _self.reasons : reasons // ignore: cast_nullable_to_non_nullable
as List<String>,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MatchStatus,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,respondedAt: freezed == respondedAt ? _self.respondedAt : respondedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MentorMatch].
extension MentorMatchPatterns on MentorMatch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MentorMatch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MentorMatch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MentorMatch value)  $default,){
final _that = this;
switch (_that) {
case _MentorMatch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MentorMatch value)?  $default,){
final _that = this;
switch (_that) {
case _MentorMatch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String myRole,  String otherId,  String otherName,  String? otherHeadline,  GoalType? goalType,  String? goalText,  double score,  List<String> reasons,  String? message,  MatchStatus status,  DateTime? createdAt,  DateTime? respondedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MentorMatch() when $default != null:
return $default(_that.id,_that.myRole,_that.otherId,_that.otherName,_that.otherHeadline,_that.goalType,_that.goalText,_that.score,_that.reasons,_that.message,_that.status,_that.createdAt,_that.respondedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String myRole,  String otherId,  String otherName,  String? otherHeadline,  GoalType? goalType,  String? goalText,  double score,  List<String> reasons,  String? message,  MatchStatus status,  DateTime? createdAt,  DateTime? respondedAt)  $default,) {final _that = this;
switch (_that) {
case _MentorMatch():
return $default(_that.id,_that.myRole,_that.otherId,_that.otherName,_that.otherHeadline,_that.goalType,_that.goalText,_that.score,_that.reasons,_that.message,_that.status,_that.createdAt,_that.respondedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String myRole,  String otherId,  String otherName,  String? otherHeadline,  GoalType? goalType,  String? goalText,  double score,  List<String> reasons,  String? message,  MatchStatus status,  DateTime? createdAt,  DateTime? respondedAt)?  $default,) {final _that = this;
switch (_that) {
case _MentorMatch() when $default != null:
return $default(_that.id,_that.myRole,_that.otherId,_that.otherName,_that.otherHeadline,_that.goalType,_that.goalText,_that.score,_that.reasons,_that.message,_that.status,_that.createdAt,_that.respondedAt);case _:
  return null;

}
}

}

/// @nodoc


class _MentorMatch extends MentorMatch {
  const _MentorMatch({required this.id, required this.myRole, required this.otherId, required this.otherName, this.otherHeadline, this.goalType, this.goalText, this.score = 0,  List<String> reasons = const [], this.message, this.status = MatchStatus.requested, this.createdAt, this.respondedAt}): _reasons = reasons,super._();
  

@override final  String id;
/// 'student' or 'mentor': what the signed-in person is in this match.
@override final  String myRole;
@override final  String otherId;
@override final  String otherName;
@override final  String? otherHeadline;
@override final  GoalType? goalType;
@override final  String? goalText;
@override@JsonKey() final  double score;
 final  List<String> _reasons;
@override@JsonKey() List<String> get reasons {
  if (_reasons is EqualUnmodifiableListView) return _reasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reasons);
}

@override final  String? message;
@override@JsonKey() final  MatchStatus status;
@override final  DateTime? createdAt;
@override final  DateTime? respondedAt;

/// Create a copy of MentorMatch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MentorMatchCopyWith<_MentorMatch> get copyWith => __$MentorMatchCopyWithImpl<_MentorMatch>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MentorMatch&&(identical(other.id, id) || other.id == id)&&(identical(other.myRole, myRole) || other.myRole == myRole)&&(identical(other.otherId, otherId) || other.otherId == otherId)&&(identical(other.otherName, otherName) || other.otherName == otherName)&&(identical(other.otherHeadline, otherHeadline) || other.otherHeadline == otherHeadline)&&(identical(other.goalType, goalType) || other.goalType == goalType)&&(identical(other.goalText, goalText) || other.goalText == goalText)&&(identical(other.score, score) || other.score == score)&&const DeepCollectionEquality().equals(other.reasons, _reasons)&&(identical(other.message, message) || other.message == message)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.respondedAt, respondedAt) || other.respondedAt == respondedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,myRole,otherId,otherName,otherHeadline,goalType,goalText,score,const DeepCollectionEquality().hash(_reasons),message,status,createdAt,respondedAt);
}

@override
String toString() {
    return 'MentorMatch(id: $id, myRole: $myRole, otherId: $otherId, otherName: $otherName, otherHeadline: $otherHeadline, goalType: $goalType, goalText: $goalText, score: $score, reasons: $reasons, message: $message, status: $status, createdAt: $createdAt, respondedAt: $respondedAt)';
}


}

/// @nodoc
abstract mixin class _$MentorMatchCopyWith<$Res> implements $MentorMatchCopyWith<$Res> {
  factory _$MentorMatchCopyWith(_MentorMatch value, $Res Function(_MentorMatch) _then) = __$MentorMatchCopyWithImpl;
@override @useResult
$Res call({
 String id, String myRole, String otherId, String otherName, String? otherHeadline, GoalType? goalType, String? goalText, double score, List<String> reasons, String? message, MatchStatus status, DateTime? createdAt, DateTime? respondedAt
});




}
/// @nodoc
class __$MentorMatchCopyWithImpl<$Res>
    implements _$MentorMatchCopyWith<$Res> {
  __$MentorMatchCopyWithImpl(this._self, this._then);

  final _MentorMatch _self;
  final $Res Function(_MentorMatch) _then;

/// Create a copy of MentorMatch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? myRole = null,Object? otherId = null,Object? otherName = null,Object? otherHeadline = freezed,Object? goalType = freezed,Object? goalText = freezed,Object? score = null,Object? reasons = null,Object? message = freezed,Object? status = null,Object? createdAt = freezed,Object? respondedAt = freezed,}) {
  return _then(_MentorMatch(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,myRole: null == myRole ? _self.myRole : myRole // ignore: cast_nullable_to_non_nullable
as String,otherId: null == otherId ? _self.otherId : otherId // ignore: cast_nullable_to_non_nullable
as String,otherName: null == otherName ? _self.otherName : otherName // ignore: cast_nullable_to_non_nullable
as String,otherHeadline: freezed == otherHeadline ? _self.otherHeadline : otherHeadline // ignore: cast_nullable_to_non_nullable
as String?,goalType: freezed == goalType ? _self.goalType : goalType // ignore: cast_nullable_to_non_nullable
as GoalType?,goalText: freezed == goalText ? _self.goalText : goalText // ignore: cast_nullable_to_non_nullable
as String?,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,reasons: null == reasons ? _self._reasons : reasons // ignore: cast_nullable_to_non_nullable
as List<String>,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MatchStatus,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,respondedAt: freezed == respondedAt ? _self.respondedAt : respondedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$MentorSummary {

 bool get mentoring; int get maxMentees; int get accepted; int get pending;
/// Create a copy of MentorSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MentorSummaryCopyWith<MentorSummary> get copyWith => _$MentorSummaryCopyWithImpl<MentorSummary>(this as MentorSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MentorSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MentorSummary&&(identical(other.mentoring, _this.mentoring) || other.mentoring == _this.mentoring)&&(identical(other.maxMentees, _this.maxMentees) || other.maxMentees == _this.maxMentees)&&(identical(other.accepted, _this.accepted) || other.accepted == _this.accepted)&&(identical(other.pending, _this.pending) || other.pending == _this.pending));
}


@override
int get hashCode {
  final _this = this as MentorSummary;
  return Object.hash(runtimeType,_this.mentoring,_this.maxMentees,_this.accepted,_this.pending);
}

@override
String toString() {
  final _this = this as MentorSummary;
  return 'MentorSummary(mentoring: ${_this.mentoring}, maxMentees: ${_this.maxMentees}, accepted: ${_this.accepted}, pending: ${_this.pending})';
}


}

/// @nodoc
abstract mixin class $MentorSummaryCopyWith<$Res>  {
  factory $MentorSummaryCopyWith(MentorSummary value, $Res Function(MentorSummary) _then) = _$MentorSummaryCopyWithImpl;
@useResult
$Res call({
 bool mentoring, int maxMentees, int accepted, int pending
});




}
/// @nodoc
class _$MentorSummaryCopyWithImpl<$Res>
    implements $MentorSummaryCopyWith<$Res> {
  _$MentorSummaryCopyWithImpl(this._self, this._then);

  final MentorSummary _self;
  final $Res Function(MentorSummary) _then;

/// Create a copy of MentorSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mentoring = null,Object? maxMentees = null,Object? accepted = null,Object? pending = null,}) {
  return _then(MentorSummary(
mentoring: null == mentoring ? _self.mentoring : mentoring // ignore: cast_nullable_to_non_nullable
as bool,maxMentees: null == maxMentees ? _self.maxMentees : maxMentees // ignore: cast_nullable_to_non_nullable
as int,accepted: null == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as int,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MentorSummary].
extension MentorSummaryPatterns on MentorSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MentorSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MentorSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MentorSummary value)  $default,){
final _that = this;
switch (_that) {
case _MentorSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MentorSummary value)?  $default,){
final _that = this;
switch (_that) {
case _MentorSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool mentoring,  int maxMentees,  int accepted,  int pending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MentorSummary() when $default != null:
return $default(_that.mentoring,_that.maxMentees,_that.accepted,_that.pending);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool mentoring,  int maxMentees,  int accepted,  int pending)  $default,) {final _that = this;
switch (_that) {
case _MentorSummary():
return $default(_that.mentoring,_that.maxMentees,_that.accepted,_that.pending);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool mentoring,  int maxMentees,  int accepted,  int pending)?  $default,) {final _that = this;
switch (_that) {
case _MentorSummary() when $default != null:
return $default(_that.mentoring,_that.maxMentees,_that.accepted,_that.pending);case _:
  return null;

}
}

}

/// @nodoc


class _MentorSummary extends MentorSummary {
  const _MentorSummary({this.mentoring = false, this.maxMentees = 3, this.accepted = 0, this.pending = 0}): super._();
  

@override@JsonKey() final  bool mentoring;
@override@JsonKey() final  int maxMentees;
@override@JsonKey() final  int accepted;
@override@JsonKey() final  int pending;

/// Create a copy of MentorSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MentorSummaryCopyWith<_MentorSummary> get copyWith => __$MentorSummaryCopyWithImpl<_MentorSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MentorSummary&&(identical(other.mentoring, mentoring) || other.mentoring == mentoring)&&(identical(other.maxMentees, maxMentees) || other.maxMentees == maxMentees)&&(identical(other.accepted, accepted) || other.accepted == accepted)&&(identical(other.pending, pending) || other.pending == pending));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mentoring,maxMentees,accepted,pending);
}

@override
String toString() {
    return 'MentorSummary(mentoring: $mentoring, maxMentees: $maxMentees, accepted: $accepted, pending: $pending)';
}


}

/// @nodoc
abstract mixin class _$MentorSummaryCopyWith<$Res> implements $MentorSummaryCopyWith<$Res> {
  factory _$MentorSummaryCopyWith(_MentorSummary value, $Res Function(_MentorSummary) _then) = __$MentorSummaryCopyWithImpl;
@override @useResult
$Res call({
 bool mentoring, int maxMentees, int accepted, int pending
});




}
/// @nodoc
class __$MentorSummaryCopyWithImpl<$Res>
    implements _$MentorSummaryCopyWith<$Res> {
  __$MentorSummaryCopyWithImpl(this._self, this._then);

  final _MentorSummary _self;
  final $Res Function(_MentorSummary) _then;

/// Create a copy of MentorSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mentoring = null,Object? maxMentees = null,Object? accepted = null,Object? pending = null,}) {
  return _then(_MentorSummary(
mentoring: null == mentoring ? _self.mentoring : mentoring // ignore: cast_nullable_to_non_nullable
as bool,maxMentees: null == maxMentees ? _self.maxMentees : maxMentees // ignore: cast_nullable_to_non_nullable
as int,accepted: null == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as int,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$MentorsState {

 bool get loading; bool get loadingSuggestions; List<Goal> get goals; String? get selectedGoalId; List<MentorSuggestion> get suggestions; List<MentorMatch> get matches; MentorSummary? get summary; bool get asStudent; bool get asMentor; List<GoalIssue> get issues; String? get busyId; OpportunityError? get error;
/// Create a copy of MentorsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MentorsStateCopyWith<MentorsState> get copyWith => _$MentorsStateCopyWithImpl<MentorsState>(this as MentorsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MentorsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MentorsState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.loadingSuggestions, _this.loadingSuggestions) || other.loadingSuggestions == _this.loadingSuggestions)&&const DeepCollectionEquality().equals(other.goals, _this.goals)&&(identical(other.selectedGoalId, _this.selectedGoalId) || other.selectedGoalId == _this.selectedGoalId)&&const DeepCollectionEquality().equals(other.suggestions, _this.suggestions)&&const DeepCollectionEquality().equals(other.matches, _this.matches)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.asStudent, _this.asStudent) || other.asStudent == _this.asStudent)&&(identical(other.asMentor, _this.asMentor) || other.asMentor == _this.asMentor)&&const DeepCollectionEquality().equals(other.issues, _this.issues)&&(identical(other.busyId, _this.busyId) || other.busyId == _this.busyId)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as MentorsState;
  return Object.hash(runtimeType,_this.loading,_this.loadingSuggestions,const DeepCollectionEquality().hash(_this.goals),_this.selectedGoalId,const DeepCollectionEquality().hash(_this.suggestions),const DeepCollectionEquality().hash(_this.matches),_this.summary,_this.asStudent,_this.asMentor,const DeepCollectionEquality().hash(_this.issues),_this.busyId,_this.error);
}

@override
String toString() {
  final _this = this as MentorsState;
  return 'MentorsState(loading: ${_this.loading}, loadingSuggestions: ${_this.loadingSuggestions}, goals: ${_this.goals}, selectedGoalId: ${_this.selectedGoalId}, suggestions: ${_this.suggestions}, matches: ${_this.matches}, summary: ${_this.summary}, asStudent: ${_this.asStudent}, asMentor: ${_this.asMentor}, issues: ${_this.issues}, busyId: ${_this.busyId}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $MentorsStateCopyWith<$Res>  {
  factory $MentorsStateCopyWith(MentorsState value, $Res Function(MentorsState) _then) = _$MentorsStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool loadingSuggestions, List<Goal> goals, String? selectedGoalId, List<MentorSuggestion> suggestions, List<MentorMatch> matches, MentorSummary? summary, bool asStudent, bool asMentor, List<GoalIssue> issues, String? busyId, OpportunityError? error
});


$MentorSummaryCopyWith<$Res>? get summary;

}
/// @nodoc
class _$MentorsStateCopyWithImpl<$Res>
    implements $MentorsStateCopyWith<$Res> {
  _$MentorsStateCopyWithImpl(this._self, this._then);

  final MentorsState _self;
  final $Res Function(MentorsState) _then;

/// Create a copy of MentorsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? loadingSuggestions = null,Object? goals = null,Object? selectedGoalId = freezed,Object? suggestions = null,Object? matches = null,Object? summary = freezed,Object? asStudent = null,Object? asMentor = null,Object? issues = null,Object? busyId = freezed,Object? error = freezed,}) {
  return _then(MentorsState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,loadingSuggestions: null == loadingSuggestions ? _self.loadingSuggestions : loadingSuggestions // ignore: cast_nullable_to_non_nullable
as bool,goals: null == goals ? _self.goals : goals // ignore: cast_nullable_to_non_nullable
as List<Goal>,selectedGoalId: freezed == selectedGoalId ? _self.selectedGoalId : selectedGoalId // ignore: cast_nullable_to_non_nullable
as String?,suggestions: null == suggestions ? _self.suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as List<MentorSuggestion>,matches: null == matches ? _self.matches : matches // ignore: cast_nullable_to_non_nullable
as List<MentorMatch>,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as MentorSummary?,asStudent: null == asStudent ? _self.asStudent : asStudent // ignore: cast_nullable_to_non_nullable
as bool,asMentor: null == asMentor ? _self.asMentor : asMentor // ignore: cast_nullable_to_non_nullable
as bool,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as List<GoalIssue>,busyId: freezed == busyId ? _self.busyId : busyId // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}
/// Create a copy of MentorsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MentorSummaryCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $MentorSummaryCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// Adds pattern-matching-related methods to [MentorsState].
extension MentorsStatePatterns on MentorsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MentorsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MentorsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MentorsState value)  $default,){
final _that = this;
switch (_that) {
case _MentorsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MentorsState value)?  $default,){
final _that = this;
switch (_that) {
case _MentorsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool loadingSuggestions,  List<Goal> goals,  String? selectedGoalId,  List<MentorSuggestion> suggestions,  List<MentorMatch> matches,  MentorSummary? summary,  bool asStudent,  bool asMentor,  List<GoalIssue> issues,  String? busyId,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MentorsState() when $default != null:
return $default(_that.loading,_that.loadingSuggestions,_that.goals,_that.selectedGoalId,_that.suggestions,_that.matches,_that.summary,_that.asStudent,_that.asMentor,_that.issues,_that.busyId,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool loadingSuggestions,  List<Goal> goals,  String? selectedGoalId,  List<MentorSuggestion> suggestions,  List<MentorMatch> matches,  MentorSummary? summary,  bool asStudent,  bool asMentor,  List<GoalIssue> issues,  String? busyId,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _MentorsState():
return $default(_that.loading,_that.loadingSuggestions,_that.goals,_that.selectedGoalId,_that.suggestions,_that.matches,_that.summary,_that.asStudent,_that.asMentor,_that.issues,_that.busyId,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool loadingSuggestions,  List<Goal> goals,  String? selectedGoalId,  List<MentorSuggestion> suggestions,  List<MentorMatch> matches,  MentorSummary? summary,  bool asStudent,  bool asMentor,  List<GoalIssue> issues,  String? busyId,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _MentorsState() when $default != null:
return $default(_that.loading,_that.loadingSuggestions,_that.goals,_that.selectedGoalId,_that.suggestions,_that.matches,_that.summary,_that.asStudent,_that.asMentor,_that.issues,_that.busyId,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _MentorsState extends MentorsState {
  const _MentorsState({this.loading = true, this.loadingSuggestions = false,  List<Goal> goals = const [], this.selectedGoalId,  List<MentorSuggestion> suggestions = const [],  List<MentorMatch> matches = const [], this.summary, this.asStudent = false, this.asMentor = false,  List<GoalIssue> issues = const [], this.busyId, this.error}): _goals = goals,_suggestions = suggestions,_matches = matches,_issues = issues,super._();
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool loadingSuggestions;
 final  List<Goal> _goals;
@override@JsonKey() List<Goal> get goals {
  if (_goals is EqualUnmodifiableListView) return _goals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_goals);
}

@override final  String? selectedGoalId;
 final  List<MentorSuggestion> _suggestions;
@override@JsonKey() List<MentorSuggestion> get suggestions {
  if (_suggestions is EqualUnmodifiableListView) return _suggestions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_suggestions);
}

 final  List<MentorMatch> _matches;
@override@JsonKey() List<MentorMatch> get matches {
  if (_matches is EqualUnmodifiableListView) return _matches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_matches);
}

@override final  MentorSummary? summary;
@override@JsonKey() final  bool asStudent;
@override@JsonKey() final  bool asMentor;
 final  List<GoalIssue> _issues;
@override@JsonKey() List<GoalIssue> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}

@override final  String? busyId;
@override final  OpportunityError? error;

/// Create a copy of MentorsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MentorsStateCopyWith<_MentorsState> get copyWith => __$MentorsStateCopyWithImpl<_MentorsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MentorsState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.loadingSuggestions, loadingSuggestions) || other.loadingSuggestions == loadingSuggestions)&&const DeepCollectionEquality().equals(other.goals, _goals)&&(identical(other.selectedGoalId, selectedGoalId) || other.selectedGoalId == selectedGoalId)&&const DeepCollectionEquality().equals(other.suggestions, _suggestions)&&const DeepCollectionEquality().equals(other.matches, _matches)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.asStudent, asStudent) || other.asStudent == asStudent)&&(identical(other.asMentor, asMentor) || other.asMentor == asMentor)&&const DeepCollectionEquality().equals(other.issues, _issues)&&(identical(other.busyId, busyId) || other.busyId == busyId)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,loadingSuggestions,const DeepCollectionEquality().hash(_goals),selectedGoalId,const DeepCollectionEquality().hash(_suggestions),const DeepCollectionEquality().hash(_matches),summary,asStudent,asMentor,const DeepCollectionEquality().hash(_issues),busyId,error);
}

@override
String toString() {
    return 'MentorsState(loading: $loading, loadingSuggestions: $loadingSuggestions, goals: $goals, selectedGoalId: $selectedGoalId, suggestions: $suggestions, matches: $matches, summary: $summary, asStudent: $asStudent, asMentor: $asMentor, issues: $issues, busyId: $busyId, error: $error)';
}


}

/// @nodoc
abstract mixin class _$MentorsStateCopyWith<$Res> implements $MentorsStateCopyWith<$Res> {
  factory _$MentorsStateCopyWith(_MentorsState value, $Res Function(_MentorsState) _then) = __$MentorsStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool loadingSuggestions, List<Goal> goals, String? selectedGoalId, List<MentorSuggestion> suggestions, List<MentorMatch> matches, MentorSummary? summary, bool asStudent, bool asMentor, List<GoalIssue> issues, String? busyId, OpportunityError? error
});


@override $MentorSummaryCopyWith<$Res>? get summary;

}
/// @nodoc
class __$MentorsStateCopyWithImpl<$Res>
    implements _$MentorsStateCopyWith<$Res> {
  __$MentorsStateCopyWithImpl(this._self, this._then);

  final _MentorsState _self;
  final $Res Function(_MentorsState) _then;

/// Create a copy of MentorsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? loadingSuggestions = null,Object? goals = null,Object? selectedGoalId = freezed,Object? suggestions = null,Object? matches = null,Object? summary = freezed,Object? asStudent = null,Object? asMentor = null,Object? issues = null,Object? busyId = freezed,Object? error = freezed,}) {
  return _then(_MentorsState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,loadingSuggestions: null == loadingSuggestions ? _self.loadingSuggestions : loadingSuggestions // ignore: cast_nullable_to_non_nullable
as bool,goals: null == goals ? _self._goals : goals // ignore: cast_nullable_to_non_nullable
as List<Goal>,selectedGoalId: freezed == selectedGoalId ? _self.selectedGoalId : selectedGoalId // ignore: cast_nullable_to_non_nullable
as String?,suggestions: null == suggestions ? _self._suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as List<MentorSuggestion>,matches: null == matches ? _self._matches : matches // ignore: cast_nullable_to_non_nullable
as List<MentorMatch>,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as MentorSummary?,asStudent: null == asStudent ? _self.asStudent : asStudent // ignore: cast_nullable_to_non_nullable
as bool,asMentor: null == asMentor ? _self.asMentor : asMentor // ignore: cast_nullable_to_non_nullable
as bool,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<GoalIssue>,busyId: freezed == busyId ? _self.busyId : busyId // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

/// Create a copy of MentorsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MentorSummaryCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $MentorSummaryCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

// dart format on
