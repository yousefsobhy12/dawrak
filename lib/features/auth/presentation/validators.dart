/// Pure input checks for the auth forms; pages map them to localized
/// messages.
abstract final class AuthValidators {
  static final RegExp _emailPattern = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );
  static final RegExp _codePattern = RegExp(r'^[0-9]{6}$');

  static bool isValidEmail(String value) =>
      _emailPattern.hasMatch(value.trim());

  static bool isValidPassword(String value) => value.length >= 6;

  static bool isValidCode(String value) => _codePattern.hasMatch(value.trim());
}
