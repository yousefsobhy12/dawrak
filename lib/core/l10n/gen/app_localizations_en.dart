// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Dawrak';

  @override
  String get tagline => 'Book your clinic appointment with ease';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get signInSubtitle => 'Sign in to manage your appointments';

  @override
  String get email => 'Email';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get signIn => 'Sign in';

  @override
  String get forgotPassword => 'Forgot your password?';

  @override
  String get noAccount => 'New to Dawrak?';

  @override
  String get createAccount => 'Create account';

  @override
  String get signUpTitle => 'Create your account';

  @override
  String get signUpSubtitle => 'Book appointments and follow them in one place';

  @override
  String get fullName => 'Full name';

  @override
  String get fullNameHint => 'Enter your full name';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get alreadyAccount => 'Already have an account?';

  @override
  String get verifyTitle => 'Verify your email';

  @override
  String verifySubtitle(String email) {
    return 'We sent a 6-digit code to $email';
  }

  @override
  String get verificationCode => 'Verification code';

  @override
  String get verify => 'Verify';

  @override
  String get resendCode => 'Resend code';

  @override
  String resendIn(int seconds) {
    return 'Resend in ${seconds}s';
  }

  @override
  String get codeSent => 'A new code was sent to your email';

  @override
  String get forgotTitle => 'Reset your password';

  @override
  String get forgotSubtitle =>
      'Enter your email and we will send you a 6-digit code';

  @override
  String get sendCode => 'Send code';

  @override
  String get resetTitle => 'Set a new password';

  @override
  String resetSubtitle(String email) {
    return 'Enter the code sent to $email and choose a new password';
  }

  @override
  String get newPassword => 'New password';

  @override
  String get resetPassword => 'Save new password';

  @override
  String get passwordUpdated =>
      'Your password was updated. Sign in with it now.';

  @override
  String get backToSignIn => 'Back to sign in';

  @override
  String get continueAsGuest => 'Browse as guest';

  @override
  String get guestBanner =>
      'You are browsing as a guest. Sign in to book an appointment.';

  @override
  String get serviceNotConfigured =>
      'The service is not configured yet. You can still browse the app as a guest.';

  @override
  String get signOut => 'Sign out';

  @override
  String get exitGuest => 'Exit guest mode';

  @override
  String get home => 'Home';

  @override
  String get myBookings => 'My bookings';

  @override
  String get account => 'Account';

  @override
  String greeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get guestName => 'Guest';

  @override
  String get homePlaceholderTitle => 'Doctors and specialties are coming next';

  @override
  String get homePlaceholderBody =>
      'This is the Dawrak home shell. Browsing specialties and doctors arrives in the next session.';

  @override
  String get bookingsPlaceholderTitle => 'No bookings yet';

  @override
  String get bookingsPlaceholderBody =>
      'Your upcoming and past appointments will appear here.';

  @override
  String get language => 'Language';

  @override
  String get arabic => 'العربية';

  @override
  String get english => 'English';

  @override
  String get theme => 'Appearance';

  @override
  String get lightTheme => 'Light';

  @override
  String get darkTheme => 'Dark';

  @override
  String signedInAs(String email) {
    return 'Signed in as $email';
  }

  @override
  String get guestMode => 'Guest mode';

  @override
  String get nameRequired => 'Please enter your name';

  @override
  String get emailRequired => 'Please enter your email';

  @override
  String get emailInvalid => 'Please enter a valid email address';

  @override
  String get passwordRequired => 'Please enter your password';

  @override
  String get passwordTooShort => 'Password must be at least 6 characters';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get codeRequired => 'Please enter the verification code';

  @override
  String get codeInvalid => 'The code must be 6 digits';

  @override
  String get errorInvalidCredentials => 'Incorrect email or password';

  @override
  String get errorEmailNotConfirmed =>
      'Your email is not verified yet. Enter the code we sent you.';

  @override
  String get errorUserExists => 'An account with this email already exists';

  @override
  String get errorWeakPassword =>
      'This password is too weak. Choose a stronger one.';

  @override
  String get errorInvalidCode =>
      'The code is incorrect. Check it and try again.';

  @override
  String get errorExpiredCode => 'The code has expired. Request a new one.';

  @override
  String get errorRateLimit =>
      'Too many attempts. Wait a little and try again.';

  @override
  String get errorNetwork =>
      'Connection problem. Check your internet and try again.';

  @override
  String get errorNotConfigured => 'The service is not configured yet';

  @override
  String get errorUnknown => 'Something went wrong. Please try again.';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get total => 'Total';

  @override
  String get confirmBooking => 'Confirm booking';

  @override
  String get currencyEgp => 'EGP';
}
