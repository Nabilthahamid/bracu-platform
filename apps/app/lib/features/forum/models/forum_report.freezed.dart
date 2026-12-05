// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'forum_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ForumReport {

 String get reportId; String get targetKind; String get targetId; String? get questionId; String get snippet; bool get isAnonymous; String get targetModeration; int get reportCount; List<String> get reasons;
/// Create a copy of ForumReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForumReportCopyWith<ForumReport> get copyWith => _$ForumReportCopyWithImpl<ForumReport>(this as ForumReport, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ForumReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForumReport&&(identical(other.reportId, _this.reportId) || other.reportId == _this.reportId)&&(identical(other.targetKind, _this.targetKind) || other.targetKind == _this.targetKind)&&(identical(other.targetId, _this.targetId) || other.targetId == _this.targetId)&&(identical(other.questionId, _this.questionId) || other.questionId == _this.questionId)&&(identical(other.snippet, _this.snippet) || other.snippet == _this.snippet)&&(identical(other.isAnonymous, _this.isAnonymous) || other.isAnonymous == _this.isAnonymous)&&(identical(other.targetModeration, _this.targetModeration) || other.targetModeration == _this.targetModeration)&&(identical(other.reportCount, _this.reportCount) || other.reportCount == _this.reportCount)&&const DeepCollectionEquality().equals(other.reasons, _this.reasons));
}


@override
int get hashCode {
  final _this = this as ForumReport;
  return Object.hash(runtimeType,_this.reportId,_this.targetKind,_this.targetId,_this.questionId,_this.snippet,_this.isAnonymous,_this.targetModeration,_this.reportCount,const DeepCollectionEquality().hash(_this.reasons));
}

@override
String toString() {
  final _this = this as ForumReport;
  return 'ForumReport(reportId: ${_this.reportId}, targetKind: ${_this.targetKind}, targetId: ${_this.targetId}, questionId: ${_this.questionId}, snippet: ${_this.snippet}, isAnonymous: ${_this.isAnonymous}, targetModeration: ${_this.targetModeration}, reportCount: ${_this.reportCount}, reasons: ${_this.reasons})';
}


}

/// @nodoc
abstract mixin class $ForumReportCopyWith<$Res>  {
  factory $ForumReportCopyWith(ForumReport value, $Res Function(ForumReport) _then) = _$ForumReportCopyWithImpl;
@useResult
$Res call({
 String reportId, String targetKind, String targetId, String? questionId, String snippet, bool isAnonymous, String targetModeration, int reportCount, List<String> reasons
});




}
/// @nodoc
class _$ForumReportCopyWithImpl<$Res>
    implements $ForumReportCopyWith<$Res> {
  _$ForumReportCopyWithImpl(this._self, this._then);

  final ForumReport _self;
  final $Res Function(ForumReport) _then;

/// Create a copy of ForumReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reportId = null,Object? targetKind = null,Object? targetId = null,Object? questionId = freezed,Object? snippet = null,Object? isAnonymous = null,Object? targetModeration = null,Object? reportCount = null,Object? reasons = null,}) {
  return _then(ForumReport(
reportId: null == reportId ? _self.reportId : reportId // ignore: cast_nullable_to_non_nullable
as String,targetKind: null == targetKind ? _self.targetKind : targetKind // ignore: cast_nullable_to_non_nullable
as String,targetId: null == targetId ? _self.targetId : targetId // ignore: cast_nullable_to_non_nullable
as String,questionId: freezed == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as String?,snippet: null == snippet ? _self.snippet : snippet // ignore: cast_nullable_to_non_nullable
as String,isAnonymous: null == isAnonymous ? _self.isAnonymous : isAnonymous // ignore: cast_nullable_to_non_nullable
as bool,targetModeration: null == targetModeration ? _self.targetModeration : targetModeration // ignore: cast_nullable_to_non_nullable
as String,reportCount: null == reportCount ? _self.reportCount : reportCount // ignore: cast_nullable_to_non_nullable
as int,reasons: null == reasons ? _self.reasons : reasons // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ForumReport].
extension ForumReportPatterns on ForumReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ForumReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ForumReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ForumReport value)  $default,){
final _that = this;
switch (_that) {
case _ForumReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ForumReport value)?  $default,){
final _that = this;
switch (_that) {
case _ForumReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String reportId,  String targetKind,  String targetId,  String? questionId,  String snippet,  bool isAnonymous,  String targetModeration,  int reportCount,  List<String> reasons)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ForumReport() when $default != null:
return $default(_that.reportId,_that.targetKind,_that.targetId,_that.questionId,_that.snippet,_that.isAnonymous,_that.targetModeration,_that.reportCount,_that.reasons);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String reportId,  String targetKind,  String targetId,  String? questionId,  String snippet,  bool isAnonymous,  String targetModeration,  int reportCount,  List<String> reasons)  $default,) {final _that = this;
switch (_that) {
case _ForumReport():
return $default(_that.reportId,_that.targetKind,_that.targetId,_that.questionId,_that.snippet,_that.isAnonymous,_that.targetModeration,_that.reportCount,_that.reasons);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String reportId,  String targetKind,  String targetId,  String? questionId,  String snippet,  bool isAnonymous,  String targetModeration,  int reportCount,  List<String> reasons)?  $default,) {final _that = this;
switch (_that) {
case _ForumReport() when $default != null:
return $default(_that.reportId,_that.targetKind,_that.targetId,_that.questionId,_that.snippet,_that.isAnonymous,_that.targetModeration,_that.reportCount,_that.reasons);case _:
  return null;

}
}

}

/// @nodoc


class _ForumReport implements ForumReport {
  const _ForumReport({required this.reportId, required this.targetKind, required this.targetId, this.questionId, this.snippet = '', this.isAnonymous = false, this.targetModeration = '', this.reportCount = 1,  List<String> reasons = const []}): _reasons = reasons;
  

@override final  String reportId;
@override final  String targetKind;
@override final  String targetId;
@override final  String? questionId;
@override@JsonKey() final  String snippet;
@override@JsonKey() final  bool isAnonymous;
@override@JsonKey() final  String targetModeration;
@override@JsonKey() final  int reportCount;
 final  List<String> _reasons;
@override@JsonKey() List<String> get reasons {
  if (_reasons is EqualUnmodifiableListView) return _reasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reasons);
}


/// Create a copy of ForumReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForumReportCopyWith<_ForumReport> get copyWith => __$ForumReportCopyWithImpl<_ForumReport>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ForumReport&&(identical(other.reportId, reportId) || other.reportId == reportId)&&(identical(other.targetKind, targetKind) || other.targetKind == targetKind)&&(identical(other.targetId, targetId) || other.targetId == targetId)&&(identical(other.questionId, questionId) || other.questionId == questionId)&&(identical(other.snippet, snippet) || other.snippet == snippet)&&(identical(other.isAnonymous, isAnonymous) || other.isAnonymous == isAnonymous)&&(identical(other.targetModeration, targetModeration) || other.targetModeration == targetModeration)&&(identical(other.reportCount, reportCount) || other.reportCount == reportCount)&&const DeepCollectionEquality().equals(other.reasons, _reasons));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reportId,targetKind,targetId,questionId,snippet,isAnonymous,targetModeration,reportCount,const DeepCollectionEquality().hash(_reasons));
}

@override
String toString() {
    return 'ForumReport(reportId: $reportId, targetKind: $targetKind, targetId: $targetId, questionId: $questionId, snippet: $snippet, isAnonymous: $isAnonymous, targetModeration: $targetModeration, reportCount: $reportCount, reasons: $reasons)';
}


}

/// @nodoc
abstract mixin class _$ForumReportCopyWith<$Res> implements $ForumReportCopyWith<$Res> {
  factory _$ForumReportCopyWith(_ForumReport value, $Res Function(_ForumReport) _then) = __$ForumReportCopyWithImpl;
@override @useResult
$Res call({
 String reportId, String targetKind, String targetId, String? questionId, String snippet, bool isAnonymous, String targetModeration, int reportCount, List<String> reasons
});




}
/// @nodoc
class __$ForumReportCopyWithImpl<$Res>
    implements _$ForumReportCopyWith<$Res> {
  __$ForumReportCopyWithImpl(this._self, this._then);

  final _ForumReport _self;
  final $Res Function(_ForumReport) _then;

/// Create a copy of ForumReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reportId = null,Object? targetKind = null,Object? targetId = null,Object? questionId = freezed,Object? snippet = null,Object? isAnonymous = null,Object? targetModeration = null,Object? reportCount = null,Object? reasons = null,}) {
  return _then(_ForumReport(
reportId: null == reportId ? _self.reportId : reportId // ignore: cast_nullable_to_non_nullable
as String,targetKind: null == targetKind ? _self.targetKind : targetKind // ignore: cast_nullable_to_non_nullable
as String,targetId: null == targetId ? _self.targetId : targetId // ignore: cast_nullable_to_non_nullable
as String,questionId: freezed == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as String?,snippet: null == snippet ? _self.snippet : snippet // ignore: cast_nullable_to_non_nullable
as String,isAnonymous: null == isAnonymous ? _self.isAnonymous : isAnonymous // ignore: cast_nullable_to_non_nullable
as bool,targetModeration: null == targetModeration ? _self.targetModeration : targetModeration // ignore: cast_nullable_to_non_nullable
as String,reportCount: null == reportCount ? _self.reportCount : reportCount // ignore: cast_nullable_to_non_nullable
as int,reasons: null == reasons ? _self._reasons : reasons // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
