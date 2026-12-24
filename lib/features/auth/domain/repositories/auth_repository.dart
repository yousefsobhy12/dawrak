import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/auth_user.dart';

abstract interface class AuthRepository {
  /// False when the app was started without the Supabase dart-defines;
  /// every operation then fails with [AuthFailureKind.notConfigured]
  /// while the UI still renders for browsing and visual testing.
  bool get isConfigured;

  AuthUser? get currentUser;

  Stream<AuthUser?> get authStateChanges;

  Future<Either<Failure, AuthUser>> signIn({
    required String email,
    required String password,
  });

  Future<Either<Failure, SignUpResult>> signUp({
    required String fullName,
    required String email,
    required String password,
  });

  Future<Either<Failure, AuthUser?>> verifySignUpOtp({
    required String email,
    required String code,
  });

  Future<Either<Failure, Unit>> resendSignUpOtp({required String email});

  Future<Either<Failure, Unit>> requestPasswordReset({required String email});

  /// Verifies the recovery code and sets the new password in one flow.
  Future<Either<Failure, Unit>> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  });

  Future<Either<Failure, Unit>> signOut();
}
