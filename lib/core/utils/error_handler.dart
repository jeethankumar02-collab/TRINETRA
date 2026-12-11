import 'package:flutter/foundation.dart';

/// Centralized error formatting and logging helper for VisionAssist.
class ErrorHandler {
  ErrorHandler._();

  /// Logs [error] in debug mode and returns a user-friendly message.
  static String handle(Object error, {StackTrace? stackTrace, String? context}) {
    final prefix = context != null ? '[$context] ' : '';
    debugPrint('$prefix$error');
    if (stackTrace != null) {
      debugPrintStack(stackTrace: stackTrace);
    }
    return 'Something went wrong${context != null ? ' while $context' : ''}. Please try again.';
  }
}
