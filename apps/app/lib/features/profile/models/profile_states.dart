import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/errors.dart';
import 'profile_bundle.dart';
import 'profile_field_error.dart';

part 'profile_states.freezed.dart';

/// The profile screen and the single-form sections (personal, contact, objective).
@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(true) bool loading,
    @Default(false) bool saving,
    @Default(false) bool saved,
    ProfileBundle? bundle,

    /// A 60-second link to the profile photo, or null when there is none.
    String? photoUrl,
    DataFailure? failure,
    ProfileFieldError? fieldError,
  }) = _ProfileState;
}

/// One list section (education, training, employment, languages, projects, references).
@Freezed(genericArgumentFactories: false)
abstract class SectionListState<T> with _$SectionListState<T> {
  const factory SectionListState({
    @Default(true) bool loading,
    @Default(false) bool saving,
    @Default(false) bool saved,
    @Default([]) List<T> items,
    DataFailure? failure,
    ProfileFieldError? fieldError,
  }) = _SectionListState<T>;
}

@freezed
abstract class CompletenessState with _$CompletenessState {
  const factory CompletenessState({
    @Default(0) int score,
    @Default([]) List<String> missing,
    @Default(false) bool loaded,
  }) = _CompletenessState;
}

@freezed
abstract class CvState with _$CvState {
  const factory CvState({
    String? fileId,
    @Default(false) bool uploading,
    @Default(false) bool uploaded,
    ProfileFieldError? fieldError,
    DataFailure? failure,
  }) = _CvState;
}

/// Another member's profile, as the server allows this person to see it.
@freezed
abstract class MemberProfileState with _$MemberProfileState {
  const factory MemberProfileState({
    @Default(true) bool loading,
    ProfileBundle? bundle,
    DataFailure? failure,
  }) = _MemberProfileState;
}
