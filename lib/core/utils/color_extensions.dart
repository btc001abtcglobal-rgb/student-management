import 'package:flutter/material.dart';

/// Extension methods for Color class to handle opacity with modern API
extension ColorExtensions on Color {
  /// Returns a new color with the specified opacity (0.0 to 1.0)
  ///
  /// This is a convenience method that uses the modern `withValues` API
  /// instead of the deprecated `withOpacity` method.
  ///
  /// Example:
  /// ```dart
  /// final transparentBlue = Colors.blue.opacity(0.5);
  /// ```
  Color opacity(double opacity) {
    assert(
      opacity >= 0.0 && opacity <= 1.0,
      'Opacity must be between 0.0 and 1.0',
    );
    return withValues(alpha: opacity);
  }
}
