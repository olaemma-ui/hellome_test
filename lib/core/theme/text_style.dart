import 'package:flutter/material.dart';
import 'font_manager.dart'; // adjust if needed
import 'color_manager.dart'; // adjust if needed

final ThemeData appTheme = ThemeData(
  useMaterial3: true,
  fontFamily: FontManager.fontFamily,
  scaffoldBackgroundColor: ColorManager.white,
  primaryColor: ColorManager.primary,
  textTheme: TextTheme(
    displayLarge: FontManager.getTextStyle(
      fontSize: 32,
      fontWeight: FontManager.bold,
      color: ColorManager.black,
    ),
    displayMedium: FontManager.getTextStyle(
      fontSize: 28,
      fontWeight: FontManager.semiBold,
      color: ColorManager.black,
    ),
    displaySmall: FontManager.getTextStyle(
      fontSize: 24,
      fontWeight: FontManager.medium,
      color: ColorManager.black,
    ),
    headlineLarge: FontManager.getTextStyle(
      fontSize: 22,
      fontWeight: FontManager.semiBold,
      color: ColorManager.black,
    ),
    headlineMedium: FontManager.getTextStyle(
      fontSize: 20,
      fontWeight: FontManager.medium,
      color: ColorManager.black,
    ),
    headlineSmall: FontManager.getTextStyle(
      fontSize: 18,
      fontWeight: FontManager.medium,
      color: ColorManager.black,
    ),
    titleLarge: FontManager.getTextStyle(
      fontSize: 16,
      fontWeight: FontManager.semiBold,
      color: ColorManager.black,
    ),
    titleMedium: FontManager.getTextStyle(
      fontSize: 14,
      fontWeight: FontManager.medium,
      color: ColorManager.black,
    ),
    titleSmall: FontManager.getTextStyle(
      fontSize: 13,
      fontWeight: FontManager.medium,
      color: ColorManager.black,
    ),
    bodyLarge: FontManager.getTextStyle(
      fontSize: 16,
      fontWeight: FontManager.regular,
      color: ColorManager.black,
    ),
    bodyMedium: FontManager.getTextStyle(
      fontSize: 14,
      fontWeight: FontManager.regular,
      color: ColorManager.black,
    ),
    bodySmall: FontManager.getTextStyle(
      fontSize: 12,
      fontWeight: FontManager.light,
      color: ColorManager.black,
    ),
    labelLarge: FontManager.getTextStyle(
      fontSize: 14,
      fontWeight: FontManager.medium,
      color: ColorManager.black,
    ),
    labelMedium: FontManager.getTextStyle(
      fontSize: 12,
      fontWeight: FontManager.medium,
      color: ColorManager.black,
    ),
    labelSmall: FontManager.getTextStyle(
      fontSize: 10,
      fontWeight: FontManager.light,
      color: ColorManager.black,
    ),
  ),
  colorScheme: ColorScheme.fromSeed(
    seedColor: ColorManager.primary,
    primary: ColorManager.primary,
    secondary: ColorManager.secondary,
    background: ColorManager.white,
  ),
);

