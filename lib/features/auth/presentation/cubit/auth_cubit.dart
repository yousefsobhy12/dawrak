import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/auth_usecases.dart';

enum AuthStatus { unknown, unauthenticated, authenticated, guest }

enum AuthNotice { codeSent, passwordUpdated }

final class AuthState extends Equatable {
  const AuthState({
    this.status = AuthStatus.unknown,
    this.user,
    this.isSubmitting = false,
    this.failureKind,
    this.failureTick = 0,
    this.notice,
    this.noticeTick = 0,
  });

  final AuthStatus status;
  final AuthUser? user;
  final bool isSubmitting;

  /// Last failure to surface, with a tick so the same failure twice
  /// still notifies listeners.
  final AuthFailureKind? failureKind;
  final int failureTick;

  final AuthNotice? notice;
  final int noticeTick;

  bool get isSignedIn => status == AuthStatus.authenticated && user != null;
  bool get canEnterApp => isSignedIn || status == AuthStatus.guest;

  AuthState copyWith({
    AuthStatus? status,
    AuthUser? user,
    bool clearUser = false,
    bool? isSubmitting,
    AuthFailureKind? failureKind,
    bool clearFailure = false,
    int? failureTick,
    AuthNotice? notice,
    bool clearNotice = false,
    int? noticeTick,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: clearUser ? null : (user ?? this.user),
      isSubmitting: isSubmitting ?? this.isSubmitting,
      failureKind: clearFailure ? null : (failureKind ?? this.failureKind),
      failureTick: failureTick ?? this.failureTick,
      notice: clearNotice ? null : (notice ?? this.notice),
      noticeTick: noticeTick ?? this.noticeTick,
    );
  }

  @override
  List<Object?> get props => [
    status,
    user,
    isSubmitting,
    failureKind,
    failureTick,
    notice,
    noticeTick,
  ];
}

final class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required this._repository,
    required this._signIn,
    required this._signUp,
    required this._verifySignUpOtp,
    required this._resendSignUpOtp,
    required this._requestPasswordReset,
    required this._resetPassword,
    required this._signOut,
  }) : super(const AuthState()) {
    _subscription = _repository.authStateChanges.listen(_onSessionChanged);
    final user = _repository.currentUser;
    emit(
      user == null
          ? state.copyWith(status: AuthStatus.unauthenticated)
          : state.copyWith(status: AuthStatus.authenticated, user: user),
    );
  }

  final AuthRepository _repository;
  final SignIn _signIn;
  final SignUp _signUp;
  final VerifySignUpOtp _verifySignUpOtp;
  final ResendSignUpOtp _resendSignUpOtp;
  final RequestPasswordReset _requestPasswordReset;
  final ResetPassword _resetPassword;
  final SignOut _signOut;

  late final StreamSubscription<AuthUser?> _subscription;

  bool get isConfigured => _repository.isConfigured;

  void _onSessionChanged(AuthUser? user) {
    if (isClosed) return;
    if (user != null) {
      emit(state.copyWith(status: AuthStatus.authenticated, user: user));
    } else if (state.status == AuthStatus.authenticated) {
      emit(state.copyWith(status: AuthStatus.unauthenticated, clearUser: true));
    }
  }

  void _fail(Failure failure) {
    final kind = failure is AuthFailure
        ? failure.kind
        : AuthFailureKind.unknown;
    emit(
      state.copyWith(
        isSubmitting: false,
        failureKind: kind,
        clearNotice: true,
        failureTick: state.failureTick + 1,
      ),
    );
  }

  void _notify(AuthNotice notice) {
    emit(
      state.copyWith(
        notice: notice,
        clearFailure: true,
        noticeTick: state.noticeTick + 1,
      ),
    );
  }

  Future<bool> signIn({required String email, required String password}) async {
    emit(state.copyWith(isSubmitting: true));
    final result = await _signIn(email: email, password: password);
    return result.fold(
      (failure) {
        _fail(failure);
        return false;
      },
      (user) {
        emit(
          state.copyWith(
            status: AuthStatus.authenticated,
            user: user,
            isSubmitting: false,
          ),
        );
        return true;
      },
    );
  }

  /// Returns the sign-up outcome, or null when it failed (the failure
  /// is in the state). A result with needsVerification means the UI
  /// should open the code screen for that email.
  Future<SignUpResult?> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(isSubmitting: true));
    final result = await _signUp(
      fullName: fullName,
      email: email,
      password: password,
    );
    return result.fold(
      (failure) {
        _fail(failure);
        return null;
      },
      (outcome) {
        emit(
          state.copyWith(
            isSubmitting: false,
            status: outcome.needsVerification
                ? state.status
                : AuthStatus.authenticated,
            user: outcome.user,
          ),
        );
        return outcome;
      },
    );
  }

  Future<bool> verifySignUpOtp({
    required String email,
    required String code,
  }) async {
    emit(state.copyWith(isSubmitting: true));
    final result = await _verifySignUpOtp(email: email, code: code);
    return result.fold(
      (failure) {
        _fail(failure);
        return false;
      },
      (user) {
        emit(
          state.copyWith(
            isSubmitting: false,
            status: user == null
                ? AuthStatus.unauthenticated
                : AuthStatus.authenticated,
            user: user,
            clearUser: user == null,
          ),
        );
        return true;
      },
    );
  }

  Future<bool> resendSignUpOtp({required String email}) async {
    final result = await _resendSignUpOtp(email: email);
    return result.fold(
      (failure) {
        _fail(failure);
        return false;
      },
      (_) {
        _notify(AuthNotice.codeSent);
        return true;
      },
    );
  }

  Future<bool> requestPasswordReset({required String email}) async {
    emit(state.copyWith(isSubmitting: true));
    final result = await _requestPasswordReset(email: email);
    return result.fold(
      (failure) {
        _fail(failure);
        return false;
      },
      (_) {
        emit(state.copyWith(isSubmitting: false));
        return true;
      },
    );
  }

  Future<bool> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    emit(state.copyWith(isSubmitting: true));
    final result = await _resetPassword(
      email: email,
      code: code,
      newPassword: newPassword,
    );
    return result.fold(
      (failure) {
        _fail(failure);
        return false;
      },
      (_) {
        emit(
          state.copyWith(
            isSubmitting: false,
            status: AuthStatus.unauthenticated,
            clearUser: true,
          ),
        );
        _notify(AuthNotice.passwordUpdated);
        return true;
      },
    );
  }

  Future<void> signOut() async {
    await _signOut();
    emit(state.copyWith(status: AuthStatus.unauthenticated, clearUser: true));
  }

  void continueAsGuest() {
    emit(state.copyWith(status: AuthStatus.guest, clearUser: true));
  }

  void exitGuest() {
    emit(state.copyWith(status: AuthStatus.unauthenticated));
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}
