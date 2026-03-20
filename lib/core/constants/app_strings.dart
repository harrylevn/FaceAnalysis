/// All user-facing strings in one place for easy localisation.
class AppStrings {
  AppStrings._();

  static const String appName = 'Flutter App';

  // ── Auth ──────────────────────────────────────────────────────────────────
  static const String login = 'Login';
  static const String logout = 'Logout';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String forgotPassword = 'Forgot Password?';

  // ── Home ──────────────────────────────────────────────────────────────────
  static const String home = 'Home';
  static const String welcome = 'Welcome';

  // ── Errors ────────────────────────────────────────────────────────────────
  static const String errorGeneric =
      'Something went wrong. Please try again.';
  static const String errorNetwork =
      'No internet connection. Check your network.';
  static const String errorServer =
      'Server error. Please try again later.';
  static const String errorUnauthorized =
      'Session expired. Please login again.';

  // ── Actions ───────────────────────────────────────────────────────────────
  static const String retry = 'Retry';
  static const String cancel = 'Cancel';
  static const String confirm = 'Confirm';
  static const String save = 'Save';
}
