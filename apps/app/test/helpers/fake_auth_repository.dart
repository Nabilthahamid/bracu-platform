import 'dart:async';

import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';

/// In-memory stand-in for Supabase Auth.
class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({this.user});

  SessionUser? user;
  AuthFailure? failNextWith;
  bool signUpNeedsConfirmation = true;
  final calls = <String>[];
  final _changes = StreamController<SessionUser?>.broadcast();
  final _recovery = StreamController<void>.broadcast();

  void triggerRecovery() => _recovery.add(null);

  @override
  SessionUser? get currentUser => user;

  @override
  Stream<SessionUser?> authChanges() => _changes.stream;

  @override
  Future<SessionUser> signIn({
    required String email,
    required String password,
  }) async {
    calls.add('signIn:$email');
    if (failNextWith != null) throw AuthFailureException(failNextWith!);
    user = SessionUser(id: 'u1', email: email, emailConfirmed: true);
    _changes.add(user);
    return user!;
  }

  @override
  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    calls.add('signUp:$email:$fullName');
    if (failNextWith != null) throw AuthFailureException(failNextWith!);
    return signUpNeedsConfirmation;
  }

  @override
  Future<void> signOut() async {
    calls.add('signOut');
    user = null;
    _changes.add(null);
  }

  @override
  Future<void> sendPasswordReset(String email) async {
    calls.add('reset:$email');
    if (failNextWith != null) throw AuthFailureException(failNextWith!);
  }

  @override
  Stream<void> recoveryEvents() => _recovery.stream;

  @override
  Future<void> updatePassword(String newPassword) async {
    calls.add('updatePassword');
    if (failNextWith != null) throw AuthFailureException(failNextWith!);
  }
}
