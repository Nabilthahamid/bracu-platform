// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EventItem {

 String get id; String get title; String? get description; DateTime get startsAt; DateTime get endsAt; String? get venue; String? get city; String? get onlineUrl; int? get capacity; int get going; bool get amGoing; bool get cancelled;
/// Create a copy of EventItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventItemCopyWith<EventItem> get copyWith => _$EventItemCopyWithImpl<EventItem>(this as EventItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EventItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.venue, _this.venue) || other.venue == _this.venue)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.onlineUrl, _this.onlineUrl) || other.onlineUrl == _this.onlineUrl)&&(identical(other.capacity, _this.capacity) || other.capacity == _this.capacity)&&(identical(other.going, _this.going) || other.going == _this.going)&&(identical(other.amGoing, _this.amGoing) || other.amGoing == _this.amGoing)&&(identical(other.cancelled, _this.cancelled) || other.cancelled == _this.cancelled));
}


@override
int get hashCode {
  final _this = this as EventItem;
  return Object.hash(runtimeType,_this.id,_this.title,_this.description,_this.startsAt,_this.endsAt,_this.venue,_this.city,_this.onlineUrl,_this.capacity,_this.going,_this.amGoing,_this.cancelled);
}

@override
String toString() {
  final _this = this as EventItem;
  return 'EventItem(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, venue: ${_this.venue}, city: ${_this.city}, onlineUrl: ${_this.onlineUrl}, capacity: ${_this.capacity}, going: ${_this.going}, amGoing: ${_this.amGoing}, cancelled: ${_this.cancelled})';
}


}

/// @nodoc
abstract mixin class $EventItemCopyWith<$Res>  {
  factory $EventItemCopyWith(EventItem value, $Res Function(EventItem) _then) = _$EventItemCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? description, DateTime startsAt, DateTime endsAt, String? venue, String? city, String? onlineUrl, int? capacity, int going, bool amGoing, bool cancelled
});




}
/// @nodoc
class _$EventItemCopyWithImpl<$Res>
    implements $EventItemCopyWith<$Res> {
  _$EventItemCopyWithImpl(this._self, this._then);

  final EventItem _self;
  final $Res Function(EventItem) _then;

/// Create a copy of EventItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? startsAt = null,Object? endsAt = null,Object? venue = freezed,Object? city = freezed,Object? onlineUrl = freezed,Object? capacity = freezed,Object? going = null,Object? amGoing = null,Object? cancelled = null,}) {
  return _then(EventItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,venue: freezed == venue ? _self.venue : venue // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,onlineUrl: freezed == onlineUrl ? _self.onlineUrl : onlineUrl // ignore: cast_nullable_to_non_nullable
as String?,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,going: null == going ? _self.going : going // ignore: cast_nullable_to_non_nullable
as int,amGoing: null == amGoing ? _self.amGoing : amGoing // ignore: cast_nullable_to_non_nullable
as bool,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EventItem].
extension EventItemPatterns on EventItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventItem value)  $default,){
final _that = this;
switch (_that) {
case _EventItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventItem value)?  $default,){
final _that = this;
switch (_that) {
case _EventItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? description,  DateTime startsAt,  DateTime endsAt,  String? venue,  String? city,  String? onlineUrl,  int? capacity,  int going,  bool amGoing,  bool cancelled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventItem() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.startsAt,_that.endsAt,_that.venue,_that.city,_that.onlineUrl,_that.capacity,_that.going,_that.amGoing,_that.cancelled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? description,  DateTime startsAt,  DateTime endsAt,  String? venue,  String? city,  String? onlineUrl,  int? capacity,  int going,  bool amGoing,  bool cancelled)  $default,) {final _that = this;
switch (_that) {
case _EventItem():
return $default(_that.id,_that.title,_that.description,_that.startsAt,_that.endsAt,_that.venue,_that.city,_that.onlineUrl,_that.capacity,_that.going,_that.amGoing,_that.cancelled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? description,  DateTime startsAt,  DateTime endsAt,  String? venue,  String? city,  String? onlineUrl,  int? capacity,  int going,  bool amGoing,  bool cancelled)?  $default,) {final _that = this;
switch (_that) {
case _EventItem() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.startsAt,_that.endsAt,_that.venue,_that.city,_that.onlineUrl,_that.capacity,_that.going,_that.amGoing,_that.cancelled);case _:
  return null;

}
}

}

/// @nodoc


class _EventItem extends EventItem {
  const _EventItem({required this.id, required this.title, this.description, required this.startsAt, required this.endsAt, this.venue, this.city, this.onlineUrl, this.capacity, this.going = 0, this.amGoing = false, this.cancelled = false}): super._();
  

@override final  String id;
@override final  String title;
@override final  String? description;
@override final  DateTime startsAt;
@override final  DateTime endsAt;
@override final  String? venue;
@override final  String? city;
@override final  String? onlineUrl;
@override final  int? capacity;
@override@JsonKey() final  int going;
@override@JsonKey() final  bool amGoing;
@override@JsonKey() final  bool cancelled;

/// Create a copy of EventItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventItemCopyWith<_EventItem> get copyWith => __$EventItemCopyWithImpl<_EventItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventItem&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.venue, venue) || other.venue == venue)&&(identical(other.city, city) || other.city == city)&&(identical(other.onlineUrl, onlineUrl) || other.onlineUrl == onlineUrl)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.going, going) || other.going == going)&&(identical(other.amGoing, amGoing) || other.amGoing == amGoing)&&(identical(other.cancelled, cancelled) || other.cancelled == cancelled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,description,startsAt,endsAt,venue,city,onlineUrl,capacity,going,amGoing,cancelled);
}

@override
String toString() {
    return 'EventItem(id: $id, title: $title, description: $description, startsAt: $startsAt, endsAt: $endsAt, venue: $venue, city: $city, onlineUrl: $onlineUrl, capacity: $capacity, going: $going, amGoing: $amGoing, cancelled: $cancelled)';
}


}

/// @nodoc
abstract mixin class _$EventItemCopyWith<$Res> implements $EventItemCopyWith<$Res> {
  factory _$EventItemCopyWith(_EventItem value, $Res Function(_EventItem) _then) = __$EventItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? description, DateTime startsAt, DateTime endsAt, String? venue, String? city, String? onlineUrl, int? capacity, int going, bool amGoing, bool cancelled
});




}
/// @nodoc
class __$EventItemCopyWithImpl<$Res>
    implements _$EventItemCopyWith<$Res> {
  __$EventItemCopyWithImpl(this._self, this._then);

  final _EventItem _self;
  final $Res Function(_EventItem) _then;

/// Create a copy of EventItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? startsAt = null,Object? endsAt = null,Object? venue = freezed,Object? city = freezed,Object? onlineUrl = freezed,Object? capacity = freezed,Object? going = null,Object? amGoing = null,Object? cancelled = null,}) {
  return _then(_EventItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,venue: freezed == venue ? _self.venue : venue // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,onlineUrl: freezed == onlineUrl ? _self.onlineUrl : onlineUrl // ignore: cast_nullable_to_non_nullable
as String?,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,going: null == going ? _self.going : going // ignore: cast_nullable_to_non_nullable
as int,amGoing: null == amGoing ? _self.amGoing : amGoing // ignore: cast_nullable_to_non_nullable
as bool,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$EventDraft {

 String get title; String get description; String get venue; String get city; String get url; int? get capacity; DateTime? get startsAt; DateTime? get endsAt;
/// Create a copy of EventDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventDraftCopyWith<EventDraft> get copyWith => _$EventDraftCopyWithImpl<EventDraft>(this as EventDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EventDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventDraft&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.venue, _this.venue) || other.venue == _this.venue)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.capacity, _this.capacity) || other.capacity == _this.capacity)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt));
}


@override
int get hashCode {
  final _this = this as EventDraft;
  return Object.hash(runtimeType,_this.title,_this.description,_this.venue,_this.city,_this.url,_this.capacity,_this.startsAt,_this.endsAt);
}

@override
String toString() {
  final _this = this as EventDraft;
  return 'EventDraft(title: ${_this.title}, description: ${_this.description}, venue: ${_this.venue}, city: ${_this.city}, url: ${_this.url}, capacity: ${_this.capacity}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt})';
}


}

/// @nodoc
abstract mixin class $EventDraftCopyWith<$Res>  {
  factory $EventDraftCopyWith(EventDraft value, $Res Function(EventDraft) _then) = _$EventDraftCopyWithImpl;
@useResult
$Res call({
 String title, String description, String venue, String city, String url, int? capacity, DateTime? startsAt, DateTime? endsAt
});




}
/// @nodoc
class _$EventDraftCopyWithImpl<$Res>
    implements $EventDraftCopyWith<$Res> {
  _$EventDraftCopyWithImpl(this._self, this._then);

  final EventDraft _self;
  final $Res Function(EventDraft) _then;

/// Create a copy of EventDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? description = null,Object? venue = null,Object? city = null,Object? url = null,Object? capacity = freezed,Object? startsAt = freezed,Object? endsAt = freezed,}) {
  return _then(EventDraft(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,venue: null == venue ? _self.venue : venue // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [EventDraft].
extension EventDraftPatterns on EventDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventDraft value)  $default,){
final _that = this;
switch (_that) {
case _EventDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventDraft value)?  $default,){
final _that = this;
switch (_that) {
case _EventDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String description,  String venue,  String city,  String url,  int? capacity,  DateTime? startsAt,  DateTime? endsAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventDraft() when $default != null:
return $default(_that.title,_that.description,_that.venue,_that.city,_that.url,_that.capacity,_that.startsAt,_that.endsAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String description,  String venue,  String city,  String url,  int? capacity,  DateTime? startsAt,  DateTime? endsAt)  $default,) {final _that = this;
switch (_that) {
case _EventDraft():
return $default(_that.title,_that.description,_that.venue,_that.city,_that.url,_that.capacity,_that.startsAt,_that.endsAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String description,  String venue,  String city,  String url,  int? capacity,  DateTime? startsAt,  DateTime? endsAt)?  $default,) {final _that = this;
switch (_that) {
case _EventDraft() when $default != null:
return $default(_that.title,_that.description,_that.venue,_that.city,_that.url,_that.capacity,_that.startsAt,_that.endsAt);case _:
  return null;

}
}

}

/// @nodoc


class _EventDraft implements EventDraft {
  const _EventDraft({this.title = '', this.description = '', this.venue = '', this.city = '', this.url = '', this.capacity, this.startsAt, this.endsAt});
  

@override@JsonKey() final  String title;
@override@JsonKey() final  String description;
@override@JsonKey() final  String venue;
@override@JsonKey() final  String city;
@override@JsonKey() final  String url;
@override final  int? capacity;
@override final  DateTime? startsAt;
@override final  DateTime? endsAt;

/// Create a copy of EventDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventDraftCopyWith<_EventDraft> get copyWith => __$EventDraftCopyWithImpl<_EventDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventDraft&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.venue, venue) || other.venue == venue)&&(identical(other.city, city) || other.city == city)&&(identical(other.url, url) || other.url == url)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,description,venue,city,url,capacity,startsAt,endsAt);
}

@override
String toString() {
    return 'EventDraft(title: $title, description: $description, venue: $venue, city: $city, url: $url, capacity: $capacity, startsAt: $startsAt, endsAt: $endsAt)';
}


}

/// @nodoc
abstract mixin class _$EventDraftCopyWith<$Res> implements $EventDraftCopyWith<$Res> {
  factory _$EventDraftCopyWith(_EventDraft value, $Res Function(_EventDraft) _then) = __$EventDraftCopyWithImpl;
@override @useResult
$Res call({
 String title, String description, String venue, String city, String url, int? capacity, DateTime? startsAt, DateTime? endsAt
});




}
/// @nodoc
class __$EventDraftCopyWithImpl<$Res>
    implements _$EventDraftCopyWith<$Res> {
  __$EventDraftCopyWithImpl(this._self, this._then);

  final _EventDraft _self;
  final $Res Function(_EventDraft) _then;

/// Create a copy of EventDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? description = null,Object? venue = null,Object? city = null,Object? url = null,Object? capacity = freezed,Object? startsAt = freezed,Object? endsAt = freezed,}) {
  return _then(_EventDraft(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,venue: null == venue ? _self.venue : venue // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$Announcement {

 String get id; String get title; String get body; DateTime? get createdAt; DateTime? get expiresAt; String? get authorName;
/// Create a copy of Announcement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnnouncementCopyWith<Announcement> get copyWith => _$AnnouncementCopyWithImpl<Announcement>(this as Announcement, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Announcement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Announcement&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.authorName, _this.authorName) || other.authorName == _this.authorName));
}


@override
int get hashCode {
  final _this = this as Announcement;
  return Object.hash(runtimeType,_this.id,_this.title,_this.body,_this.createdAt,_this.expiresAt,_this.authorName);
}

@override
String toString() {
  final _this = this as Announcement;
  return 'Announcement(id: ${_this.id}, title: ${_this.title}, body: ${_this.body}, createdAt: ${_this.createdAt}, expiresAt: ${_this.expiresAt}, authorName: ${_this.authorName})';
}


}

/// @nodoc
abstract mixin class $AnnouncementCopyWith<$Res>  {
  factory $AnnouncementCopyWith(Announcement value, $Res Function(Announcement) _then) = _$AnnouncementCopyWithImpl;
@useResult
$Res call({
 String id, String title, String body, DateTime? createdAt, DateTime? expiresAt, String? authorName
});




}
/// @nodoc
class _$AnnouncementCopyWithImpl<$Res>
    implements $AnnouncementCopyWith<$Res> {
  _$AnnouncementCopyWithImpl(this._self, this._then);

  final Announcement _self;
  final $Res Function(Announcement) _then;

/// Create a copy of Announcement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? body = null,Object? createdAt = freezed,Object? expiresAt = freezed,Object? authorName = freezed,}) {
  return _then(Announcement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Announcement].
extension AnnouncementPatterns on Announcement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Announcement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Announcement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Announcement value)  $default,){
final _that = this;
switch (_that) {
case _Announcement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Announcement value)?  $default,){
final _that = this;
switch (_that) {
case _Announcement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String body,  DateTime? createdAt,  DateTime? expiresAt,  String? authorName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Announcement() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.createdAt,_that.expiresAt,_that.authorName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String body,  DateTime? createdAt,  DateTime? expiresAt,  String? authorName)  $default,) {final _that = this;
switch (_that) {
case _Announcement():
return $default(_that.id,_that.title,_that.body,_that.createdAt,_that.expiresAt,_that.authorName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String body,  DateTime? createdAt,  DateTime? expiresAt,  String? authorName)?  $default,) {final _that = this;
switch (_that) {
case _Announcement() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.createdAt,_that.expiresAt,_that.authorName);case _:
  return null;

}
}

}

/// @nodoc


class _Announcement implements Announcement {
  const _Announcement({required this.id, required this.title, required this.body, this.createdAt, this.expiresAt, this.authorName});
  

@override final  String id;
@override final  String title;
@override final  String body;
@override final  DateTime? createdAt;
@override final  DateTime? expiresAt;
@override final  String? authorName;

/// Create a copy of Announcement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnnouncementCopyWith<_Announcement> get copyWith => __$AnnouncementCopyWithImpl<_Announcement>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Announcement&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.authorName, authorName) || other.authorName == authorName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,body,createdAt,expiresAt,authorName);
}

@override
String toString() {
    return 'Announcement(id: $id, title: $title, body: $body, createdAt: $createdAt, expiresAt: $expiresAt, authorName: $authorName)';
}


}

/// @nodoc
abstract mixin class _$AnnouncementCopyWith<$Res> implements $AnnouncementCopyWith<$Res> {
  factory _$AnnouncementCopyWith(_Announcement value, $Res Function(_Announcement) _then) = __$AnnouncementCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String body, DateTime? createdAt, DateTime? expiresAt, String? authorName
});




}
/// @nodoc
class __$AnnouncementCopyWithImpl<$Res>
    implements _$AnnouncementCopyWith<$Res> {
  __$AnnouncementCopyWithImpl(this._self, this._then);

  final _Announcement _self;
  final $Res Function(_Announcement) _then;

/// Create a copy of Announcement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? body = null,Object? createdAt = freezed,Object? expiresAt = freezed,Object? authorName = freezed,}) {
  return _then(_Announcement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ImpactSummary {

 int get days; int get activeMembers; int get newMembers; int get verifiedPlacements; int get verifiedPlacementsPeriod; int get openOpportunities; int get referralsPeriod; Map<String, int> get referralsByStatus; int get questionsPeriod; int get upcomingEvents; int get rsvpsPeriod;
/// Create a copy of ImpactSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImpactSummaryCopyWith<ImpactSummary> get copyWith => _$ImpactSummaryCopyWithImpl<ImpactSummary>(this as ImpactSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImpactSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImpactSummary&&(identical(other.days, _this.days) || other.days == _this.days)&&(identical(other.activeMembers, _this.activeMembers) || other.activeMembers == _this.activeMembers)&&(identical(other.newMembers, _this.newMembers) || other.newMembers == _this.newMembers)&&(identical(other.verifiedPlacements, _this.verifiedPlacements) || other.verifiedPlacements == _this.verifiedPlacements)&&(identical(other.verifiedPlacementsPeriod, _this.verifiedPlacementsPeriod) || other.verifiedPlacementsPeriod == _this.verifiedPlacementsPeriod)&&(identical(other.openOpportunities, _this.openOpportunities) || other.openOpportunities == _this.openOpportunities)&&(identical(other.referralsPeriod, _this.referralsPeriod) || other.referralsPeriod == _this.referralsPeriod)&&const DeepCollectionEquality().equals(other.referralsByStatus, _this.referralsByStatus)&&(identical(other.questionsPeriod, _this.questionsPeriod) || other.questionsPeriod == _this.questionsPeriod)&&(identical(other.upcomingEvents, _this.upcomingEvents) || other.upcomingEvents == _this.upcomingEvents)&&(identical(other.rsvpsPeriod, _this.rsvpsPeriod) || other.rsvpsPeriod == _this.rsvpsPeriod));
}


@override
int get hashCode {
  final _this = this as ImpactSummary;
  return Object.hash(runtimeType,_this.days,_this.activeMembers,_this.newMembers,_this.verifiedPlacements,_this.verifiedPlacementsPeriod,_this.openOpportunities,_this.referralsPeriod,const DeepCollectionEquality().hash(_this.referralsByStatus),_this.questionsPeriod,_this.upcomingEvents,_this.rsvpsPeriod);
}

@override
String toString() {
  final _this = this as ImpactSummary;
  return 'ImpactSummary(days: ${_this.days}, activeMembers: ${_this.activeMembers}, newMembers: ${_this.newMembers}, verifiedPlacements: ${_this.verifiedPlacements}, verifiedPlacementsPeriod: ${_this.verifiedPlacementsPeriod}, openOpportunities: ${_this.openOpportunities}, referralsPeriod: ${_this.referralsPeriod}, referralsByStatus: ${_this.referralsByStatus}, questionsPeriod: ${_this.questionsPeriod}, upcomingEvents: ${_this.upcomingEvents}, rsvpsPeriod: ${_this.rsvpsPeriod})';
}


}

/// @nodoc
abstract mixin class $ImpactSummaryCopyWith<$Res>  {
  factory $ImpactSummaryCopyWith(ImpactSummary value, $Res Function(ImpactSummary) _then) = _$ImpactSummaryCopyWithImpl;
@useResult
$Res call({
 int days, int activeMembers, int newMembers, int verifiedPlacements, int verifiedPlacementsPeriod, int openOpportunities, int referralsPeriod, Map<String, int> referralsByStatus, int questionsPeriod, int upcomingEvents, int rsvpsPeriod
});




}
/// @nodoc
class _$ImpactSummaryCopyWithImpl<$Res>
    implements $ImpactSummaryCopyWith<$Res> {
  _$ImpactSummaryCopyWithImpl(this._self, this._then);

  final ImpactSummary _self;
  final $Res Function(ImpactSummary) _then;

/// Create a copy of ImpactSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,Object? activeMembers = null,Object? newMembers = null,Object? verifiedPlacements = null,Object? verifiedPlacementsPeriod = null,Object? openOpportunities = null,Object? referralsPeriod = null,Object? referralsByStatus = null,Object? questionsPeriod = null,Object? upcomingEvents = null,Object? rsvpsPeriod = null,}) {
  return _then(ImpactSummary(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,activeMembers: null == activeMembers ? _self.activeMembers : activeMembers // ignore: cast_nullable_to_non_nullable
as int,newMembers: null == newMembers ? _self.newMembers : newMembers // ignore: cast_nullable_to_non_nullable
as int,verifiedPlacements: null == verifiedPlacements ? _self.verifiedPlacements : verifiedPlacements // ignore: cast_nullable_to_non_nullable
as int,verifiedPlacementsPeriod: null == verifiedPlacementsPeriod ? _self.verifiedPlacementsPeriod : verifiedPlacementsPeriod // ignore: cast_nullable_to_non_nullable
as int,openOpportunities: null == openOpportunities ? _self.openOpportunities : openOpportunities // ignore: cast_nullable_to_non_nullable
as int,referralsPeriod: null == referralsPeriod ? _self.referralsPeriod : referralsPeriod // ignore: cast_nullable_to_non_nullable
as int,referralsByStatus: null == referralsByStatus ? _self.referralsByStatus : referralsByStatus // ignore: cast_nullable_to_non_nullable
as Map<String, int>,questionsPeriod: null == questionsPeriod ? _self.questionsPeriod : questionsPeriod // ignore: cast_nullable_to_non_nullable
as int,upcomingEvents: null == upcomingEvents ? _self.upcomingEvents : upcomingEvents // ignore: cast_nullable_to_non_nullable
as int,rsvpsPeriod: null == rsvpsPeriod ? _self.rsvpsPeriod : rsvpsPeriod // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ImpactSummary].
extension ImpactSummaryPatterns on ImpactSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImpactSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImpactSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImpactSummary value)  $default,){
final _that = this;
switch (_that) {
case _ImpactSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImpactSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ImpactSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int days,  int activeMembers,  int newMembers,  int verifiedPlacements,  int verifiedPlacementsPeriod,  int openOpportunities,  int referralsPeriod,  Map<String, int> referralsByStatus,  int questionsPeriod,  int upcomingEvents,  int rsvpsPeriod)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImpactSummary() when $default != null:
return $default(_that.days,_that.activeMembers,_that.newMembers,_that.verifiedPlacements,_that.verifiedPlacementsPeriod,_that.openOpportunities,_that.referralsPeriod,_that.referralsByStatus,_that.questionsPeriod,_that.upcomingEvents,_that.rsvpsPeriod);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int days,  int activeMembers,  int newMembers,  int verifiedPlacements,  int verifiedPlacementsPeriod,  int openOpportunities,  int referralsPeriod,  Map<String, int> referralsByStatus,  int questionsPeriod,  int upcomingEvents,  int rsvpsPeriod)  $default,) {final _that = this;
switch (_that) {
case _ImpactSummary():
return $default(_that.days,_that.activeMembers,_that.newMembers,_that.verifiedPlacements,_that.verifiedPlacementsPeriod,_that.openOpportunities,_that.referralsPeriod,_that.referralsByStatus,_that.questionsPeriod,_that.upcomingEvents,_that.rsvpsPeriod);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int days,  int activeMembers,  int newMembers,  int verifiedPlacements,  int verifiedPlacementsPeriod,  int openOpportunities,  int referralsPeriod,  Map<String, int> referralsByStatus,  int questionsPeriod,  int upcomingEvents,  int rsvpsPeriod)?  $default,) {final _that = this;
switch (_that) {
case _ImpactSummary() when $default != null:
return $default(_that.days,_that.activeMembers,_that.newMembers,_that.verifiedPlacements,_that.verifiedPlacementsPeriod,_that.openOpportunities,_that.referralsPeriod,_that.referralsByStatus,_that.questionsPeriod,_that.upcomingEvents,_that.rsvpsPeriod);case _:
  return null;

}
}

}

/// @nodoc


class _ImpactSummary implements ImpactSummary {
  const _ImpactSummary({this.days = 30, this.activeMembers = 0, this.newMembers = 0, this.verifiedPlacements = 0, this.verifiedPlacementsPeriod = 0, this.openOpportunities = 0, this.referralsPeriod = 0,  Map<String, int> referralsByStatus = const {}, this.questionsPeriod = 0, this.upcomingEvents = 0, this.rsvpsPeriod = 0}): _referralsByStatus = referralsByStatus;
  

@override@JsonKey() final  int days;
@override@JsonKey() final  int activeMembers;
@override@JsonKey() final  int newMembers;
@override@JsonKey() final  int verifiedPlacements;
@override@JsonKey() final  int verifiedPlacementsPeriod;
@override@JsonKey() final  int openOpportunities;
@override@JsonKey() final  int referralsPeriod;
 final  Map<String, int> _referralsByStatus;
@override@JsonKey() Map<String, int> get referralsByStatus {
  if (_referralsByStatus is EqualUnmodifiableMapView) return _referralsByStatus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_referralsByStatus);
}

@override@JsonKey() final  int questionsPeriod;
@override@JsonKey() final  int upcomingEvents;
@override@JsonKey() final  int rsvpsPeriod;

/// Create a copy of ImpactSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImpactSummaryCopyWith<_ImpactSummary> get copyWith => __$ImpactSummaryCopyWithImpl<_ImpactSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImpactSummary&&(identical(other.days, days) || other.days == days)&&(identical(other.activeMembers, activeMembers) || other.activeMembers == activeMembers)&&(identical(other.newMembers, newMembers) || other.newMembers == newMembers)&&(identical(other.verifiedPlacements, verifiedPlacements) || other.verifiedPlacements == verifiedPlacements)&&(identical(other.verifiedPlacementsPeriod, verifiedPlacementsPeriod) || other.verifiedPlacementsPeriod == verifiedPlacementsPeriod)&&(identical(other.openOpportunities, openOpportunities) || other.openOpportunities == openOpportunities)&&(identical(other.referralsPeriod, referralsPeriod) || other.referralsPeriod == referralsPeriod)&&const DeepCollectionEquality().equals(other.referralsByStatus, _referralsByStatus)&&(identical(other.questionsPeriod, questionsPeriod) || other.questionsPeriod == questionsPeriod)&&(identical(other.upcomingEvents, upcomingEvents) || other.upcomingEvents == upcomingEvents)&&(identical(other.rsvpsPeriod, rsvpsPeriod) || other.rsvpsPeriod == rsvpsPeriod));
}


@override
int get hashCode {
    return Object.hash(runtimeType,days,activeMembers,newMembers,verifiedPlacements,verifiedPlacementsPeriod,openOpportunities,referralsPeriod,const DeepCollectionEquality().hash(_referralsByStatus),questionsPeriod,upcomingEvents,rsvpsPeriod);
}

@override
String toString() {
    return 'ImpactSummary(days: $days, activeMembers: $activeMembers, newMembers: $newMembers, verifiedPlacements: $verifiedPlacements, verifiedPlacementsPeriod: $verifiedPlacementsPeriod, openOpportunities: $openOpportunities, referralsPeriod: $referralsPeriod, referralsByStatus: $referralsByStatus, questionsPeriod: $questionsPeriod, upcomingEvents: $upcomingEvents, rsvpsPeriod: $rsvpsPeriod)';
}


}

/// @nodoc
abstract mixin class _$ImpactSummaryCopyWith<$Res> implements $ImpactSummaryCopyWith<$Res> {
  factory _$ImpactSummaryCopyWith(_ImpactSummary value, $Res Function(_ImpactSummary) _then) = __$ImpactSummaryCopyWithImpl;
@override @useResult
$Res call({
 int days, int activeMembers, int newMembers, int verifiedPlacements, int verifiedPlacementsPeriod, int openOpportunities, int referralsPeriod, Map<String, int> referralsByStatus, int questionsPeriod, int upcomingEvents, int rsvpsPeriod
});




}
/// @nodoc
class __$ImpactSummaryCopyWithImpl<$Res>
    implements _$ImpactSummaryCopyWith<$Res> {
  __$ImpactSummaryCopyWithImpl(this._self, this._then);

  final _ImpactSummary _self;
  final $Res Function(_ImpactSummary) _then;

/// Create a copy of ImpactSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,Object? activeMembers = null,Object? newMembers = null,Object? verifiedPlacements = null,Object? verifiedPlacementsPeriod = null,Object? openOpportunities = null,Object? referralsPeriod = null,Object? referralsByStatus = null,Object? questionsPeriod = null,Object? upcomingEvents = null,Object? rsvpsPeriod = null,}) {
  return _then(_ImpactSummary(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,activeMembers: null == activeMembers ? _self.activeMembers : activeMembers // ignore: cast_nullable_to_non_nullable
as int,newMembers: null == newMembers ? _self.newMembers : newMembers // ignore: cast_nullable_to_non_nullable
as int,verifiedPlacements: null == verifiedPlacements ? _self.verifiedPlacements : verifiedPlacements // ignore: cast_nullable_to_non_nullable
as int,verifiedPlacementsPeriod: null == verifiedPlacementsPeriod ? _self.verifiedPlacementsPeriod : verifiedPlacementsPeriod // ignore: cast_nullable_to_non_nullable
as int,openOpportunities: null == openOpportunities ? _self.openOpportunities : openOpportunities // ignore: cast_nullable_to_non_nullable
as int,referralsPeriod: null == referralsPeriod ? _self.referralsPeriod : referralsPeriod // ignore: cast_nullable_to_non_nullable
as int,referralsByStatus: null == referralsByStatus ? _self._referralsByStatus : referralsByStatus // ignore: cast_nullable_to_non_nullable
as Map<String, int>,questionsPeriod: null == questionsPeriod ? _self.questionsPeriod : questionsPeriod // ignore: cast_nullable_to_non_nullable
as int,upcomingEvents: null == upcomingEvents ? _self.upcomingEvents : upcomingEvents // ignore: cast_nullable_to_non_nullable
as int,rsvpsPeriod: null == rsvpsPeriod ? _self.rsvpsPeriod : rsvpsPeriod // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$EventListState {

 bool get loading; bool get past; List<EventItem> get items; String? get busyId; OpportunityError? get error;
/// Create a copy of EventListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventListStateCopyWith<EventListState> get copyWith => _$EventListStateCopyWithImpl<EventListState>(this as EventListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EventListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventListState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.past, _this.past) || other.past == _this.past)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.busyId, _this.busyId) || other.busyId == _this.busyId)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as EventListState;
  return Object.hash(runtimeType,_this.loading,_this.past,const DeepCollectionEquality().hash(_this.items),_this.busyId,_this.error);
}

@override
String toString() {
  final _this = this as EventListState;
  return 'EventListState(loading: ${_this.loading}, past: ${_this.past}, items: ${_this.items}, busyId: ${_this.busyId}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $EventListStateCopyWith<$Res>  {
  factory $EventListStateCopyWith(EventListState value, $Res Function(EventListState) _then) = _$EventListStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool past, List<EventItem> items, String? busyId, OpportunityError? error
});




}
/// @nodoc
class _$EventListStateCopyWithImpl<$Res>
    implements $EventListStateCopyWith<$Res> {
  _$EventListStateCopyWithImpl(this._self, this._then);

  final EventListState _self;
  final $Res Function(EventListState) _then;

/// Create a copy of EventListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? past = null,Object? items = null,Object? busyId = freezed,Object? error = freezed,}) {
  return _then(EventListState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,past: null == past ? _self.past : past // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<EventItem>,busyId: freezed == busyId ? _self.busyId : busyId // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

}


/// Adds pattern-matching-related methods to [EventListState].
extension EventListStatePatterns on EventListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventListState value)  $default,){
final _that = this;
switch (_that) {
case _EventListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventListState value)?  $default,){
final _that = this;
switch (_that) {
case _EventListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool past,  List<EventItem> items,  String? busyId,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventListState() when $default != null:
return $default(_that.loading,_that.past,_that.items,_that.busyId,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool past,  List<EventItem> items,  String? busyId,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _EventListState():
return $default(_that.loading,_that.past,_that.items,_that.busyId,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool past,  List<EventItem> items,  String? busyId,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _EventListState() when $default != null:
return $default(_that.loading,_that.past,_that.items,_that.busyId,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _EventListState implements EventListState {
  const _EventListState({this.loading = true, this.past = false,  List<EventItem> items = const [], this.busyId, this.error}): _items = items;
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool past;
 final  List<EventItem> _items;
@override@JsonKey() List<EventItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String? busyId;
@override final  OpportunityError? error;

/// Create a copy of EventListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventListStateCopyWith<_EventListState> get copyWith => __$EventListStateCopyWithImpl<_EventListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventListState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.past, past) || other.past == past)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.busyId, busyId) || other.busyId == busyId)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,past,const DeepCollectionEquality().hash(_items),busyId,error);
}

@override
String toString() {
    return 'EventListState(loading: $loading, past: $past, items: $items, busyId: $busyId, error: $error)';
}


}

/// @nodoc
abstract mixin class _$EventListStateCopyWith<$Res> implements $EventListStateCopyWith<$Res> {
  factory _$EventListStateCopyWith(_EventListState value, $Res Function(_EventListState) _then) = __$EventListStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool past, List<EventItem> items, String? busyId, OpportunityError? error
});




}
/// @nodoc
class __$EventListStateCopyWithImpl<$Res>
    implements _$EventListStateCopyWith<$Res> {
  __$EventListStateCopyWithImpl(this._self, this._then);

  final _EventListState _self;
  final $Res Function(_EventListState) _then;

/// Create a copy of EventListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? past = null,Object? items = null,Object? busyId = freezed,Object? error = freezed,}) {
  return _then(_EventListState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,past: null == past ? _self.past : past // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<EventItem>,busyId: freezed == busyId ? _self.busyId : busyId // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}


}

/// @nodoc
mixin _$EventFormState {

 bool get saving; bool get saved; List<EventIssue> get issues; OpportunityError? get error;
/// Create a copy of EventFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventFormStateCopyWith<EventFormState> get copyWith => _$EventFormStateCopyWithImpl<EventFormState>(this as EventFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EventFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventFormState&&(identical(other.saving, _this.saving) || other.saving == _this.saving)&&(identical(other.saved, _this.saved) || other.saved == _this.saved)&&const DeepCollectionEquality().equals(other.issues, _this.issues)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as EventFormState;
  return Object.hash(runtimeType,_this.saving,_this.saved,const DeepCollectionEquality().hash(_this.issues),_this.error);
}

@override
String toString() {
  final _this = this as EventFormState;
  return 'EventFormState(saving: ${_this.saving}, saved: ${_this.saved}, issues: ${_this.issues}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $EventFormStateCopyWith<$Res>  {
  factory $EventFormStateCopyWith(EventFormState value, $Res Function(EventFormState) _then) = _$EventFormStateCopyWithImpl;
@useResult
$Res call({
 bool saving, bool saved, List<EventIssue> issues, OpportunityError? error
});




}
/// @nodoc
class _$EventFormStateCopyWithImpl<$Res>
    implements $EventFormStateCopyWith<$Res> {
  _$EventFormStateCopyWithImpl(this._self, this._then);

  final EventFormState _self;
  final $Res Function(EventFormState) _then;

/// Create a copy of EventFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? saving = null,Object? saved = null,Object? issues = null,Object? error = freezed,}) {
  return _then(EventFormState(
saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as List<EventIssue>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

}


/// Adds pattern-matching-related methods to [EventFormState].
extension EventFormStatePatterns on EventFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventFormState value)  $default,){
final _that = this;
switch (_that) {
case _EventFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventFormState value)?  $default,){
final _that = this;
switch (_that) {
case _EventFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool saving,  bool saved,  List<EventIssue> issues,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventFormState() when $default != null:
return $default(_that.saving,_that.saved,_that.issues,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool saving,  bool saved,  List<EventIssue> issues,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _EventFormState():
return $default(_that.saving,_that.saved,_that.issues,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool saving,  bool saved,  List<EventIssue> issues,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _EventFormState() when $default != null:
return $default(_that.saving,_that.saved,_that.issues,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _EventFormState implements EventFormState {
  const _EventFormState({this.saving = false, this.saved = false,  List<EventIssue> issues = const [], this.error}): _issues = issues;
  

@override@JsonKey() final  bool saving;
@override@JsonKey() final  bool saved;
 final  List<EventIssue> _issues;
@override@JsonKey() List<EventIssue> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}

@override final  OpportunityError? error;

/// Create a copy of EventFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventFormStateCopyWith<_EventFormState> get copyWith => __$EventFormStateCopyWithImpl<_EventFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventFormState&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.saved, saved) || other.saved == saved)&&const DeepCollectionEquality().equals(other.issues, _issues)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,saving,saved,const DeepCollectionEquality().hash(_issues),error);
}

@override
String toString() {
    return 'EventFormState(saving: $saving, saved: $saved, issues: $issues, error: $error)';
}


}

/// @nodoc
abstract mixin class _$EventFormStateCopyWith<$Res> implements $EventFormStateCopyWith<$Res> {
  factory _$EventFormStateCopyWith(_EventFormState value, $Res Function(_EventFormState) _then) = __$EventFormStateCopyWithImpl;
@override @useResult
$Res call({
 bool saving, bool saved, List<EventIssue> issues, OpportunityError? error
});




}
/// @nodoc
class __$EventFormStateCopyWithImpl<$Res>
    implements _$EventFormStateCopyWith<$Res> {
  __$EventFormStateCopyWithImpl(this._self, this._then);

  final _EventFormState _self;
  final $Res Function(_EventFormState) _then;

/// Create a copy of EventFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? saving = null,Object? saved = null,Object? issues = null,Object? error = freezed,}) {
  return _then(_EventFormState(
saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<EventIssue>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}


}

/// @nodoc
mixin _$AnnouncementState {

 bool get loading; List<Announcement> get items; bool get posted; OpportunityError? get error;
/// Create a copy of AnnouncementState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnnouncementStateCopyWith<AnnouncementState> get copyWith => _$AnnouncementStateCopyWithImpl<AnnouncementState>(this as AnnouncementState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AnnouncementState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnnouncementState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.posted, _this.posted) || other.posted == _this.posted)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as AnnouncementState;
  return Object.hash(runtimeType,_this.loading,const DeepCollectionEquality().hash(_this.items),_this.posted,_this.error);
}

@override
String toString() {
  final _this = this as AnnouncementState;
  return 'AnnouncementState(loading: ${_this.loading}, items: ${_this.items}, posted: ${_this.posted}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $AnnouncementStateCopyWith<$Res>  {
  factory $AnnouncementStateCopyWith(AnnouncementState value, $Res Function(AnnouncementState) _then) = _$AnnouncementStateCopyWithImpl;
@useResult
$Res call({
 bool loading, List<Announcement> items, bool posted, OpportunityError? error
});




}
/// @nodoc
class _$AnnouncementStateCopyWithImpl<$Res>
    implements $AnnouncementStateCopyWith<$Res> {
  _$AnnouncementStateCopyWithImpl(this._self, this._then);

  final AnnouncementState _self;
  final $Res Function(AnnouncementState) _then;

/// Create a copy of AnnouncementState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? items = null,Object? posted = null,Object? error = freezed,}) {
  return _then(AnnouncementState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Announcement>,posted: null == posted ? _self.posted : posted // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

}


/// Adds pattern-matching-related methods to [AnnouncementState].
extension AnnouncementStatePatterns on AnnouncementState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnnouncementState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnnouncementState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnnouncementState value)  $default,){
final _that = this;
switch (_that) {
case _AnnouncementState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnnouncementState value)?  $default,){
final _that = this;
switch (_that) {
case _AnnouncementState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  List<Announcement> items,  bool posted,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnnouncementState() when $default != null:
return $default(_that.loading,_that.items,_that.posted,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  List<Announcement> items,  bool posted,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _AnnouncementState():
return $default(_that.loading,_that.items,_that.posted,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  List<Announcement> items,  bool posted,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _AnnouncementState() when $default != null:
return $default(_that.loading,_that.items,_that.posted,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _AnnouncementState implements AnnouncementState {
  const _AnnouncementState({this.loading = true,  List<Announcement> items = const [], this.posted = false, this.error}): _items = items;
  

@override@JsonKey() final  bool loading;
 final  List<Announcement> _items;
@override@JsonKey() List<Announcement> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  bool posted;
@override final  OpportunityError? error;

/// Create a copy of AnnouncementState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnnouncementStateCopyWith<_AnnouncementState> get copyWith => __$AnnouncementStateCopyWithImpl<_AnnouncementState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnnouncementState&&(identical(other.loading, loading) || other.loading == loading)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.posted, posted) || other.posted == posted)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,const DeepCollectionEquality().hash(_items),posted,error);
}

@override
String toString() {
    return 'AnnouncementState(loading: $loading, items: $items, posted: $posted, error: $error)';
}


}

/// @nodoc
abstract mixin class _$AnnouncementStateCopyWith<$Res> implements $AnnouncementStateCopyWith<$Res> {
  factory _$AnnouncementStateCopyWith(_AnnouncementState value, $Res Function(_AnnouncementState) _then) = __$AnnouncementStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, List<Announcement> items, bool posted, OpportunityError? error
});




}
/// @nodoc
class __$AnnouncementStateCopyWithImpl<$Res>
    implements _$AnnouncementStateCopyWith<$Res> {
  __$AnnouncementStateCopyWithImpl(this._self, this._then);

  final _AnnouncementState _self;
  final $Res Function(_AnnouncementState) _then;

/// Create a copy of AnnouncementState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? items = null,Object? posted = null,Object? error = freezed,}) {
  return _then(_AnnouncementState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Announcement>,posted: null == posted ? _self.posted : posted // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}


}

/// @nodoc
mixin _$ImpactState {

 bool get loading; int get days; ImpactSummary? get summary; OpportunityError? get error;
/// Create a copy of ImpactState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImpactStateCopyWith<ImpactState> get copyWith => _$ImpactStateCopyWithImpl<ImpactState>(this as ImpactState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImpactState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImpactState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.days, _this.days) || other.days == _this.days)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as ImpactState;
  return Object.hash(runtimeType,_this.loading,_this.days,_this.summary,_this.error);
}

@override
String toString() {
  final _this = this as ImpactState;
  return 'ImpactState(loading: ${_this.loading}, days: ${_this.days}, summary: ${_this.summary}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $ImpactStateCopyWith<$Res>  {
  factory $ImpactStateCopyWith(ImpactState value, $Res Function(ImpactState) _then) = _$ImpactStateCopyWithImpl;
@useResult
$Res call({
 bool loading, int days, ImpactSummary? summary, OpportunityError? error
});


$ImpactSummaryCopyWith<$Res>? get summary;

}
/// @nodoc
class _$ImpactStateCopyWithImpl<$Res>
    implements $ImpactStateCopyWith<$Res> {
  _$ImpactStateCopyWithImpl(this._self, this._then);

  final ImpactState _self;
  final $Res Function(ImpactState) _then;

/// Create a copy of ImpactState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? days = null,Object? summary = freezed,Object? error = freezed,}) {
  return _then(ImpactState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as ImpactSummary?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}
/// Create a copy of ImpactState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImpactSummaryCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $ImpactSummaryCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// Adds pattern-matching-related methods to [ImpactState].
extension ImpactStatePatterns on ImpactState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImpactState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImpactState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImpactState value)  $default,){
final _that = this;
switch (_that) {
case _ImpactState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImpactState value)?  $default,){
final _that = this;
switch (_that) {
case _ImpactState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  int days,  ImpactSummary? summary,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImpactState() when $default != null:
return $default(_that.loading,_that.days,_that.summary,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  int days,  ImpactSummary? summary,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _ImpactState():
return $default(_that.loading,_that.days,_that.summary,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  int days,  ImpactSummary? summary,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _ImpactState() when $default != null:
return $default(_that.loading,_that.days,_that.summary,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _ImpactState implements ImpactState {
  const _ImpactState({this.loading = true, this.days = 30, this.summary, this.error});
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  int days;
@override final  ImpactSummary? summary;
@override final  OpportunityError? error;

/// Create a copy of ImpactState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImpactStateCopyWith<_ImpactState> get copyWith => __$ImpactStateCopyWithImpl<_ImpactState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImpactState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.days, days) || other.days == days)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,days,summary,error);
}

@override
String toString() {
    return 'ImpactState(loading: $loading, days: $days, summary: $summary, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ImpactStateCopyWith<$Res> implements $ImpactStateCopyWith<$Res> {
  factory _$ImpactStateCopyWith(_ImpactState value, $Res Function(_ImpactState) _then) = __$ImpactStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, int days, ImpactSummary? summary, OpportunityError? error
});


@override $ImpactSummaryCopyWith<$Res>? get summary;

}
/// @nodoc
class __$ImpactStateCopyWithImpl<$Res>
    implements _$ImpactStateCopyWith<$Res> {
  __$ImpactStateCopyWithImpl(this._self, this._then);

  final _ImpactState _self;
  final $Res Function(_ImpactState) _then;

/// Create a copy of ImpactState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? days = null,Object? summary = freezed,Object? error = freezed,}) {
  return _then(_ImpactState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as ImpactSummary?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

/// Create a copy of ImpactState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImpactSummaryCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $ImpactSummaryCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

// dart format on
