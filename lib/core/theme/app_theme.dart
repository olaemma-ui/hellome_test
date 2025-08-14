import 'package:flutter/material.dart';

import 'color_manager.dart';
import 'font_manager.dart';

abstract class AppTheme {
  static ThemeData get themeData => ThemeData(
    primaryColor: ColorManager.primary,
    useMaterial3: true,
    primarySwatch: ColorManager.generateMaterialColor(ColorManager.primary),
    // primarySwatch: ,
    scaffoldBackgroundColor: ColorManager.background,
    textTheme: _textTheme,
    textButtonTheme: _textButtonTheme,
    outlinedButtonTheme: _outlinedButtonThemeData,
    inputDecorationTheme: _inputDecorationTheme(),
    cardColor: ColorManager.background,
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: ColorManager.background,
      centerTitle: true,
      toolbarHeight: 40,
      scrolledUnderElevation: 0,
    ),

  );

  // Application TextTheme
  static TextTheme get _textTheme {
    return TextTheme(
      labelSmall: FontManager.getTextStyle(fontSize: 12),
      labelMedium: FontManager.getTextStyle(fontSize: 14),
      labelLarge: FontManager.getTextStyle(
        fontSize: 16,
        fontWeight: FontManager.bold,
      ),
      bodySmall: FontManager.getTextStyle(fontSize: 16),
      bodyMedium: FontManager.getTextStyle(fontSize: 18),
      bodyLarge: FontManager.getTextStyle(
        fontSize: 20,
        fontWeight: FontManager.bold,
      ),
      titleSmall: FontManager.getTextStyle(fontSize: 20),
      titleMedium: FontManager.getTextStyle(fontSize: 22),
      titleLarge: FontManager.getTextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // Application TextButtonTheme
  static TextButtonThemeData get _textButtonTheme {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        disabledBackgroundColor: ColorManager.disabled,
        disabledForegroundColor: ColorManager.blackMedium,
        disabledIconColor: ColorManager.blackLight,
        backgroundColor: ColorManager.primary,
        minimumSize: const Size(500, 55),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(60)),
        textStyle: FontManager.getTextStyle(
          fontSize: 14,
          color: ColorManager.textWhite,
        ),
        overlayColor: ColorManager.background,
      ),
    );
  }

  // Application TextButtonTheme
  static OutlinedButtonThemeData get _outlinedButtonThemeData {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: ColorManager.secondary),
        padding: EdgeInsets.all(16),
        minimumSize: const Size(500, 55),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  // static Input field decorartor
  static InputDecorationTheme _inputDecorationTheme() {
    return InputDecorationTheme(
      labelStyle: FontManager.getTextStyle(
        fontSize: 14,
        color: ColorManager.textHint,
      ),
      hintStyle: FontManager.getTextStyle(
        fontSize: 14,
        color: ColorManager.textHint,
      ),
      alignLabelWithHint: true,
      fillColor: ColorManager.background,
      filled: true,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 16,
      ).copyWith(top: 8),
      border: _outlineInputBorder(color: ColorManager.defaultBorder),
      enabledBorder: _outlineInputBorder(color: ColorManager.defaultBorder),
      focusedBorder: _outlineInputBorder(color: ColorManager.focusInputBorder),
      errorBorder: _outlineInputBorder(color: ColorManager.error),
      focusedErrorBorder: _outlineInputBorder(color: ColorManager.error),
    );
  }

  static _outlineInputBorder({required Color? color, double? radius}) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(radius ?? 10),
        borderSide: BorderSide(
          color: color ?? ColorManager.defaultBorder,
          width: 1,
        ),
      );
}
