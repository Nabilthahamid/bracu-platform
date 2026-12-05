import '../models/auth_models.dart';

/// Friendly early checks. The database repeats them; these only save a round trip.
final _bracuEmail = RegExp(
  r'^[^@\s]+@(g\.)?bracu\.ac\.bd$',
  caseSensitive: false,
);
final _anyEmail = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

AuthFailure? validateEmail(String email) {
  final e = email.trim();
  if (!_anyEmail.hasMatch(e)) return AuthFailure.emailInvalid;
  return null;
}

/// Sign-up only: must be a BRACU address.
AuthFailure? validateSignUpEmail(String email) {
  final basic = validateEmail(email);
  if (basic != null) return basic;
  return _bracuEmail.hasMatch(email.trim()) ? null : AuthFailure.notBracuEmail;
}

/// At least 10 characters with a lower-case letter, an upper-case letter and a digit.
/// Matches supabase/config.jsonc.
AuthFailure? validatePassword(String password) {
  final ok =
      password.length >= 10 &&
      RegExp(r'[a-z]').hasMatch(password) &&
      RegExp(r'[A-Z]').hasMatch(password) &&
      RegExp(r'[0-9]').hasMatch(password);
  return ok ? null : AuthFailure.passwordWeak;
}
