import 'package:bloc_test/bloc_test.dart';
import 'package:dawrak/core/errors/failures.dart';
import 'package:dawrak/features/auth/domain/entities/auth_user.dart';
import 'package:dawrak/features/auth/domain/repositories/auth_repository.dart';
import 'package:dawrak/features/auth/domain/usecases/auth_usecases.dart';
import 'package:dawrak/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository repository;

  const user = AuthUser(
    id: '1',
    email: 'yousef@example.com',
    fullName: 'Yousef',
  );

  AuthCubit buildCubit() {
    return AuthCubit(
      repository: repository,
      signIn: SignIn(repository),
      signUp: SignUp(repository),
      verifySignUpOtp: VerifySignUpOtp(repository),
      resendSignUpOtp: ResendSignUpOtp(repository),
      requestPasswordReset: RequestPasswordReset(repository),
      resetPassword: ResetPassword(repository),
      signOut: SignOut(repository),
    );
  }

  setUp(() {
    repository = MockAuthRepository();
    when(() => repository.isConfigured).thenReturn(true);
    when(() => repository.currentUser).thenReturn(null);
    when(() => repository.authStateChanges)
        .thenAnswer((_) => const Stream.empty());
  });

  test('starts unauthenticated without a session', () {
    final cubit = buildCubit();
    expect(cubit.state.status, AuthStatus.unauthenticated);
    expect(cubit.state.canEnterApp, isFalse);
    cubit.close();
  });

  test('restores an existing session on start', () {
    when(() => repository.currentUser).thenReturn(user);
    final cubit = buildCubit();
    expect(cubit.state.status, AuthStatus.authenticated);
    expect(cubit.state.user, user);
    cubit.close();
  });

  blocTest<AuthCubit, AuthState>(
    'sign in success authenticates',
    setUp: () {
      when(
        () => repository.signIn(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => const Right(user));
    },
    build: buildCubit,
    act: (cubit) =>
        cubit.signIn(email: 'yousef@example.com', password: 'secret1'),
    expect: () => [
      isA<AuthState>().having((s) => s.isSubmitting, 'submitting', isTrue),
      isA<AuthState>()
          .having((s) => s.status, 'status', AuthStatus.authenticated)
          .having((s) => s.user, 'user', user)
          .having((s) => s.isSubmitting, 'submitting', isFalse),
    ],
  );

  blocTest<AuthCubit, AuthState>(
    'sign in failure surfaces a localizable kind',
    setUp: () {
      when(
        () => repository.signIn(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer(
        (_) async =>
            const Left(AuthFailure(AuthFailureKind.invalidCredentials)),
      );
    },
    build: buildCubit,
    act: (cubit) =>
        cubit.signIn(email: 'yousef@example.com', password: 'wrong'),
    expect: () => [
      isA<AuthState>().having((s) => s.isSubmitting, 'submitting', isTrue),
      isA<AuthState>()
          .having(
            (s) => s.failureKind,
            'failure',
            AuthFailureKind.invalidCredentials,
          )
          .having((s) => s.status, 'status', AuthStatus.unauthenticated),
    ],
  );

  test('sign up needing verification does not enter the app', () async {
    when(
      () => repository.signUp(
        fullName: any(named: 'fullName'),
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer(
      (_) async =>
          const Right(SignUpResult(user: user, needsVerification: true)),
    );
    final cubit = buildCubit();
    final result = await cubit.signUp(
      fullName: 'Yousef',
      email: 'yousef@example.com',
      password: 'secret1',
    );
    expect(result?.needsVerification, isTrue);
    expect(cubit.state.canEnterApp, isFalse);
    await cubit.close();
  });

  blocTest<AuthCubit, AuthState>(
    'verifying the sign-up code authenticates',
    setUp: () {
      when(
        () => repository.verifySignUpOtp(
          email: any(named: 'email'),
          code: any(named: 'code'),
        ),
      ).thenAnswer((_) async => const Right(user));
    },
    build: buildCubit,
    act: (cubit) =>
        cubit.verifySignUpOtp(email: 'yousef@example.com', code: '123456'),
    expect: () => [
      isA<AuthState>().having((s) => s.isSubmitting, 'submitting', isTrue),
      isA<AuthState>()
          .having((s) => s.status, 'status', AuthStatus.authenticated)
          .having((s) => s.user, 'user', user),
    ],
  );

  blocTest<AuthCubit, AuthState>(
    'wrong code surfaces invalidCode',
    setUp: () {
      when(
        () => repository.verifySignUpOtp(
          email: any(named: 'email'),
          code: any(named: 'code'),
        ),
      ).thenAnswer(
        (_) async => const Left(AuthFailure(AuthFailureKind.invalidCode)),
      );
    },
    build: buildCubit,
    act: (cubit) =>
        cubit.verifySignUpOtp(email: 'yousef@example.com', code: '000000'),
    expect: () => [
      isA<AuthState>().having((s) => s.isSubmitting, 'submitting', isTrue),
      isA<AuthState>().having(
        (s) => s.failureKind,
        'failure',
        AuthFailureKind.invalidCode,
      ),
    ],
  );

  blocTest<AuthCubit, AuthState>(
    'resending a code notifies codeSent',
    setUp: () {
      when(() => repository.resendSignUpOtp(email: any(named: 'email')))
          .thenAnswer((_) async => const Right(unit));
    },
    build: buildCubit,
    act: (cubit) => cubit.resendSignUpOtp(email: 'yousef@example.com'),
    expect: () => [
      isA<AuthState>().having((s) => s.notice, 'notice', AuthNotice.codeSent),
    ],
  );

  blocTest<AuthCubit, AuthState>(
    'password reset returns to sign-in with a notice',
    setUp: () {
      when(
        () => repository.resetPassword(
          email: any(named: 'email'),
          code: any(named: 'code'),
          newPassword: any(named: 'newPassword'),
        ),
      ).thenAnswer((_) async => const Right(unit));
    },
    build: buildCubit,
    act: (cubit) => cubit.resetPassword(
      email: 'yousef@example.com',
      code: '123456',
      newPassword: 'new-secret',
    ),
    expect: () => [
      isA<AuthState>().having((s) => s.isSubmitting, 'submitting', isTrue),
      isA<AuthState>()
          .having((s) => s.status, 'status', AuthStatus.unauthenticated)
          .having((s) => s.isSubmitting, 'submitting', isFalse),
      isA<AuthState>().having(
        (s) => s.notice,
        'notice',
        AuthNotice.passwordUpdated,
      ),
    ],
  );

  blocTest<AuthCubit, AuthState>(
    'guest mode enters the app and can exit',
    build: buildCubit,
    act: (cubit) async {
      cubit.continueAsGuest();
      cubit.exitGuest();
    },
    expect: () => [
      isA<AuthState>().having((s) => s.status, 'status', AuthStatus.guest),
      isA<AuthState>().having(
        (s) => s.status,
        'status',
        AuthStatus.unauthenticated,
      ),
    ],
  );

  blocTest<AuthCubit, AuthState>(
    'sign out clears the user',
    setUp: () {
      when(() => repository.currentUser).thenReturn(user);
      when(() => repository.signOut())
          .thenAnswer((_) async => const Right(unit));
    },
    build: buildCubit,
    act: (cubit) => cubit.signOut(),
    expect: () => [
      isA<AuthState>()
          .having((s) => s.status, 'status', AuthStatus.unauthenticated)
          .having((s) => s.user, 'user', isNull),
    ],
  );
}
