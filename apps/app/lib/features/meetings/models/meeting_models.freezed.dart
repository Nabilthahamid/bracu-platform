// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meeting_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MeetingOffer {

 String get id; bool get mine; DateTime get startsAt; int get durationMin; String? get note; String get status;
/// Create a copy of MeetingOffer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeetingOfferCopyWith<MeetingOffer> get copyWith => _$MeetingOfferCopyWithImpl<MeetingOffer>(this as MeetingOffer, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MeetingOffer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeetingOffer&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.mine, _this.mine) || other.mine == _this.mine)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.durationMin, _this.durationMin) || other.durationMin == _this.durationMin)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.status, _this.status) || other.status == _this.status));
}


@override
int get hashCode {
  final _this = this as MeetingOffer;
  return Object.hash(runtimeType,_this.id,_this.mine,_this.startsAt,_this.durationMin,_this.note,_this.status);
}

@override
String toString() {
  final _this = this as MeetingOffer;
  return 'MeetingOffer(id: ${_this.id}, mine: ${_this.mine}, startsAt: ${_this.startsAt}, durationMin: ${_this.durationMin}, note: ${_this.note}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $MeetingOfferCopyWith<$Res>  {
  factory $MeetingOfferCopyWith(MeetingOffer value, $Res Function(MeetingOffer) _then) = _$MeetingOfferCopyWithImpl;
@useResult
$Res call({
 String id, bool mine, DateTime startsAt, int durationMin, String? note, String status
});




}
/// @nodoc
class _$MeetingOfferCopyWithImpl<$Res>
    implements $MeetingOfferCopyWith<$Res> {
  _$MeetingOfferCopyWithImpl(this._self, this._then);

  final MeetingOffer _self;
  final $Res Function(MeetingOffer) _then;

/// Create a copy of MeetingOffer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? mine = null,Object? startsAt = null,Object? durationMin = null,Object? note = freezed,Object? status = null,}) {
  return _then(MeetingOffer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,mine: null == mine ? _self.mine : mine // ignore: cast_nullable_to_non_nullable
as bool,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,durationMin: null == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MeetingOffer].
extension MeetingOfferPatterns on MeetingOffer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeetingOffer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeetingOffer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeetingOffer value)  $default,){
final _that = this;
switch (_that) {
case _MeetingOffer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeetingOffer value)?  $default,){
final _that = this;
switch (_that) {
case _MeetingOffer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  bool mine,  DateTime startsAt,  int durationMin,  String? note,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeetingOffer() when $default != null:
return $default(_that.id,_that.mine,_that.startsAt,_that.durationMin,_that.note,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  bool mine,  DateTime startsAt,  int durationMin,  String? note,  String status)  $default,) {final _that = this;
switch (_that) {
case _MeetingOffer():
return $default(_that.id,_that.mine,_that.startsAt,_that.durationMin,_that.note,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  bool mine,  DateTime startsAt,  int durationMin,  String? note,  String status)?  $default,) {final _that = this;
switch (_that) {
case _MeetingOffer() when $default != null:
return $default(_that.id,_that.mine,_that.startsAt,_that.durationMin,_that.note,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _MeetingOffer implements MeetingOffer {
  const _MeetingOffer({required this.id, this.mine = false, required this.startsAt, this.durationMin = 30, this.note, this.status = 'pending'});
  

@override final  String id;
@override@JsonKey() final  bool mine;
@override final  DateTime startsAt;
@override@JsonKey() final  int durationMin;
@override final  String? note;
@override@JsonKey() final  String status;

/// Create a copy of MeetingOffer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeetingOfferCopyWith<_MeetingOffer> get copyWith => __$MeetingOfferCopyWithImpl<_MeetingOffer>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeetingOffer&&(identical(other.id, id) || other.id == id)&&(identical(other.mine, mine) || other.mine == mine)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.durationMin, durationMin) || other.durationMin == durationMin)&&(identical(other.note, note) || other.note == note)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,mine,startsAt,durationMin,note,status);
}

@override
String toString() {
    return 'MeetingOffer(id: $id, mine: $mine, startsAt: $startsAt, durationMin: $durationMin, note: $note, status: $status)';
}


}

/// @nodoc
abstract mixin class _$MeetingOfferCopyWith<$Res> implements $MeetingOfferCopyWith<$Res> {
  factory _$MeetingOfferCopyWith(_MeetingOffer value, $Res Function(_MeetingOffer) _then) = __$MeetingOfferCopyWithImpl;
@override @useResult
$Res call({
 String id, bool mine, DateTime startsAt, int durationMin, String? note, String status
});




}
/// @nodoc
class __$MeetingOfferCopyWithImpl<$Res>
    implements _$MeetingOfferCopyWith<$Res> {
  __$MeetingOfferCopyWithImpl(this._self, this._then);

  final _MeetingOffer _self;
  final $Res Function(_MeetingOffer) _then;

/// Create a copy of MeetingOffer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? mine = null,Object? startsAt = null,Object? durationMin = null,Object? note = freezed,Object? status = null,}) {
  return _then(_MeetingOffer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,mine: null == mine ? _self.mine : mine // ignore: cast_nullable_to_non_nullable
as bool,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,durationMin: null == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$Meeting {

 String get id;/// 'student' or 'alumni': what the signed-in person is in this meeting.
 String get myRole; String get otherId; String get otherName; MeetingKind get kind; String get topic; String? get message; MeetingStatus get status; DateTime? get scheduledAt; int? get durationMin; String? get scheduledNote; DateTime? get createdAt; List<MeetingOffer> get offers;
/// Create a copy of Meeting
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeetingCopyWith<Meeting> get copyWith => _$MeetingCopyWithImpl<Meeting>(this as Meeting, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Meeting;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Meeting&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.myRole, _this.myRole) || other.myRole == _this.myRole)&&(identical(other.otherId, _this.otherId) || other.otherId == _this.otherId)&&(identical(other.otherName, _this.otherName) || other.otherName == _this.otherName)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.topic, _this.topic) || other.topic == _this.topic)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt)&&(identical(other.durationMin, _this.durationMin) || other.durationMin == _this.durationMin)&&(identical(other.scheduledNote, _this.scheduledNote) || other.scheduledNote == _this.scheduledNote)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&const DeepCollectionEquality().equals(other.offers, _this.offers));
}


@override
int get hashCode {
  final _this = this as Meeting;
  return Object.hash(runtimeType,_this.id,_this.myRole,_this.otherId,_this.otherName,_this.kind,_this.topic,_this.message,_this.status,_this.scheduledAt,_this.durationMin,_this.scheduledNote,_this.createdAt,const DeepCollectionEquality().hash(_this.offers));
}

@override
String toString() {
  final _this = this as Meeting;
  return 'Meeting(id: ${_this.id}, myRole: ${_this.myRole}, otherId: ${_this.otherId}, otherName: ${_this.otherName}, kind: ${_this.kind}, topic: ${_this.topic}, message: ${_this.message}, status: ${_this.status}, scheduledAt: ${_this.scheduledAt}, durationMin: ${_this.durationMin}, scheduledNote: ${_this.scheduledNote}, createdAt: ${_this.createdAt}, offers: ${_this.offers})';
}


}

/// @nodoc
abstract mixin class $MeetingCopyWith<$Res>  {
  factory $MeetingCopyWith(Meeting value, $Res Function(Meeting) _then) = _$MeetingCopyWithImpl;
@useResult
$Res call({
 String id, String myRole, String otherId, String otherName, MeetingKind kind, String topic, String? message, MeetingStatus status, DateTime? scheduledAt, int? durationMin, String? scheduledNote, DateTime? createdAt, List<MeetingOffer> offers
});




}
/// @nodoc
class _$MeetingCopyWithImpl<$Res>
    implements $MeetingCopyWith<$Res> {
  _$MeetingCopyWithImpl(this._self, this._then);

  final Meeting _self;
  final $Res Function(Meeting) _then;

/// Create a copy of Meeting
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? myRole = null,Object? otherId = null,Object? otherName = null,Object? kind = null,Object? topic = null,Object? message = freezed,Object? status = null,Object? scheduledAt = freezed,Object? durationMin = freezed,Object? scheduledNote = freezed,Object? createdAt = freezed,Object? offers = null,}) {
  return _then(Meeting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,myRole: null == myRole ? _self.myRole : myRole // ignore: cast_nullable_to_non_nullable
as String,otherId: null == otherId ? _self.otherId : otherId // ignore: cast_nullable_to_non_nullable
as String,otherName: null == otherName ? _self.otherName : otherName // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MeetingKind,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MeetingStatus,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,durationMin: freezed == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int?,scheduledNote: freezed == scheduledNote ? _self.scheduledNote : scheduledNote // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,offers: null == offers ? _self.offers : offers // ignore: cast_nullable_to_non_nullable
as List<MeetingOffer>,
  ));
}

}


/// Adds pattern-matching-related methods to [Meeting].
extension MeetingPatterns on Meeting {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Meeting value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Meeting() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Meeting value)  $default,){
final _that = this;
switch (_that) {
case _Meeting():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Meeting value)?  $default,){
final _that = this;
switch (_that) {
case _Meeting() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String myRole,  String otherId,  String otherName,  MeetingKind kind,  String topic,  String? message,  MeetingStatus status,  DateTime? scheduledAt,  int? durationMin,  String? scheduledNote,  DateTime? createdAt,  List<MeetingOffer> offers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Meeting() when $default != null:
return $default(_that.id,_that.myRole,_that.otherId,_that.otherName,_that.kind,_that.topic,_that.message,_that.status,_that.scheduledAt,_that.durationMin,_that.scheduledNote,_that.createdAt,_that.offers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String myRole,  String otherId,  String otherName,  MeetingKind kind,  String topic,  String? message,  MeetingStatus status,  DateTime? scheduledAt,  int? durationMin,  String? scheduledNote,  DateTime? createdAt,  List<MeetingOffer> offers)  $default,) {final _that = this;
switch (_that) {
case _Meeting():
return $default(_that.id,_that.myRole,_that.otherId,_that.otherName,_that.kind,_that.topic,_that.message,_that.status,_that.scheduledAt,_that.durationMin,_that.scheduledNote,_that.createdAt,_that.offers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String myRole,  String otherId,  String otherName,  MeetingKind kind,  String topic,  String? message,  MeetingStatus status,  DateTime? scheduledAt,  int? durationMin,  String? scheduledNote,  DateTime? createdAt,  List<MeetingOffer> offers)?  $default,) {final _that = this;
switch (_that) {
case _Meeting() when $default != null:
return $default(_that.id,_that.myRole,_that.otherId,_that.otherName,_that.kind,_that.topic,_that.message,_that.status,_that.scheduledAt,_that.durationMin,_that.scheduledNote,_that.createdAt,_that.offers);case _:
  return null;

}
}

}

/// @nodoc


class _Meeting extends Meeting {
  const _Meeting({required this.id, required this.myRole, required this.otherId, required this.otherName, this.kind = MeetingKind.other, required this.topic, this.message, this.status = MeetingStatus.requested, this.scheduledAt, this.durationMin, this.scheduledNote, this.createdAt,  List<MeetingOffer> offers = const []}): _offers = offers,super._();
  

@override final  String id;
/// 'student' or 'alumni': what the signed-in person is in this meeting.
@override final  String myRole;
@override final  String otherId;
@override final  String otherName;
@override@JsonKey() final  MeetingKind kind;
@override final  String topic;
@override final  String? message;
@override@JsonKey() final  MeetingStatus status;
@override final  DateTime? scheduledAt;
@override final  int? durationMin;
@override final  String? scheduledNote;
@override final  DateTime? createdAt;
 final  List<MeetingOffer> _offers;
@override@JsonKey() List<MeetingOffer> get offers {
  if (_offers is EqualUnmodifiableListView) return _offers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_offers);
}


/// Create a copy of Meeting
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeetingCopyWith<_Meeting> get copyWith => __$MeetingCopyWithImpl<_Meeting>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Meeting&&(identical(other.id, id) || other.id == id)&&(identical(other.myRole, myRole) || other.myRole == myRole)&&(identical(other.otherId, otherId) || other.otherId == otherId)&&(identical(other.otherName, otherName) || other.otherName == otherName)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.message, message) || other.message == message)&&(identical(other.status, status) || other.status == status)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.durationMin, durationMin) || other.durationMin == durationMin)&&(identical(other.scheduledNote, scheduledNote) || other.scheduledNote == scheduledNote)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.offers, _offers));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,myRole,otherId,otherName,kind,topic,message,status,scheduledAt,durationMin,scheduledNote,createdAt,const DeepCollectionEquality().hash(_offers));
}

@override
String toString() {
    return 'Meeting(id: $id, myRole: $myRole, otherId: $otherId, otherName: $otherName, kind: $kind, topic: $topic, message: $message, status: $status, scheduledAt: $scheduledAt, durationMin: $durationMin, scheduledNote: $scheduledNote, createdAt: $createdAt, offers: $offers)';
}


}

/// @nodoc
abstract mixin class _$MeetingCopyWith<$Res> implements $MeetingCopyWith<$Res> {
  factory _$MeetingCopyWith(_Meeting value, $Res Function(_Meeting) _then) = __$MeetingCopyWithImpl;
@override @useResult
$Res call({
 String id, String myRole, String otherId, String otherName, MeetingKind kind, String topic, String? message, MeetingStatus status, DateTime? scheduledAt, int? durationMin, String? scheduledNote, DateTime? createdAt, List<MeetingOffer> offers
});




}
/// @nodoc
class __$MeetingCopyWithImpl<$Res>
    implements _$MeetingCopyWith<$Res> {
  __$MeetingCopyWithImpl(this._self, this._then);

  final _Meeting _self;
  final $Res Function(_Meeting) _then;

/// Create a copy of Meeting
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? myRole = null,Object? otherId = null,Object? otherName = null,Object? kind = null,Object? topic = null,Object? message = freezed,Object? status = null,Object? scheduledAt = freezed,Object? durationMin = freezed,Object? scheduledNote = freezed,Object? createdAt = freezed,Object? offers = null,}) {
  return _then(_Meeting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,myRole: null == myRole ? _self.myRole : myRole // ignore: cast_nullable_to_non_nullable
as String,otherId: null == otherId ? _self.otherId : otherId // ignore: cast_nullable_to_non_nullable
as String,otherName: null == otherName ? _self.otherName : otherName // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MeetingKind,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MeetingStatus,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,durationMin: freezed == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int?,scheduledNote: freezed == scheduledNote ? _self.scheduledNote : scheduledNote // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,offers: null == offers ? _self._offers : offers // ignore: cast_nullable_to_non_nullable
as List<MeetingOffer>,
  ));
}


}

/// @nodoc
mixin _$MeetingCandidate {

 String get userId; String get fullName; String? get headline; List<String> get topics;
/// Create a copy of MeetingCandidate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeetingCandidateCopyWith<MeetingCandidate> get copyWith => _$MeetingCandidateCopyWithImpl<MeetingCandidate>(this as MeetingCandidate, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MeetingCandidate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeetingCandidate&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.headline, _this.headline) || other.headline == _this.headline)&&const DeepCollectionEquality().equals(other.topics, _this.topics));
}


@override
int get hashCode {
  final _this = this as MeetingCandidate;
  return Object.hash(runtimeType,_this.userId,_this.fullName,_this.headline,const DeepCollectionEquality().hash(_this.topics));
}

@override
String toString() {
  final _this = this as MeetingCandidate;
  return 'MeetingCandidate(userId: ${_this.userId}, fullName: ${_this.fullName}, headline: ${_this.headline}, topics: ${_this.topics})';
}


}

/// @nodoc
abstract mixin class $MeetingCandidateCopyWith<$Res>  {
  factory $MeetingCandidateCopyWith(MeetingCandidate value, $Res Function(MeetingCandidate) _then) = _$MeetingCandidateCopyWithImpl;
@useResult
$Res call({
 String userId, String fullName, String? headline, List<String> topics
});




}
/// @nodoc
class _$MeetingCandidateCopyWithImpl<$Res>
    implements $MeetingCandidateCopyWith<$Res> {
  _$MeetingCandidateCopyWithImpl(this._self, this._then);

  final MeetingCandidate _self;
  final $Res Function(MeetingCandidate) _then;

/// Create a copy of MeetingCandidate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? fullName = null,Object? headline = freezed,Object? topics = null,}) {
  return _then(MeetingCandidate(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,headline: freezed == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String?,topics: null == topics ? _self.topics : topics // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MeetingCandidate].
extension MeetingCandidatePatterns on MeetingCandidate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeetingCandidate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeetingCandidate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeetingCandidate value)  $default,){
final _that = this;
switch (_that) {
case _MeetingCandidate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeetingCandidate value)?  $default,){
final _that = this;
switch (_that) {
case _MeetingCandidate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String fullName,  String? headline,  List<String> topics)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeetingCandidate() when $default != null:
return $default(_that.userId,_that.fullName,_that.headline,_that.topics);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String fullName,  String? headline,  List<String> topics)  $default,) {final _that = this;
switch (_that) {
case _MeetingCandidate():
return $default(_that.userId,_that.fullName,_that.headline,_that.topics);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String fullName,  String? headline,  List<String> topics)?  $default,) {final _that = this;
switch (_that) {
case _MeetingCandidate() when $default != null:
return $default(_that.userId,_that.fullName,_that.headline,_that.topics);case _:
  return null;

}
}

}

/// @nodoc


class _MeetingCandidate implements MeetingCandidate {
  const _MeetingCandidate({required this.userId, required this.fullName, this.headline,  List<String> topics = const []}): _topics = topics;
  

@override final  String userId;
@override final  String fullName;
@override final  String? headline;
 final  List<String> _topics;
@override@JsonKey() List<String> get topics {
  if (_topics is EqualUnmodifiableListView) return _topics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topics);
}


/// Create a copy of MeetingCandidate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeetingCandidateCopyWith<_MeetingCandidate> get copyWith => __$MeetingCandidateCopyWithImpl<_MeetingCandidate>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeetingCandidate&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.headline, headline) || other.headline == headline)&&const DeepCollectionEquality().equals(other.topics, _topics));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userId,fullName,headline,const DeepCollectionEquality().hash(_topics));
}

@override
String toString() {
    return 'MeetingCandidate(userId: $userId, fullName: $fullName, headline: $headline, topics: $topics)';
}


}

/// @nodoc
abstract mixin class _$MeetingCandidateCopyWith<$Res> implements $MeetingCandidateCopyWith<$Res> {
  factory _$MeetingCandidateCopyWith(_MeetingCandidate value, $Res Function(_MeetingCandidate) _then) = __$MeetingCandidateCopyWithImpl;
@override @useResult
$Res call({
 String userId, String fullName, String? headline, List<String> topics
});




}
/// @nodoc
class __$MeetingCandidateCopyWithImpl<$Res>
    implements _$MeetingCandidateCopyWith<$Res> {
  __$MeetingCandidateCopyWithImpl(this._self, this._then);

  final _MeetingCandidate _self;
  final $Res Function(_MeetingCandidate) _then;

/// Create a copy of MeetingCandidate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? fullName = null,Object? headline = freezed,Object? topics = null,}) {
  return _then(_MeetingCandidate(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,headline: freezed == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String?,topics: null == topics ? _self._topics : topics // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$TimeOffer {

 DateTime get startsAt; int get durationMin; String get note;
/// Create a copy of TimeOffer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimeOfferCopyWith<TimeOffer> get copyWith => _$TimeOfferCopyWithImpl<TimeOffer>(this as TimeOffer, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TimeOffer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimeOffer&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.durationMin, _this.durationMin) || other.durationMin == _this.durationMin)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as TimeOffer;
  return Object.hash(runtimeType,_this.startsAt,_this.durationMin,_this.note);
}

@override
String toString() {
  final _this = this as TimeOffer;
  return 'TimeOffer(startsAt: ${_this.startsAt}, durationMin: ${_this.durationMin}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $TimeOfferCopyWith<$Res>  {
  factory $TimeOfferCopyWith(TimeOffer value, $Res Function(TimeOffer) _then) = _$TimeOfferCopyWithImpl;
@useResult
$Res call({
 DateTime startsAt, int durationMin, String note
});




}
/// @nodoc
class _$TimeOfferCopyWithImpl<$Res>
    implements $TimeOfferCopyWith<$Res> {
  _$TimeOfferCopyWithImpl(this._self, this._then);

  final TimeOffer _self;
  final $Res Function(TimeOffer) _then;

/// Create a copy of TimeOffer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startsAt = null,Object? durationMin = null,Object? note = null,}) {
  return _then(TimeOffer(
startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,durationMin: null == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TimeOffer].
extension TimeOfferPatterns on TimeOffer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimeOffer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimeOffer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimeOffer value)  $default,){
final _that = this;
switch (_that) {
case _TimeOffer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimeOffer value)?  $default,){
final _that = this;
switch (_that) {
case _TimeOffer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime startsAt,  int durationMin,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimeOffer() when $default != null:
return $default(_that.startsAt,_that.durationMin,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime startsAt,  int durationMin,  String note)  $default,) {final _that = this;
switch (_that) {
case _TimeOffer():
return $default(_that.startsAt,_that.durationMin,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime startsAt,  int durationMin,  String note)?  $default,) {final _that = this;
switch (_that) {
case _TimeOffer() when $default != null:
return $default(_that.startsAt,_that.durationMin,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _TimeOffer implements TimeOffer {
  const _TimeOffer({required this.startsAt, this.durationMin = 30, this.note = ''});
  

@override final  DateTime startsAt;
@override@JsonKey() final  int durationMin;
@override@JsonKey() final  String note;

/// Create a copy of TimeOffer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimeOfferCopyWith<_TimeOffer> get copyWith => __$TimeOfferCopyWithImpl<_TimeOffer>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimeOffer&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.durationMin, durationMin) || other.durationMin == durationMin)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,startsAt,durationMin,note);
}

@override
String toString() {
    return 'TimeOffer(startsAt: $startsAt, durationMin: $durationMin, note: $note)';
}


}

/// @nodoc
abstract mixin class _$TimeOfferCopyWith<$Res> implements $TimeOfferCopyWith<$Res> {
  factory _$TimeOfferCopyWith(_TimeOffer value, $Res Function(_TimeOffer) _then) = __$TimeOfferCopyWithImpl;
@override @useResult
$Res call({
 DateTime startsAt, int durationMin, String note
});




}
/// @nodoc
class __$TimeOfferCopyWithImpl<$Res>
    implements _$TimeOfferCopyWith<$Res> {
  __$TimeOfferCopyWithImpl(this._self, this._then);

  final _TimeOffer _self;
  final $Res Function(_TimeOffer) _then;

/// Create a copy of TimeOffer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startsAt = null,Object? durationMin = null,Object? note = null,}) {
  return _then(_TimeOffer(
startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,durationMin: null == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$MeetingDraft {

 String? get alumniId; MeetingKind get kind; String get topic; String get message; List<TimeOffer> get times;
/// Create a copy of MeetingDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeetingDraftCopyWith<MeetingDraft> get copyWith => _$MeetingDraftCopyWithImpl<MeetingDraft>(this as MeetingDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MeetingDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeetingDraft&&(identical(other.alumniId, _this.alumniId) || other.alumniId == _this.alumniId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.topic, _this.topic) || other.topic == _this.topic)&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.times, _this.times));
}


@override
int get hashCode {
  final _this = this as MeetingDraft;
  return Object.hash(runtimeType,_this.alumniId,_this.kind,_this.topic,_this.message,const DeepCollectionEquality().hash(_this.times));
}

@override
String toString() {
  final _this = this as MeetingDraft;
  return 'MeetingDraft(alumniId: ${_this.alumniId}, kind: ${_this.kind}, topic: ${_this.topic}, message: ${_this.message}, times: ${_this.times})';
}


}

/// @nodoc
abstract mixin class $MeetingDraftCopyWith<$Res>  {
  factory $MeetingDraftCopyWith(MeetingDraft value, $Res Function(MeetingDraft) _then) = _$MeetingDraftCopyWithImpl;
@useResult
$Res call({
 String? alumniId, MeetingKind kind, String topic, String message, List<TimeOffer> times
});




}
/// @nodoc
class _$MeetingDraftCopyWithImpl<$Res>
    implements $MeetingDraftCopyWith<$Res> {
  _$MeetingDraftCopyWithImpl(this._self, this._then);

  final MeetingDraft _self;
  final $Res Function(MeetingDraft) _then;

/// Create a copy of MeetingDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? alumniId = freezed,Object? kind = null,Object? topic = null,Object? message = null,Object? times = null,}) {
  return _then(MeetingDraft(
alumniId: freezed == alumniId ? _self.alumniId : alumniId // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MeetingKind,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,times: null == times ? _self.times : times // ignore: cast_nullable_to_non_nullable
as List<TimeOffer>,
  ));
}

}


/// Adds pattern-matching-related methods to [MeetingDraft].
extension MeetingDraftPatterns on MeetingDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeetingDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeetingDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeetingDraft value)  $default,){
final _that = this;
switch (_that) {
case _MeetingDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeetingDraft value)?  $default,){
final _that = this;
switch (_that) {
case _MeetingDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? alumniId,  MeetingKind kind,  String topic,  String message,  List<TimeOffer> times)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeetingDraft() when $default != null:
return $default(_that.alumniId,_that.kind,_that.topic,_that.message,_that.times);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? alumniId,  MeetingKind kind,  String topic,  String message,  List<TimeOffer> times)  $default,) {final _that = this;
switch (_that) {
case _MeetingDraft():
return $default(_that.alumniId,_that.kind,_that.topic,_that.message,_that.times);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? alumniId,  MeetingKind kind,  String topic,  String message,  List<TimeOffer> times)?  $default,) {final _that = this;
switch (_that) {
case _MeetingDraft() when $default != null:
return $default(_that.alumniId,_that.kind,_that.topic,_that.message,_that.times);case _:
  return null;

}
}

}

/// @nodoc


class _MeetingDraft implements MeetingDraft {
  const _MeetingDraft({this.alumniId, this.kind = MeetingKind.officeHour, this.topic = '', this.message = '',  List<TimeOffer> times = const []}): _times = times;
  

@override final  String? alumniId;
@override@JsonKey() final  MeetingKind kind;
@override@JsonKey() final  String topic;
@override@JsonKey() final  String message;
 final  List<TimeOffer> _times;
@override@JsonKey() List<TimeOffer> get times {
  if (_times is EqualUnmodifiableListView) return _times;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_times);
}


/// Create a copy of MeetingDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeetingDraftCopyWith<_MeetingDraft> get copyWith => __$MeetingDraftCopyWithImpl<_MeetingDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeetingDraft&&(identical(other.alumniId, alumniId) || other.alumniId == alumniId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.times, _times));
}


@override
int get hashCode {
    return Object.hash(runtimeType,alumniId,kind,topic,message,const DeepCollectionEquality().hash(_times));
}

@override
String toString() {
    return 'MeetingDraft(alumniId: $alumniId, kind: $kind, topic: $topic, message: $message, times: $times)';
}


}

/// @nodoc
abstract mixin class _$MeetingDraftCopyWith<$Res> implements $MeetingDraftCopyWith<$Res> {
  factory _$MeetingDraftCopyWith(_MeetingDraft value, $Res Function(_MeetingDraft) _then) = __$MeetingDraftCopyWithImpl;
@override @useResult
$Res call({
 String? alumniId, MeetingKind kind, String topic, String message, List<TimeOffer> times
});




}
/// @nodoc
class __$MeetingDraftCopyWithImpl<$Res>
    implements _$MeetingDraftCopyWith<$Res> {
  __$MeetingDraftCopyWithImpl(this._self, this._then);

  final _MeetingDraft _self;
  final $Res Function(_MeetingDraft) _then;

/// Create a copy of MeetingDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? alumniId = freezed,Object? kind = null,Object? topic = null,Object? message = null,Object? times = null,}) {
  return _then(_MeetingDraft(
alumniId: freezed == alumniId ? _self.alumniId : alumniId // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MeetingKind,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,times: null == times ? _self._times : times // ignore: cast_nullable_to_non_nullable
as List<TimeOffer>,
  ));
}


}

/// @nodoc
mixin _$MeetingListState {

 bool get loading; List<Meeting> get items; String? get busyId; bool get emailReminders; OpportunityError? get error;
/// Create a copy of MeetingListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeetingListStateCopyWith<MeetingListState> get copyWith => _$MeetingListStateCopyWithImpl<MeetingListState>(this as MeetingListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MeetingListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeetingListState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.busyId, _this.busyId) || other.busyId == _this.busyId)&&(identical(other.emailReminders, _this.emailReminders) || other.emailReminders == _this.emailReminders)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as MeetingListState;
  return Object.hash(runtimeType,_this.loading,const DeepCollectionEquality().hash(_this.items),_this.busyId,_this.emailReminders,_this.error);
}

@override
String toString() {
  final _this = this as MeetingListState;
  return 'MeetingListState(loading: ${_this.loading}, items: ${_this.items}, busyId: ${_this.busyId}, emailReminders: ${_this.emailReminders}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $MeetingListStateCopyWith<$Res>  {
  factory $MeetingListStateCopyWith(MeetingListState value, $Res Function(MeetingListState) _then) = _$MeetingListStateCopyWithImpl;
@useResult
$Res call({
 bool loading, List<Meeting> items, String? busyId, bool emailReminders, OpportunityError? error
});




}
/// @nodoc
class _$MeetingListStateCopyWithImpl<$Res>
    implements $MeetingListStateCopyWith<$Res> {
  _$MeetingListStateCopyWithImpl(this._self, this._then);

  final MeetingListState _self;
  final $Res Function(MeetingListState) _then;

/// Create a copy of MeetingListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? items = null,Object? busyId = freezed,Object? emailReminders = null,Object? error = freezed,}) {
  return _then(MeetingListState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Meeting>,busyId: freezed == busyId ? _self.busyId : busyId // ignore: cast_nullable_to_non_nullable
as String?,emailReminders: null == emailReminders ? _self.emailReminders : emailReminders // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

}


/// Adds pattern-matching-related methods to [MeetingListState].
extension MeetingListStatePatterns on MeetingListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeetingListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeetingListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeetingListState value)  $default,){
final _that = this;
switch (_that) {
case _MeetingListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeetingListState value)?  $default,){
final _that = this;
switch (_that) {
case _MeetingListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  List<Meeting> items,  String? busyId,  bool emailReminders,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeetingListState() when $default != null:
return $default(_that.loading,_that.items,_that.busyId,_that.emailReminders,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  List<Meeting> items,  String? busyId,  bool emailReminders,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _MeetingListState():
return $default(_that.loading,_that.items,_that.busyId,_that.emailReminders,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  List<Meeting> items,  String? busyId,  bool emailReminders,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _MeetingListState() when $default != null:
return $default(_that.loading,_that.items,_that.busyId,_that.emailReminders,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _MeetingListState implements MeetingListState {
  const _MeetingListState({this.loading = true,  List<Meeting> items = const [], this.busyId, this.emailReminders = true, this.error}): _items = items;
  

@override@JsonKey() final  bool loading;
 final  List<Meeting> _items;
@override@JsonKey() List<Meeting> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String? busyId;
@override@JsonKey() final  bool emailReminders;
@override final  OpportunityError? error;

/// Create a copy of MeetingListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeetingListStateCopyWith<_MeetingListState> get copyWith => __$MeetingListStateCopyWithImpl<_MeetingListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeetingListState&&(identical(other.loading, loading) || other.loading == loading)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.busyId, busyId) || other.busyId == busyId)&&(identical(other.emailReminders, emailReminders) || other.emailReminders == emailReminders)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,const DeepCollectionEquality().hash(_items),busyId,emailReminders,error);
}

@override
String toString() {
    return 'MeetingListState(loading: $loading, items: $items, busyId: $busyId, emailReminders: $emailReminders, error: $error)';
}


}

/// @nodoc
abstract mixin class _$MeetingListStateCopyWith<$Res> implements $MeetingListStateCopyWith<$Res> {
  factory _$MeetingListStateCopyWith(_MeetingListState value, $Res Function(_MeetingListState) _then) = __$MeetingListStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, List<Meeting> items, String? busyId, bool emailReminders, OpportunityError? error
});




}
/// @nodoc
class __$MeetingListStateCopyWithImpl<$Res>
    implements _$MeetingListStateCopyWith<$Res> {
  __$MeetingListStateCopyWithImpl(this._self, this._then);

  final _MeetingListState _self;
  final $Res Function(_MeetingListState) _then;

/// Create a copy of MeetingListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? items = null,Object? busyId = freezed,Object? emailReminders = null,Object? error = freezed,}) {
  return _then(_MeetingListState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Meeting>,busyId: freezed == busyId ? _self.busyId : busyId // ignore: cast_nullable_to_non_nullable
as String?,emailReminders: null == emailReminders ? _self.emailReminders : emailReminders // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}


}

/// @nodoc
mixin _$MeetingRequestState {

 bool get loading; bool get submitting; bool get submitted; List<MeetingCandidate> get candidates; MeetingDraft get draft; List<MeetingIssue> get issues; OpportunityError? get error;
/// Create a copy of MeetingRequestState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeetingRequestStateCopyWith<MeetingRequestState> get copyWith => _$MeetingRequestStateCopyWithImpl<MeetingRequestState>(this as MeetingRequestState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MeetingRequestState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeetingRequestState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.submitting, _this.submitting) || other.submitting == _this.submitting)&&(identical(other.submitted, _this.submitted) || other.submitted == _this.submitted)&&const DeepCollectionEquality().equals(other.candidates, _this.candidates)&&(identical(other.draft, _this.draft) || other.draft == _this.draft)&&const DeepCollectionEquality().equals(other.issues, _this.issues)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as MeetingRequestState;
  return Object.hash(runtimeType,_this.loading,_this.submitting,_this.submitted,const DeepCollectionEquality().hash(_this.candidates),_this.draft,const DeepCollectionEquality().hash(_this.issues),_this.error);
}

@override
String toString() {
  final _this = this as MeetingRequestState;
  return 'MeetingRequestState(loading: ${_this.loading}, submitting: ${_this.submitting}, submitted: ${_this.submitted}, candidates: ${_this.candidates}, draft: ${_this.draft}, issues: ${_this.issues}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $MeetingRequestStateCopyWith<$Res>  {
  factory $MeetingRequestStateCopyWith(MeetingRequestState value, $Res Function(MeetingRequestState) _then) = _$MeetingRequestStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool submitting, bool submitted, List<MeetingCandidate> candidates, MeetingDraft draft, List<MeetingIssue> issues, OpportunityError? error
});


$MeetingDraftCopyWith<$Res> get draft;

}
/// @nodoc
class _$MeetingRequestStateCopyWithImpl<$Res>
    implements $MeetingRequestStateCopyWith<$Res> {
  _$MeetingRequestStateCopyWithImpl(this._self, this._then);

  final MeetingRequestState _self;
  final $Res Function(MeetingRequestState) _then;

/// Create a copy of MeetingRequestState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? submitting = null,Object? submitted = null,Object? candidates = null,Object? draft = null,Object? issues = null,Object? error = freezed,}) {
  return _then(MeetingRequestState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as bool,candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<MeetingCandidate>,draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as MeetingDraft,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as List<MeetingIssue>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}
/// Create a copy of MeetingRequestState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeetingDraftCopyWith<$Res> get draft {
  
  return $MeetingDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}


/// Adds pattern-matching-related methods to [MeetingRequestState].
extension MeetingRequestStatePatterns on MeetingRequestState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeetingRequestState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeetingRequestState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeetingRequestState value)  $default,){
final _that = this;
switch (_that) {
case _MeetingRequestState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeetingRequestState value)?  $default,){
final _that = this;
switch (_that) {
case _MeetingRequestState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool submitting,  bool submitted,  List<MeetingCandidate> candidates,  MeetingDraft draft,  List<MeetingIssue> issues,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeetingRequestState() when $default != null:
return $default(_that.loading,_that.submitting,_that.submitted,_that.candidates,_that.draft,_that.issues,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool submitting,  bool submitted,  List<MeetingCandidate> candidates,  MeetingDraft draft,  List<MeetingIssue> issues,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _MeetingRequestState():
return $default(_that.loading,_that.submitting,_that.submitted,_that.candidates,_that.draft,_that.issues,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool submitting,  bool submitted,  List<MeetingCandidate> candidates,  MeetingDraft draft,  List<MeetingIssue> issues,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _MeetingRequestState() when $default != null:
return $default(_that.loading,_that.submitting,_that.submitted,_that.candidates,_that.draft,_that.issues,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _MeetingRequestState implements MeetingRequestState {
  const _MeetingRequestState({this.loading = true, this.submitting = false, this.submitted = false,  List<MeetingCandidate> candidates = const [], this.draft = const MeetingDraft(),  List<MeetingIssue> issues = const [], this.error}): _candidates = candidates,_issues = issues;
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool submitting;
@override@JsonKey() final  bool submitted;
 final  List<MeetingCandidate> _candidates;
@override@JsonKey() List<MeetingCandidate> get candidates {
  if (_candidates is EqualUnmodifiableListView) return _candidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_candidates);
}

@override@JsonKey() final  MeetingDraft draft;
 final  List<MeetingIssue> _issues;
@override@JsonKey() List<MeetingIssue> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}

@override final  OpportunityError? error;

/// Create a copy of MeetingRequestState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeetingRequestStateCopyWith<_MeetingRequestState> get copyWith => __$MeetingRequestStateCopyWithImpl<_MeetingRequestState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeetingRequestState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.submitting, submitting) || other.submitting == submitting)&&(identical(other.submitted, submitted) || other.submitted == submitted)&&const DeepCollectionEquality().equals(other.candidates, _candidates)&&(identical(other.draft, draft) || other.draft == draft)&&const DeepCollectionEquality().equals(other.issues, _issues)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,submitting,submitted,const DeepCollectionEquality().hash(_candidates),draft,const DeepCollectionEquality().hash(_issues),error);
}

@override
String toString() {
    return 'MeetingRequestState(loading: $loading, submitting: $submitting, submitted: $submitted, candidates: $candidates, draft: $draft, issues: $issues, error: $error)';
}


}

/// @nodoc
abstract mixin class _$MeetingRequestStateCopyWith<$Res> implements $MeetingRequestStateCopyWith<$Res> {
  factory _$MeetingRequestStateCopyWith(_MeetingRequestState value, $Res Function(_MeetingRequestState) _then) = __$MeetingRequestStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool submitting, bool submitted, List<MeetingCandidate> candidates, MeetingDraft draft, List<MeetingIssue> issues, OpportunityError? error
});


@override $MeetingDraftCopyWith<$Res> get draft;

}
/// @nodoc
class __$MeetingRequestStateCopyWithImpl<$Res>
    implements _$MeetingRequestStateCopyWith<$Res> {
  __$MeetingRequestStateCopyWithImpl(this._self, this._then);

  final _MeetingRequestState _self;
  final $Res Function(_MeetingRequestState) _then;

/// Create a copy of MeetingRequestState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? submitting = null,Object? submitted = null,Object? candidates = null,Object? draft = null,Object? issues = null,Object? error = freezed,}) {
  return _then(_MeetingRequestState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as bool,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<MeetingCandidate>,draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as MeetingDraft,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<MeetingIssue>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

/// Create a copy of MeetingRequestState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeetingDraftCopyWith<$Res> get draft {
  
  return $MeetingDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

// dart format on
