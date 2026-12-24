import '../../../core/errors/failures.dart';
import '../../../core/l10n/gen/app_localizations.dart';

extension AuthFailureL10n on AuthFailureKind {
  String message(AppLocalizations l10n) {
    return switch (this) {
      AuthFailureKind.invalidCredentials => l10n.errorInvalidCredentials,
      AuthFailureKind.emailNotConfirmed => l10n.errorEmailNotConfirmed,
      AuthFailureKind.userAlreadyExists => l10n.errorUserExists,
      AuthFailureKind.weakPassword => l10n.errorWeakPassword,
      AuthFailureKind.invalidCode => l10n.errorInvalidCode,
      AuthFailureKind.expiredCode => l10n.errorExpiredCode,
      AuthFailureKind.rateLimited => l10n.errorRateLimit,
      AuthFailureKind.network => l10n.errorNetwork,
      AuthFailureKind.notConfigured => l10n.errorNotConfigured,
      AuthFailureKind.unknown => l10n.errorUnknown,
    };
  }
}
