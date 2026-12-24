import 'package:equatable/equatable.dart';

final class AuthUser extends Equatable {
  const AuthUser({required this.id, required this.email, this.fullName});

  final String id;
  final String email;
  final String? fullName;

  String get displayName {
    final name = fullName?.trim();
    if (name != null && name.isNotEmpty) return name;
    return email.split('@').first;
  }

  @override
  List<Object?> get props => [id, email, fullName];
}

/// Outcome of a sign-up attempt: either a session already exists, or
/// the email still needs its 6-digit verification code.
final class SignUpResult extends Equatable {
  const SignUpResult({this.user, required this.needsVerification});

  final AuthUser? user;
  final bool needsVerification;

  @override
  List<Object?> get props => [user, needsVerification];
}
