// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offer_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OfferSettings {

 bool get mentoring; bool get referrals; bool get talks; bool get officeHours; bool get resumeReview; int get maxMentees;
/// Create a copy of OfferSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfferSettingsCopyWith<OfferSettings> get copyWith => _$OfferSettingsCopyWithImpl<OfferSettings>(this as OfferSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OfferSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfferSettings&&(identical(other.mentoring, _this.mentoring) || other.mentoring == _this.mentoring)&&(identical(other.referrals, _this.referrals) || other.referrals == _this.referrals)&&(identical(other.talks, _this.talks) || other.talks == _this.talks)&&(identical(other.officeHours, _this.officeHours) || other.officeHours == _this.officeHours)&&(identical(other.resumeReview, _this.resumeReview) || other.resumeReview == _this.resumeReview)&&(identical(other.maxMentees, _this.maxMentees) || other.maxMentees == _this.maxMentees));
}


@override
int get hashCode {
  final _this = this as OfferSettings;
  return Object.hash(runtimeType,_this.mentoring,_this.referrals,_this.talks,_this.officeHours,_this.resumeReview,_this.maxMentees);
}

@override
String toString() {
  final _this = this as OfferSettings;
  return 'OfferSettings(mentoring: ${_this.mentoring}, referrals: ${_this.referrals}, talks: ${_this.talks}, officeHours: ${_this.officeHours}, resumeReview: ${_this.resumeReview}, maxMentees: ${_this.maxMentees})';
}


}

/// @nodoc
abstract mixin class $OfferSettingsCopyWith<$Res>  {
  factory $OfferSettingsCopyWith(OfferSettings value, $Res Function(OfferSettings) _then) = _$OfferSettingsCopyWithImpl;
@useResult
$Res call({
 bool mentoring, bool referrals, bool talks, bool officeHours, bool resumeReview, int maxMentees
});




}
/// @nodoc
class _$OfferSettingsCopyWithImpl<$Res>
    implements $OfferSettingsCopyWith<$Res> {
  _$OfferSettingsCopyWithImpl(this._self, this._then);

  final OfferSettings _self;
  final $Res Function(OfferSettings) _then;

/// Create a copy of OfferSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mentoring = null,Object? referrals = null,Object? talks = null,Object? officeHours = null,Object? resumeReview = null,Object? maxMentees = null,}) {
  return _then(OfferSettings(
mentoring: null == mentoring ? _self.mentoring : mentoring // ignore: cast_nullable_to_non_nullable
as bool,referrals: null == referrals ? _self.referrals : referrals // ignore: cast_nullable_to_non_nullable
as bool,talks: null == talks ? _self.talks : talks // ignore: cast_nullable_to_non_nullable
as bool,officeHours: null == officeHours ? _self.officeHours : officeHours // ignore: cast_nullable_to_non_nullable
as bool,resumeReview: null == resumeReview ? _self.resumeReview : resumeReview // ignore: cast_nullable_to_non_nullable
as bool,maxMentees: null == maxMentees ? _self.maxMentees : maxMentees // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OfferSettings].
extension OfferSettingsPatterns on OfferSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfferSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfferSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfferSettings value)  $default,){
final _that = this;
switch (_that) {
case _OfferSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfferSettings value)?  $default,){
final _that = this;
switch (_that) {
case _OfferSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool mentoring,  bool referrals,  bool talks,  bool officeHours,  bool resumeReview,  int maxMentees)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfferSettings() when $default != null:
return $default(_that.mentoring,_that.referrals,_that.talks,_that.officeHours,_that.resumeReview,_that.maxMentees);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool mentoring,  bool referrals,  bool talks,  bool officeHours,  bool resumeReview,  int maxMentees)  $default,) {final _that = this;
switch (_that) {
case _OfferSettings():
return $default(_that.mentoring,_that.referrals,_that.talks,_that.officeHours,_that.resumeReview,_that.maxMentees);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool mentoring,  bool referrals,  bool talks,  bool officeHours,  bool resumeReview,  int maxMentees)?  $default,) {final _that = this;
switch (_that) {
case _OfferSettings() when $default != null:
return $default(_that.mentoring,_that.referrals,_that.talks,_that.officeHours,_that.resumeReview,_that.maxMentees);case _:
  return null;

}
}

}

/// @nodoc


class _OfferSettings implements OfferSettings {
  const _OfferSettings({this.mentoring = false, this.referrals = false, this.talks = false, this.officeHours = false, this.resumeReview = false, this.maxMentees = 3});
  

@override@JsonKey() final  bool mentoring;
@override@JsonKey() final  bool referrals;
@override@JsonKey() final  bool talks;
@override@JsonKey() final  bool officeHours;
@override@JsonKey() final  bool resumeReview;
@override@JsonKey() final  int maxMentees;

/// Create a copy of OfferSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfferSettingsCopyWith<_OfferSettings> get copyWith => __$OfferSettingsCopyWithImpl<_OfferSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfferSettings&&(identical(other.mentoring, mentoring) || other.mentoring == mentoring)&&(identical(other.referrals, referrals) || other.referrals == referrals)&&(identical(other.talks, talks) || other.talks == talks)&&(identical(other.officeHours, officeHours) || other.officeHours == officeHours)&&(identical(other.resumeReview, resumeReview) || other.resumeReview == resumeReview)&&(identical(other.maxMentees, maxMentees) || other.maxMentees == maxMentees));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mentoring,referrals,talks,officeHours,resumeReview,maxMentees);
}

@override
String toString() {
    return 'OfferSettings(mentoring: $mentoring, referrals: $referrals, talks: $talks, officeHours: $officeHours, resumeReview: $resumeReview, maxMentees: $maxMentees)';
}


}

/// @nodoc
abstract mixin class _$OfferSettingsCopyWith<$Res> implements $OfferSettingsCopyWith<$Res> {
  factory _$OfferSettingsCopyWith(_OfferSettings value, $Res Function(_OfferSettings) _then) = __$OfferSettingsCopyWithImpl;
@override @useResult
$Res call({
 bool mentoring, bool referrals, bool talks, bool officeHours, bool resumeReview, int maxMentees
});




}
/// @nodoc
class __$OfferSettingsCopyWithImpl<$Res>
    implements _$OfferSettingsCopyWith<$Res> {
  __$OfferSettingsCopyWithImpl(this._self, this._then);

  final _OfferSettings _self;
  final $Res Function(_OfferSettings) _then;

/// Create a copy of OfferSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mentoring = null,Object? referrals = null,Object? talks = null,Object? officeHours = null,Object? resumeReview = null,Object? maxMentees = null,}) {
  return _then(_OfferSettings(
mentoring: null == mentoring ? _self.mentoring : mentoring // ignore: cast_nullable_to_non_nullable
as bool,referrals: null == referrals ? _self.referrals : referrals // ignore: cast_nullable_to_non_nullable
as bool,talks: null == talks ? _self.talks : talks // ignore: cast_nullable_to_non_nullable
as bool,officeHours: null == officeHours ? _self.officeHours : officeHours // ignore: cast_nullable_to_non_nullable
as bool,resumeReview: null == resumeReview ? _self.resumeReview : resumeReview // ignore: cast_nullable_to_non_nullable
as bool,maxMentees: null == maxMentees ? _self.maxMentees : maxMentees // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$OfferState {

 bool get loading; bool get saving; bool get saved; OfferSettings get settings; OpportunityError? get error;
/// Create a copy of OfferState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfferStateCopyWith<OfferState> get copyWith => _$OfferStateCopyWithImpl<OfferState>(this as OfferState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OfferState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfferState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.saving, _this.saving) || other.saving == _this.saving)&&(identical(other.saved, _this.saved) || other.saved == _this.saved)&&(identical(other.settings, _this.settings) || other.settings == _this.settings)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as OfferState;
  return Object.hash(runtimeType,_this.loading,_this.saving,_this.saved,_this.settings,_this.error);
}

@override
String toString() {
  final _this = this as OfferState;
  return 'OfferState(loading: ${_this.loading}, saving: ${_this.saving}, saved: ${_this.saved}, settings: ${_this.settings}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $OfferStateCopyWith<$Res>  {
  factory $OfferStateCopyWith(OfferState value, $Res Function(OfferState) _then) = _$OfferStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool saving, bool saved, OfferSettings settings, OpportunityError? error
});


$OfferSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$OfferStateCopyWithImpl<$Res>
    implements $OfferStateCopyWith<$Res> {
  _$OfferStateCopyWithImpl(this._self, this._then);

  final OfferState _self;
  final $Res Function(OfferState) _then;

/// Create a copy of OfferState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? saving = null,Object? saved = null,Object? settings = null,Object? error = freezed,}) {
  return _then(OfferState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as OfferSettings,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}
/// Create a copy of OfferState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfferSettingsCopyWith<$Res> get settings {
  
  return $OfferSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [OfferState].
extension OfferStatePatterns on OfferState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfferState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfferState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfferState value)  $default,){
final _that = this;
switch (_that) {
case _OfferState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfferState value)?  $default,){
final _that = this;
switch (_that) {
case _OfferState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool saving,  bool saved,  OfferSettings settings,  OpportunityError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfferState() when $default != null:
return $default(_that.loading,_that.saving,_that.saved,_that.settings,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool saving,  bool saved,  OfferSettings settings,  OpportunityError? error)  $default,) {final _that = this;
switch (_that) {
case _OfferState():
return $default(_that.loading,_that.saving,_that.saved,_that.settings,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool saving,  bool saved,  OfferSettings settings,  OpportunityError? error)?  $default,) {final _that = this;
switch (_that) {
case _OfferState() when $default != null:
return $default(_that.loading,_that.saving,_that.saved,_that.settings,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _OfferState implements OfferState {
  const _OfferState({this.loading = true, this.saving = false, this.saved = false, this.settings = const OfferSettings(), this.error});
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool saving;
@override@JsonKey() final  bool saved;
@override@JsonKey() final  OfferSettings settings;
@override final  OpportunityError? error;

/// Create a copy of OfferState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfferStateCopyWith<_OfferState> get copyWith => __$OfferStateCopyWithImpl<_OfferState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfferState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,saving,saved,settings,error);
}

@override
String toString() {
    return 'OfferState(loading: $loading, saving: $saving, saved: $saved, settings: $settings, error: $error)';
}


}

/// @nodoc
abstract mixin class _$OfferStateCopyWith<$Res> implements $OfferStateCopyWith<$Res> {
  factory _$OfferStateCopyWith(_OfferState value, $Res Function(_OfferState) _then) = __$OfferStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool saving, bool saved, OfferSettings settings, OpportunityError? error
});


@override $OfferSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class __$OfferStateCopyWithImpl<$Res>
    implements _$OfferStateCopyWith<$Res> {
  __$OfferStateCopyWithImpl(this._self, this._then);

  final _OfferState _self;
  final $Res Function(_OfferState) _then;

/// Create a copy of OfferState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? saving = null,Object? saved = null,Object? settings = null,Object? error = freezed,}) {
  return _then(_OfferState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as OfferSettings,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OpportunityError?,
  ));
}

/// Create a copy of OfferState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfferSettingsCopyWith<$Res> get settings {
  
  return $OfferSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

// dart format on
