import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Global error handler.
/// Catches ALL unhandled Flutter and Dart errors.
/// In production: logs to server. Never crashes the app silently.
class AppErrorHandler {
  AppErrorHandler._();

  static void initialize() {
    // Catch Flutter framework errors (widget build errors, etc.)
    FlutterError.onError = (FlutterErrorDetails details) {
      _handleError(
        error: details.exception,
        stackTrace: details.stack,
        context: details.context?.toDescription(),
      );
    };

    // Catch errors outside Flutter framework (async, isolates)
    PlatformDispatcher.instance.onError = (error, stack) {
      _handleError(error: error, stackTrace: stack);
      return true; // handled — do not propagate
    };
  }

  static void _handleError({
    required Object error,
    StackTrace? stackTrace,
    String? context,
  }) {
    // In debug: print to console
    if (kDebugMode) {
      debugPrint('\n[AppErrorHandler] Unhandled error${context != null ? " in $context" : ""}:');
      debugPrint('  Error: $error');
      if (stackTrace != null) debugPrint('  Stack: $stackTrace');
    }

    // In production: send to Frappe error log
    // TODO: call Frappe /api/method/frappe.client.set_value or custom endpoint
    // This is where Crashlytics / Sentry would go in a larger setup
  }

  /// Wrap any async function with error handling — use in BLoC event handlers
  static Future<T?> guard<T>(
    Future<T> Function() fn, {
    void Function(Object error)? onError,
  }) async {
    try {
      return await fn();
    } catch (e, stack) {
      _handleError(error: e, stackTrace: stack);
      onError?.call(e);
      return null;
    }
  }
}
