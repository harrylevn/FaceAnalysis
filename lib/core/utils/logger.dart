import 'dart:developer' as developer;

/// Log levels in ascending severity order.
enum LogLevel { debug, info, warning, error }

/// Application-wide logger backed by [developer.log].
///
/// In release builds, configure with [AppLogger.configure] to suppress
/// lower-severity messages and/or disable logging entirely.
class AppLogger {
  AppLogger._();

  static bool _enabled = true;
  static LogLevel _minLevel = LogLevel.debug;

  /// Configures global logger settings.
  static void configure({
    bool enabled = true,
    LogLevel minLevel = LogLevel.debug,
  }) {
    _enabled = enabled;
    _minLevel = minLevel;
  }

  static void debug(String message, {String? tag}) =>
      _log(LogLevel.debug, message, tag: tag);

  static void info(String message, {String? tag}) =>
      _log(LogLevel.info, message, tag: tag);

  static void warning(String message, {String? tag}) =>
      _log(LogLevel.warning, message, tag: tag);

  static void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    String? tag,
  }) =>
      _log(
        LogLevel.error,
        message,
        tag: tag,
        error: error,
        stackTrace: stackTrace,
      );

  static void _log(
    LogLevel level,
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (!_enabled || level.index < _minLevel.index) return;
    developer.log(
      message,
      name: tag ?? 'App',
      error: error,
      stackTrace: stackTrace,
      level: _levelToValue(level),
    );
  }

  static int _levelToValue(LogLevel level) => switch (level) {
        LogLevel.debug => 500,
        LogLevel.info => 800,
        LogLevel.warning => 900,
        LogLevel.error => 1000,
      };
}
