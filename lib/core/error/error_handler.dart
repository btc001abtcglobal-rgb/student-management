import 'package:flutter/material.dart';
import 'failures.dart';

/// Global error handler for the application
class ErrorHandler {
  /// Handle and display error to user via SnackBar
  static void handle(BuildContext context, Failure failure) {
    final snackBar = SnackBar(
      content: Text(failure.message),
      backgroundColor: _getColorForFailure(failure),
      behavior: SnackBarBehavior.floating,
      action: SnackBarAction(
        label: 'Dismiss',
        textColor: Colors.white,
        onPressed: () {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
        },
      ),
      duration: const Duration(seconds: 4),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  /// Handle and display error with custom message
  static void handleWithMessage(
    BuildContext context,
    String message, {
    Color? backgroundColor,
  }) {
    final snackBar = SnackBar(
      content: Text(message),
      backgroundColor: backgroundColor ?? const Color(0xFFEF4444),
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 3),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  /// Show success message
  static void showSuccess(BuildContext context, String message) {
    final snackBar = SnackBar(
      content: Text(message),
      backgroundColor: const Color(0xFF10B981),
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 3),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  /// Show warning message
  static void showWarning(BuildContext context, String message) {
    final snackBar = SnackBar(
      content: Text(message),
      backgroundColor: const Color(0xFFF59E0B),
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 3),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  /// Get appropriate color based on failure type
  static Color _getColorForFailure(Failure failure) {
    if (failure is NetworkFailure) {
      return const Color(0xFFF59E0B); // Warning color
    } else if (failure is ValidationFailure) {
      return const Color(0xFFEF4444); // Error color
    } else if (failure is AuthFailure || failure is PermissionFailure) {
      return const Color(0xFFEF4444); // Error color
    } else {
      return const Color(0xFFEF4444); // Default error color
    }
  }
}
