import 'dart:io';

import 'package:dawrak/core/errors/failures.dart';
import 'package:dawrak/features/auth/data/datasources/supabase_auth_data_source.dart';
import 'package:dawrak/features/auth/presentation/validators.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthUser;

void main() {
  group('AuthValidators', () {
    test('accepts a normal email and rejects broken ones', () {
      expect(AuthValidators.isValidEmail('yousef@example.com'), isTrue);
      expect(AuthValidators.isValidEmail('yousef@'), isFalse);
      expect(AuthValidators.isValidEmail('not-an-email'), isFalse);
      expect(AuthValidators.isValidEmail(''), isFalse);
    });

    test('password needs at least 6 characters', () {
      expect(AuthValidators.isValidPassword('12345'), isFalse);
      expect(AuthValidators.isValidPassword('123456'), isTrue);
    });

    test('code must be exactly 6 digits', () {
      expect(AuthValidators.isValidCode('123456'), isTrue);
      expect(AuthValidators.isValidCode('12345'), isFalse);
      expect(AuthValidators.isValidCode('12345a'), isFalse);
      expect(AuthValidators.isValidCode('1234567'), isFalse);
    });
  });

  group('mapAuthError', () {
    test('maps invalid credentials', () {
      final failure = mapAuthError(
        const AuthException(
          'Invalid login credentials',
          code: 'invalid_credentials',
        ),
      );
      expect(failure.kind, AuthFailureKind.invalidCredentials);
    });

    test('maps unconfirmed email', () {
      final failure = mapAuthError(
        const AuthException('Email not confirmed', code: 'email_not_confirmed'),
      );
      expect(failure.kind, AuthFailureKind.emailNotConfirmed);
    });

    test('maps expired and invalid codes separately', () {
      expect(
        mapAuthError(
          const AuthException('Token has expired', code: 'otp_expired'),
        ).kind,
        AuthFailureKind.expiredCode,
      );
      expect(
        mapAuthError(const AuthException('Invalid OTP', code: 'otp_invalid'))
            .kind,
        AuthFailureKind.invalidCode,
      );
    });

    test('maps rate limiting and network failures', () {
      expect(
        mapAuthError(
          const AuthException('Too many requests', statusCode: '429'),
        ).kind,
        AuthFailureKind.rateLimited,
      );
      expect(
        mapAuthError(const SocketException('offline')).kind,
        AuthFailureKind.network,
      );
    });

    test('passes through not-configured and falls back to unknown', () {
      expect(
        mapAuthError(const AuthFailure(AuthFailureKind.notConfigured)).kind,
        AuthFailureKind.notConfigured,
      );
      expect(mapAuthError(Exception('boom')).kind, AuthFailureKind.unknown);
    });
  });
}
