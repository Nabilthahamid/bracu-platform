// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'opportunity_fit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OpportunityFit {

 List<String> get haveSkills; List<String> get missingSkills;/// null when the profile has no value to compare.
 bool? get eligibilityOk; int get score; String get reason;
/// Create a copy of OpportunityFit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpportunityFitCopyWith<OpportunityFit> get copyWith => _$OpportunityFitCopyWithImpl<OpportunityFit>(this as OpportunityFit, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OpportunityFit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpportunityFit&&const DeepCollectionEquality().equals(other.haveSkills, _this.haveSkills)&&const DeepCollectionEquality().equals(other.missingSkills, _this.missingSkills)&&(identical(other.eligibilityOk, _this.eligibilityOk) || other.eligibilityOk == _this.eligibilityOk)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}


@override
int get hashCode {
  final _this = this as OpportunityFit;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.haveSkills),const DeepCollectionEquality().hash(_this.missingSkills),_this.eligibilityOk,_this.score,_this.reason);
}

@override
String toString() {
  final _this = this as OpportunityFit;
  return 'OpportunityFit(haveSkills: ${_this.haveSkills}, missingSkills: ${_this.missingSkills}, eligibilityOk: ${_this.eligibilityOk}, score: ${_this.score}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $OpportunityFitCopyWith<$Res>  {
  factory $OpportunityFitCopyWith(OpportunityFit value, $Res Function(OpportunityFit) _then) = _$OpportunityFitCopyWithImpl;
@useResult
$Res call({
 List<String> haveSkills, List<String> missingSkills, bool? eligibilityOk, int score, String reason
});




}
/// @nodoc
class _$OpportunityFitCopyWithImpl<$Res>
    implements $OpportunityFitCopyWith<$Res> {
  _$OpportunityFitCopyWithImpl(this._self, this._then);

  final OpportunityFit _self;
  final $Res Function(OpportunityFit) _then;

/// Create a copy of OpportunityFit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? haveSkills = null,Object? missingSkills = null,Object? eligibilityOk = freezed,Object? score = null,Object? reason = null,}) {
  return _then(OpportunityFit(
haveSkills: null == haveSkills ? _self.haveSkills : haveSkills // ignore: cast_nullable_to_non_nullable
as List<String>,missingSkills: null == missingSkills ? _self.missingSkills : missingSkills // ignore: cast_nullable_to_non_nullable
as List<String>,eligibilityOk: freezed == eligibilityOk ? _self.eligibilityOk : eligibilityOk // ignore: cast_nullable_to_non_nullable
as bool?,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OpportunityFit].
extension OpportunityFitPatterns on OpportunityFit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpportunityFit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpportunityFit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpportunityFit value)  $default,){
final _that = this;
switch (_that) {
case _OpportunityFit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpportunityFit value)?  $default,){
final _that = this;
switch (_that) {
case _OpportunityFit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> haveSkills,  List<String> missingSkills,  bool? eligibilityOk,  int score,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpportunityFit() when $default != null:
return $default(_that.haveSkills,_that.missingSkills,_that.eligibilityOk,_that.score,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> haveSkills,  List<String> missingSkills,  bool? eligibilityOk,  int score,  String reason)  $default,) {final _that = this;
switch (_that) {
case _OpportunityFit():
return $default(_that.haveSkills,_that.missingSkills,_that.eligibilityOk,_that.score,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> haveSkills,  List<String> missingSkills,  bool? eligibilityOk,  int score,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _OpportunityFit() when $default != null:
return $default(_that.haveSkills,_that.missingSkills,_that.eligibilityOk,_that.score,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class _OpportunityFit implements OpportunityFit {
  const _OpportunityFit({ List<String> haveSkills = const [],  List<String> missingSkills = const [], this.eligibilityOk, this.score = 0, this.reason = ''}): _haveSkills = haveSkills,_missingSkills = missingSkills;
  

 final  List<String> _haveSkills;
@override@JsonKey() List<String> get haveSkills {
  if (_haveSkills is EqualUnmodifiableListView) return _haveSkills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_haveSkills);
}

 final  List<String> _missingSkills;
@override@JsonKey() List<String> get missingSkills {
  if (_missingSkills is EqualUnmodifiableListView) return _missingSkills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_missingSkills);
}

/// null when the profile has no value to compare.
@override final  bool? eligibilityOk;
@override@JsonKey() final  int score;
@override@JsonKey() final  String reason;

/// Create a copy of OpportunityFit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpportunityFitCopyWith<_OpportunityFit> get copyWith => __$OpportunityFitCopyWithImpl<_OpportunityFit>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpportunityFit&&const DeepCollectionEquality().equals(other.haveSkills, _haveSkills)&&const DeepCollectionEquality().equals(other.missingSkills, _missingSkills)&&(identical(other.eligibilityOk, eligibilityOk) || other.eligibilityOk == eligibilityOk)&&(identical(other.score, score) || other.score == score)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_haveSkills),const DeepCollectionEquality().hash(_missingSkills),eligibilityOk,score,reason);
}

@override
String toString() {
    return 'OpportunityFit(haveSkills: $haveSkills, missingSkills: $missingSkills, eligibilityOk: $eligibilityOk, score: $score, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$OpportunityFitCopyWith<$Res> implements $OpportunityFitCopyWith<$Res> {
  factory _$OpportunityFitCopyWith(_OpportunityFit value, $Res Function(_OpportunityFit) _then) = __$OpportunityFitCopyWithImpl;
@override @useResult
$Res call({
 List<String> haveSkills, List<String> missingSkills, bool? eligibilityOk, int score, String reason
});




}
/// @nodoc
class __$OpportunityFitCopyWithImpl<$Res>
    implements _$OpportunityFitCopyWith<$Res> {
  __$OpportunityFitCopyWithImpl(this._self, this._then);

  final _OpportunityFit _self;
  final $Res Function(_OpportunityFit) _then;

/// Create a copy of OpportunityFit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? haveSkills = null,Object? missingSkills = null,Object? eligibilityOk = freezed,Object? score = null,Object? reason = null,}) {
  return _then(_OpportunityFit(
haveSkills: null == haveSkills ? _self._haveSkills : haveSkills // ignore: cast_nullable_to_non_nullable
as List<String>,missingSkills: null == missingSkills ? _self._missingSkills : missingSkills // ignore: cast_nullable_to_non_nullable
as List<String>,eligibilityOk: freezed == eligibilityOk ? _self.eligibilityOk : eligibilityOk // ignore: cast_nullable_to_non_nullable
as bool?,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
