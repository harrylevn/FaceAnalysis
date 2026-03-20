/// Collection of form field validators following the [FormFieldValidator] API.
class AppValidators {
  AppValidators._();

  // Rejects leading dots, trailing dots, and consecutive dots.
  static final RegExp _emailRegex = RegExp(
    r'^(?!.*\.\.)(?!\.)(?!.*\.$)[a-zA-Z0-9][a-zA-Z0-9._%+\-]*@[a-zA-Z0-9][a-zA-Z0-9.\-]*\.[a-zA-Z]{2,}$',
  );

  /// Returns an error string if [value] is not a valid e-mail, otherwise null.
  static String? email(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';
    if (!_emailRegex.hasMatch(value)) return 'Enter a valid email address';
    return null;
  }

  /// Returns an error string if [value] does not meet password requirements.
  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 8) return 'Password must be at least 8 characters';
    return null;
  }

  /// Returns an error string if [value] is blank, otherwise null.
  ///
  /// [fieldName] is used to personalise the error message.
  static String? required(String? value, {String fieldName = 'This field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }
}
