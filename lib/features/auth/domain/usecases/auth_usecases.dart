import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

final class SignIn {
  const SignIn(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, AuthUser>> call({
    required String email,
    required String password,
  }) {
    return _repository.signIn(email: email.trim(), password: password);
  }
}

final class SignUp {
  const SignUp(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, SignUpResult>> call({
    required String fullName,
    required String email,
    required String password,
  }) {
    return _repository.signUp(
      fullName: fullName.trim(),
      email: email.trim(),
      password: password,
    );
  }
}

final class VerifySignUpOtp {
  const VerifySignUpOtp(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, AuthUser?>> call({
    required String email,
    required String code,
  }) {
    return _repository.verifySignUpOtp(email: email.trim(), code: code.trim());
  }
}

final class ResendSignUpOtp {
  const ResendSignUpOtp(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, Unit>> call({required String email}) {
    return _repository.resendSignUpOtp(email: email.trim());
  }
}

final class RequestPasswordReset {
  const RequestPasswordReset(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, Unit>> call({required String email}) {
    return _repository.requestPasswordReset(email: email.trim());
  }
}

final class ResetPassword {
  const ResetPassword(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, Unit>> call({
    required String email,
    required String code,
    required String newPassword,
  }) {
    return _repository.resetPassword(
      email: email.trim(),
      code: code.trim(),
      newPassword: newPassword,
    );
  }
}

final class SignOut {
  const SignOut(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, Unit>> call() => _repository.signOut();
}
