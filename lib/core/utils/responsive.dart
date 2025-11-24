import 'package:flutter/material.dart';

/// Utility class for responsive design across different screen sizes
class Responsive {
  /// Check if the current screen is mobile size (< 600px)
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  /// Check if the current screen is tablet size (600px - 1200px)
  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
      MediaQuery.of(context).size.width < 1200;

  /// Check if the current screen is desktop size (>= 1200px)
  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1200;

  /// Get responsive value based on screen size
  ///
  /// Returns [mobile] value for mobile screens,
  /// [tablet] value for tablet screens (or [mobile] if not provided),
  /// [desktop] value for desktop screens (or [tablet]/[mobile] if not provided)
  ///
  /// Example:
  /// ```dart
  /// final padding = Responsive.value(
  ///   context,
  ///   mobile: 16.0,
  ///   tablet: 24.0,
  ///   desktop: 32.0,
  /// );
  /// ```
  static T value<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop(context)) return desktop ?? tablet ?? mobile;
    if (isTablet(context)) return tablet ?? mobile;
    return mobile;
  }

  /// Get screen width
  static double width(BuildContext context) =>
      MediaQuery.of(context).size.width;

  /// Get screen height
  static double height(BuildContext context) =>
      MediaQuery.of(context).size.height;

  /// Check if screen width is less than specified value
  static bool isSmall(BuildContext context, {double threshold = 360}) =>
      width(context) < threshold;

  /// Check if screen width is less than specified value
  static bool isMedium(BuildContext context, {double threshold = 400}) =>
      width(context) >= 360 && width(context) < threshold;

  /// Check if screen width is greater than specified value
  static bool isLarge(BuildContext context, {double threshold = 600}) =>
      width(context) >= threshold;
}
