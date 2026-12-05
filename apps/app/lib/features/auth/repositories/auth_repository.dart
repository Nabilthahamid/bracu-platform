import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../models/auth_models.dart';

/// The only code that talks to Supabase Auth.
abstract class AuthRepository {
  SessionUser? get currentUser;
  Stream<SessionUser?> authChanges();
  Future<SessionUser> signIn({required String email, required String password});

  /// Returns true when the person must confirm their email before signing in.
  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
  });
  Future<void> signOut();

  /// Emails a reset link. Always completes the same way, so it cannot reveal who has an account.
  Future<void> sendPasswordReset(String email);

  /// Fires when the person opens a reset link and may now choose a new password.
  Stream<void> recoveryEvents();
  Future<void> updatePassword(String newPassword);
}

/// Maps a Supabase error to a [AuthFailure]. Pure, so it can be unit tested.
AuthFailure mapAuthError(Object error) {
  if (error is AuthRetryableFetchException) return AuthFailure.network;
  if (error is AuthException) {
    switch (error.code) {
      case 'invalid_credentials':
        return AuthFailure.invalidCredentials;
      case 'email_not_confirmed':
        return AuthFailure.emailNotConfirmed;
      case 'weak_password':
        return AuthFailure.passwordWeak;
      case 'user_already_exists':
      case 'email_exists':
        return AuthFailure.emailTaken;
    }
    // Our database trigger refuses non-BRACU addresses; GoTrue reports it this way.
    if (error.message.contains('Database error saving new user') ||
        error.message.contains('only BRACU email addresses')) {
      return AuthFailure.notBracuEmail;
    }
  }
  return AuthFailure.unknown;
}

SessionUser? _toUser(User? u) => u == null
    ? null
    : SessionUser(
        id: u.id,
        email: u.email ?? '',
        emailConfirmed: u.emailConfirmedAt != null,
      );

class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._client);
  final SupabaseClient _client;

  @override
  SessionUser? get currentUser => _toUser(_client.auth.currentUser);

  @override
  Stream<SessionUser?> authChanges() =>
      _client.auth.onAuthStateChange.map((e) => _toUser(e.session?.user));

  @override
  Future<SessionUser> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final res = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      final user = _toUser(res.user);
      if (user == null) throw const AuthFailureException(AuthFailure.unknown);
      return user;
    } on AuthFailureException {
      rethrow;
    } catch (e) {
      throw AuthFailureException(mapAuthError(e));
    }
  }

  @override
  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      final res = await _client.auth.signUp(
        email: email,
        password: password,
        data: {'full_name': fullName},
      );
      return res.session == null; // no session means "confirm your email first"
    } catch (e) {
      throw AuthFailureException(mapAuthError(e));
    }
  }

  @override
  Future<void> signOut() => _client.auth.signOut();

  @override
  Future<void> sendPasswordReset(String email) async {
    try {
      await _client.auth.resetPasswordForEmail(email);
    } catch (e) {
      final f = mapAuthError(e);
      if (f == AuthFailure.network) throw AuthFailureException(f);
      // Any other answer is hidden on purpose: the screen says "if the address exists...".
    }
  }

  @override
  Stream<void> recoveryEvents() => _client.auth.onAuthStateChange
      .where((e) => e.event == AuthChangeEvent.passwordRecovery)
      .map((_) {});

  @override
  Future<void> updatePassword(String newPassword) async {
    try {
      await _client.auth.updateUser(UserAttributes(password: newPassword));
    } catch (e) {
      throw AuthFailureException(mapAuthError(e));
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => SupabaseAuthRepository(ref.watch(supabaseClientProvider)),
);
