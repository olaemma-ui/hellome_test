import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Enhanced utility class for responsive design with improved scaling calculations
class ScreenUtils {
  // Device type breakpoints (can be customized)
  static const double _mobileBreakpoint = 600;
  static const double _tabletBreakpoint = 1024;
  static const double _designWidth = 375; // Default design width (iPhone X)
  static const double _designHeight = 812; // Default design height (iPhone X)

  /// Returns the device screen size category
  static ScreenSize getScreenSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < _mobileBreakpoint) return ScreenSize.small;
    if (width < _tabletBreakpoint) return ScreenSize.medium;
    return ScreenSize.large;
  }

  /// Returns true if the device is considered a mobile phone
  static bool isMobile(BuildContext context) => 
      getScreenSize(context) == ScreenSize.small;

  /// Returns true if the device is considered a tablet
  static bool isTablet(BuildContext context) => 
      getScreenSize(context) == ScreenSize.medium;

  /// Returns true if the device is considered a desktop
  static bool isDesktop(BuildContext context) => 
      getScreenSize(context) == ScreenSize.large;

  /// Returns the screen width
  static double screenWidth(BuildContext context) => 
      MediaQuery.of(context).size.width;

  /// Returns the screen height
  static double screenHeight(BuildContext context) => 
      MediaQuery.of(context).size.height;

  /// Returns the screen orientation
  static Orientation orientation(BuildContext context) => 
      MediaQuery.of(context).orientation;

  /// Returns the device pixel ratio
  static double devicePixelRatio(BuildContext context) => 
      MediaQuery.of(context).devicePixelRatio;

  /// Returns the text scale factor (clamped to reasonable bounds)
  static double textScaleFactor(BuildContext context) => 
      MediaQuery.of(context).textScaleFactor.clamp(0.8, 2.0);

  /// Calculates responsive font size scaling factor
  /// [designWidth] is the width your UI was designed for (default 375)
  static double fontScalingFactor(BuildContext context, {double designWidth = _designWidth}) {
    final width = MediaQuery.of(context).size.width;
    final shortestSide = MediaQuery.of(context).size.shortestSide;
    final textScale = textScaleFactor(context);
    
    // Hybrid approach using both width and shortest side for better consistency
    return (shortestSide / designWidth) * textScale;
  }

  /// Calculates responsive element scaling factor
  /// [designWidth] is the width your UI was designed for (default 375)
  static double elementScalingFactor(BuildContext context, {double designWidth = _designWidth}) {
    final shortestSide = MediaQuery.of(context).size.shortestSide;
    return shortestSide / designWidth;
  }

  /// Platform detection helpers
  static bool get isWeb => kIsWeb;
  static bool get isAndroid => !kIsWeb && Platform.isAndroid;
  static bool get isIOS => !kIsWeb && Platform.isIOS;
  static bool get isWindows => !kIsWeb && Platform.isWindows;
  static bool get isMacOS => !kIsWeb && Platform.isMacOS;
  static bool get isLinux => !kIsWeb && Platform.isLinux;

  /// Returns viewport percentage helpers
  static double vw(BuildContext context, double percentage) => 
      screenWidth(context) * percentage / 100;
  
  static double vh(BuildContext context, double percentage) => 
      screenHeight(context) * percentage / 100;
  
  static double vmin(BuildContext context, double percentage) => 
      MediaQuery.of(context).size.shortestSide * percentage / 100;
}

/// Screen size categories
enum ScreenSize { small, medium, large }

/// Enhanced extension for responsive scaling
extension ResponsiveNumExtension on num {
  /// Responsive font scaling (respects text accessibility)
  /// Usage: 16.font(context) - for font sizes
  double font(BuildContext context, {double designWidth = ScreenUtils._designWidth}) =>
      this * ScreenUtils.fontScalingFactor(context, designWidth: designWidth);

  /// Responsive element scaling
  /// Usage: 100.size(context) - for widget dimensions
  double size(BuildContext context, {double designWidth = ScreenUtils._designWidth}) =>
      this * ScreenUtils.elementScalingFactor(context, designWidth: designWidth);

  /// Viewport width percentage (1-100)
  /// Usage: 50.vw(context) - for width percentages
  double vw(BuildContext context) => ScreenUtils.vw(context, toDouble());

  /// Viewport height percentage (1-100)
  /// Usage: 20.vh(context) - for height percentages
  double vh(BuildContext context) => ScreenUtils.vh(context, toDouble());

  /// Minimum viewport dimension percentage (1-100)
  /// Usage: 10.vmin(context) - for square elements
  double vmin(BuildContext context) => ScreenUtils.vmin(context, toDouble());

  /// Pixel ratio adjusted size (for high DPI devices)
  double px(BuildContext context) => this * ScreenUtils.devicePixelRatio(context);
}