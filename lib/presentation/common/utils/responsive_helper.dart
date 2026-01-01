import 'package:flutter/material.dart';

/// Responsive helper class for media queries
/// Provides easy access to screen dimensions and breakpoints
class ResponsiveHelper {
  final BuildContext context;

  ResponsiveHelper(this.context);

  /// Get screen width
  double get width => MediaQuery.of(context).size.width;

  /// Get screen height
  double get height => MediaQuery.of(context).size.height;

  /// Get screen orientation
  Orientation get orientation => MediaQuery.of(context).orientation;

  /// Check if device is in portrait mode
  bool get isPortrait => orientation == Orientation.portrait;

  /// Check if device is in landscape mode
  bool get isLandscape => orientation == Orientation.landscape;

  /// Get device pixel ratio
  double get devicePixelRatio => MediaQuery.of(context).devicePixelRatio;

  /// Get text scale factor
  double get textScaleFactor => MediaQuery.of(context).textScaler.scale(1.0);

  /// Get safe area padding
  EdgeInsets get padding => MediaQuery.of(context).padding;

  /// Get view insets (keyboard height, etc.)
  EdgeInsets get viewInsets => MediaQuery.of(context).viewInsets;

  /// Breakpoints
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;
  static const double desktopBreakpoint = 1200;

  /// Check if device is mobile
  bool get isMobile => width < mobileBreakpoint;

  /// Check if device is tablet
  bool get isTablet => width >= mobileBreakpoint && width < desktopBreakpoint;

  /// Check if device is desktop
  bool get isDesktop => width >= desktopBreakpoint;

  /// Get responsive value based on screen size
  T responsive<T>({
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop && desktop != null) {
      return desktop;
    } else if (isTablet && tablet != null) {
      return tablet;
    } else {
      return mobile;
    }
  }

  /// Calculate responsive width (percentage of screen width)
  double widthPercent(double percent) => width * (percent / 100);

  /// Calculate responsive height (percentage of screen height)
  double heightPercent(double percent) => height * (percent / 100);

  /// Scale size based on screen width (relative to 375px base)
  double scaleWidth(double size) => (width / 375) * size;

  /// Scale size based on screen height (relative to 812px base)
  double scaleHeight(double size) => (height / 812) * size;

  /// Get minimum of scaled width and height
  double scale(double size) {
    final scaledWidth = scaleWidth(size);
    final scaledHeight = scaleHeight(size);
    return scaledWidth < scaledHeight ? scaledWidth : scaledHeight;
  }
}

/// Extension on BuildContext for easy access to ResponsiveHelper
extension ResponsiveExtension on BuildContext {
  ResponsiveHelper get responsive => ResponsiveHelper(this);
}

/// Extension on num for responsive sizing
extension ResponsiveSizeExtension on num {
  /// Convert to responsive width
  double w(BuildContext context) => ResponsiveHelper(context).scaleWidth(toDouble());

  /// Convert to responsive height
  double h(BuildContext context) => ResponsiveHelper(context).scaleHeight(toDouble());

  /// Convert to responsive size (minimum of width and height scaling)
  double r(BuildContext context) => ResponsiveHelper(context).scale(toDouble());

  /// Convert to percentage of screen width
  double wp(BuildContext context) => ResponsiveHelper(context).widthPercent(toDouble());

  /// Convert to percentage of screen height
  double hp(BuildContext context) => ResponsiveHelper(context).heightPercent(toDouble());
}
