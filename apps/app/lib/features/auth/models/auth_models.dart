import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_models.freezed.dart';

/// The signed-in person, as far as the app needs to know.
@freezed
abstract class SessionUser with _$SessionUser {
  const factory SessionUser({
    required String id,
    required String email,
    @Default(false) bool emailConfirmed,
  }) = _AuthUser;
}

/// Reasons a sign-in or sign-up can fail. The View turns these into translated text.
enum AuthFailure {
  emailInvalid,
  notBracuEmail,
  passwordWeak,
  nameRequired,
  invalidCredentials,
  emailNotConfirmed,
  emailTaken,
  network,
  unknown,
}

/// Something worth telling the user after a successful action.
enum AuthNotice { checkEmail, resetEmailSent, passwordUpdated }

/// Typed error thrown by a repository.
class AuthFailureException implements Exception {
  const AuthFailureException(this.failure);
  final AuthFailure failure;

  @override
  String toString() => 'AuthFailureException($failure)';
}

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    SessionUser? user,
    @Default(false) bool busy,
    @Default(false) bool recovery,
    AuthFailure? failure,
    AuthNotice? notice,
  }) = _AuthState;
}
