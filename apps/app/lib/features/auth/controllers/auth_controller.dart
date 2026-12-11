import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/auth_models.dart';
import '../repositories/auth_repository.dart';
import 'auth_validators.dart';

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() {
    final repo = ref.watch(authRepositoryProvider);
    final sub = repo.authChanges().listen((user) {
      state = state.copyWith(user: user, busy: false);
    });
    final rec = repo.recoveryEvents().listen((_) {
      state = state.copyWith(recovery: true, failure: null, notice: null);
    });
    ref.onDispose(sub.cancel);
    ref.onDispose(rec.cancel);
    return AuthState(user: repo.currentUser);
  }

  AuthRepository get _repo => ref.read(authRepositoryProvider);

  void clearMessages() => state = state.copyWith(failure: null, notice: null);

  Future<void> signIn(String email, String password) async {
    final bad = validateEmail(email);
    if (bad != null) return _fail(bad);
    if (password.isEmpty) return _fail(AuthFailure.invalidCredentials);
    state = state.copyWith(busy: true, failure: null, notice: null);
    try {
      final user = await _repo.signIn(email: email.trim(), password: password);
      state = state.copyWith(user: user, busy: false);
    } on AuthFailureException catch (e) {
      _fail(e.failure);
    }
  }

  Future<void> signUp(String fullName, String email, String password) async {
    if (fullName.trim().isEmpty) return _fail(AuthFailure.nameRequired);
    final badEmail = validateSignUpEmail(email);
    if (badEmail != null) return _fail(badEmail);
    final badPassword = validatePassword(password);
    if (badPassword != null) return _fail(badPassword);
    state = state.copyWith(busy: true, failure: null, notice: null);
    try {
      final needsConfirmation = await _repo.signUp(
        email: email.trim(),
        password: password,
        fullName: fullName.trim(),
      );
      state = state.copyWith(
        busy: false,
        notice: needsConfirmation ? AuthNotice.checkEmail : null,
      );
    } on AuthFailureException catch (e) {
      _fail(e.failure);
    }
  }

  Future<void> requestPasswordReset(String email) async {
    final bad = validateEmail(email);
    if (bad != null) return _fail(bad);
    state = state.copyWith(busy: true, failure: null, notice: null);
    try {
      await _repo.sendPasswordReset(email.trim());
      state = state.copyWith(busy: false, notice: AuthNotice.resetEmailSent);
    } on AuthFailureException catch (e) {
      _fail(e.failure);
    }
  }

  Future<void> setNewPassword(String password) async {
    final bad = validatePassword(password);
    if (bad != null) return _fail(bad);
    state = state.copyWith(busy: true, failure: null, notice: null);
    try {
      await _repo.updatePassword(password);
      state = state.copyWith(
        busy: false,
        recovery: false,
        notice: AuthNotice.passwordUpdated,
      );
    } on AuthFailureException catch (e) {
      _fail(e.failure);
    }
  }

  Future<void> signOut() async {
    await _repo.signOut();
    // signing out replaces every provider, possibly before this line runs
    if (!ref.mounted) return;
    state = state.copyWith(
      user: null,
      recovery: false,
      failure: null,
      notice: null,
    );
  }

  void _fail(AuthFailure failure) =>
      state = state.copyWith(busy: false, failure: failure, notice: null);
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);
