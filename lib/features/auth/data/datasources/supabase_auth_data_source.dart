import 'dart:async';
import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart' hide AuthUser;

import '../../../../core/errors/failures.dart';
import '../../domain/entities/auth_user.dart';

/// Talks to Supabase Auth. Email confirmation and password recovery
/// use 6-digit codes only — never confirmation links.
abstract interface class AuthDataSource {
  AuthUser? get currentUser;
  Stream<AuthUser?> get authStateChanges;
  Future<AuthUser> signIn({required String email, required String password});
  Future<SignUpResult> signUp({
    required String fullName,
    required String email,
    required String password,
  });
  Future<AuthUser?> verifySignUpOtp({
    required String email,
    required String code,
  });
  Future<void> resendSignUpOtp({required String email});
  Future<void> requestPasswordReset({required String email});
  Future<void> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  });
  Future<void> signOut();
}

final class SupabaseAuthDataSource implements AuthDataSource {
  SupabaseAuthDataSource(this._client);

  /// Null when the app started without the Supabase dart-defines.
  final SupabaseClient? _client;

  GoTrueClient get _auth {
    final client = _client;
    if (client == null) {
      throw const AuthFailure(AuthFailureKind.notConfigured);
    }
    return client.auth;
  }

  @override
  AuthUser? get currentUser {
    final user = _client?.auth.currentUser;
    return user == null ? null : _toAuthUser(user);
  }

  @override
  Stream<AuthUser?> get authStateChanges {
    final client = _client;
    if (client == null) return const Stream.empty();
    return client.auth.onAuthStateChange.map(
      (state) =>
          state.session?.user == null ? null : _toAuthUser(state.session!.user),
    );
  }

  @override
  Future<AuthUser> signIn({
    required String email,
    required String password,
  }) async {
    final response = await _auth.signInWithPassword(
      email: email,
      password: password,
    );
    final user = response.user;
    if (user == null) {
      throw const AuthFailure(AuthFailureKind.invalidCredentials);
    }
    return _toAuthUser(user);
  }

  @override
  Future<SignUpResult> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final response = await _auth.signUp(
      email: email,
      password: password,
      data: {'full_name': fullName},
    );
    final user = response.user;
    final hasSession = response.session != null;
    return SignUpResult(
      user: user == null ? null : _toAuthUser(user),
      needsVerification: !hasSession,
    );
  }

  @override
  Future<AuthUser?> verifySignUpOtp({
    required String email,
    required String code,
  }) async {
    final response = await _auth.verifyOTP(
      email: email,
      token: code,
      type: OtpType.signup,
    );
    final user = response.user;
    return user == null ? null : _toAuthUser(user);
  }

  @override
  Future<void> resendSignUpOtp({required String email}) async {
    await _auth.resend(type: OtpType.signup, email: email);
  }

  @override
  Future<void> requestPasswordReset({required String email}) async {
    await _auth.resetPasswordForEmail(email);
  }

  @override
  Future<void> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    await _auth.verifyOTP(email: email, token: code, type: OtpType.recovery);
    await _auth.updateUser(UserAttributes(password: newPassword));
    // End the recovery session so the user signs in with the new
    // password, which also proves it works.
    await _auth.signOut();
  }

  @override
  Future<void> signOut() => _auth.signOut();

  AuthUser _toAuthUser(User user) {
    return AuthUser(
      id: user.id,
      email: user.email ?? '',
      fullName: user.userMetadata?['full_name'] as String?,
    );
  }
}

/// Maps backend errors onto localizable failure kinds so raw backend
/// messages never reach the user.
AuthFailure mapAuthError(Object error) {
  if (error is AuthFailure) return error;
  if (error is SocketException || error is TimeoutException) {
    return const AuthFailure(AuthFailureKind.network);
  }
  if (error is AuthException) {
    final code = (error.code ?? '').toLowerCase();
    final message = error.message.toLowerCase();
    final status = error.statusCode;

    bool has(String needle) =>
        code.contains(needle) || message.contains(needle);

    if (has('invalid_credentials') || has('invalid login credentials')) {
      return const AuthFailure(AuthFailureKind.invalidCredentials);
    }
    if (has('email_not_confirmed') || has('email not confirmed')) {
      return const AuthFailure(AuthFailureKind.emailNotConfirmed);
    }
    if (has('user_already_exists') ||
        has('already registered') ||
        has('already exists')) {
      return const AuthFailure(AuthFailureKind.userAlreadyExists);
    }
    if (has('weak_password') || has('password should be')) {
      return const AuthFailure(AuthFailureKind.weakPassword);
    }
    if (has('otp_expired') || has('token has expired')) {
      return const AuthFailure(AuthFailureKind.expiredCode);
    }
    if (has('otp') || has('token') || has('code')) {
      return const AuthFailure(AuthFailureKind.invalidCode);
    }
    if (status == '429' || has('rate limit') || has('too many')) {
      return const AuthFailure(AuthFailureKind.rateLimited);
    }
    if (error is AuthRetryableFetchException) {
      return const AuthFailure(AuthFailureKind.network);
    }
  }
  return const AuthFailure(AuthFailureKind.unknown);
}
