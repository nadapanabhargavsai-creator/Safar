import 'dart:developer' as developer;

/// Structured logger for the SAFAR Flutter client.
class SafarLogger {
  const SafarLogger._();

  static const String _logName = 'safar.flutter';

  static void info(String message) {
    developer.log(message, name: _logName, level: 800);
  }

  static void warning(String message, [Object? error]) {
    developer.log(message, name: _logName, level: 900, error: error);
  }

  static void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    developer.log(
      message,
      name: _logName,
      level: 1000,
      error: error,
      stackTrace: stackTrace,
    );
  }
}
