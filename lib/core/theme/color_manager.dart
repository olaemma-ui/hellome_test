import 'package:flutter/material.dart';

class ColorManager {
  /// Primary color base value (used for swatch)
  static const int primaryColorValue = 0xFFE03137;

  //========================//
  //       Primary Colors
  //========================//
  static const Color primary = Color(0xFF036BDD);
  static const Color primary50 = Color(0xFFEBF4FF);
  static final Color primaryAccent = Color(0xFFEBF4FF).withOpacity(0.5);

  //========================//
  //      Secondary Colors
  //========================//
  static const Color secondary = Color(0xFFA4CFFE);
  static const Color secondary800 = Color(0xFF020E1D);
  static const Color secondaryBase = Color(0xFF05244C);
  static const Color secondaryBase500 = Color(0xFF05244C);
  // static final Color secondaryAccent = Color(0xFFF3B32A).withOpacity(.05);

  //========================//
  //      Neutral Colors
  //========================//
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF111827);
  static const Color gray = Color(0xFF475467);
  static const Color gray300 = Color(0xFFD0D5DD);
  static const Color gray400 = Color(0xFF98A2B3);
  static const Color grayFaded = Color(0xFFE0E3E5);

  // static final Color black_outline = const Color(0xFFE9EAEC);
  static final Color blackMedium = const Color(0xFF687588);
  static final Color blackLight = const Color(0xFFA0AEC0);
  static final Color blackLight_1 = const Color(0xFF333333);

  //========================//
  //      Background
  //========================//
  static const Color background = Color(0xFFFAFFFF);

  //========================//
  //      Disabled Colors
  //========================//
  static final Color disabled = const Color(0xFFF1F2F4);

  //========================//
  //      Error Colors
  //========================//
  static const Color error = Color(0xFFE03137);

  //========================//
  //      Success Colors
  //========================//
  static const Color success = Color(0xFF00A523);
  static const Color successBright = Color(0xFF00FF0A);
  static final Color successAccent = const Color(0xFF00FF0A).withOpacity(0.2);

  //========================//
  //       Text Colors
  //========================//
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF5E5F6F);
  static const Color textSecondary2 = Color(0xFF707070);
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textDefault = Color(0xFF87898E);
  static final Color textHint = const Color(0xFF86929E).withOpacity(0.6);

  //========================//
  //        Borders
  //========================//
  static const Color defaultBorder = grayFaded;
  static const Color focusInputBorder = primary;

  //========================//
  //   Material Color Swatch
  //========================//
  static MaterialColor generateMaterialColor(Color color) {
    final strengths = <double>[.05];
    final swatch = <int, Color>{};
    final r = color.red, g = color.green, b = color.blue;

    for (int i = 1; i < 10; i++) {
      strengths.add(0.1 * i);
    }

    for (var strength in strengths) {
      final ds = 0.5 - strength;
      swatch[(strength * 1000).round()] = Color.fromRGBO(
        r + ((ds < 0 ? r : (255 - r)) * ds).round(),
        g + ((ds < 0 ? g : (255 - g)) * ds).round(),
        b + ((ds < 0 ? b : (255 - b)) * ds).round(),
        1,
      );
    }

    return MaterialColor(color.value, swatch);
  }
}
