import 'package:equatable/equatable.dart';

/// Why an auth operation failed, in terms the UI can localize.
///
/// The data layer maps backend errors onto these kinds so raw backend
/// messages never reach the user.
enum AuthFailureKind {
  invalidCredentials,
  emailNotConfirmed,
  userAlreadyExists,
  weakPassword,
  invalidCode,
  expiredCode,
  rateLimited,
  network,
  notConfigured,
  unknown,
}

sealed class Failure extends Equatable {
  const Failure();

  @override
  List<Object?> get props => [];
}

final class AuthFailure extends Failure {
  const AuthFailure(this.kind);

  final AuthFailureKind kind;

  @override
  List<Object?> get props => [kind];
}
