import 'package:fpdart/fpdart.dart';

import '../../../../core/config/supabase_config.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/supabase_auth_data_source.dart';

final class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._dataSource);

  final AuthDataSource _dataSource;

  @override
  bool get isConfigured => SupabaseConfig.isConfigured;

  @override
  AuthUser? get currentUser => _dataSource.currentUser;

  @override
  Stream<AuthUser?> get authStateChanges => _dataSource.authStateChanges;

  Future<Either<Failure, T>> _guard<T>(Future<T> Function() run) async {
    try {
      return Right(await run());
    } catch (error) {
      return Left(mapAuthError(error));
    }
  }

  @override
  Future<Either<Failure, AuthUser>> signIn({
    required String email,
    required String password,
  }) {
    return _guard(() => _dataSource.signIn(email: email, password: password));
  }

  @override
  Future<Either<Failure, SignUpResult>> signUp({
    required String fullName,
    required String email,
    required String password,
  }) {
    return _guard(
      () => _dataSource.signUp(
        fullName: fullName,
        email: email,
        password: password,
      ),
    );
  }

  @override
  Future<Either<Failure, AuthUser?>> verifySignUpOtp({
    required String email,
    required String code,
  }) {
    return _guard(() => _dataSource.verifySignUpOtp(email: email, code: code));
  }

  @override
  Future<Either<Failure, Unit>> resendSignUpOtp({required String email}) {
    return _guard(() async {
      await _dataSource.resendSignUpOtp(email: email);
      return unit;
    });
  }

  @override
  Future<Either<Failure, Unit>> requestPasswordReset({required String email}) {
    return _guard(() async {
      await _dataSource.requestPasswordReset(email: email);
      return unit;
    });
  }

  @override
  Future<Either<Failure, Unit>> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) {
    return _guard(() async {
      await _dataSource.resetPassword(
        email: email,
        code: code,
        newPassword: newPassword,
      );
      return unit;
    });
  }

  @override
  Future<Either<Failure, Unit>> signOut() {
    return _guard(() async {
      await _dataSource.signOut();
      return unit;
    });
  }
}
