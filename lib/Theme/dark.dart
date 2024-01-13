import 'package:flutter/material.dart';
import 'package:wahaj/Theme/constant.dart';

// Implement The light them constant
ThemeData darkTheme = ThemeData(
    fontFamily: fontFamily,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0C1D1C),
    // Primary and Secondary Color
    primaryColor: const Color(0xFF1CA29F),
    primaryColorDark: const Color(0xFF0C1D1C),
    secondaryHeaderColor: const Color(0xFFF98010),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: Color(0xFF01605F),
    ),
    cardColor: const Color(0xFF132F2D),
    shadowColor: const Color.fromRGBO(9, 153, 151, 0.20),
    disabledColor: const Color.fromRGBO(255, 255, 255, 0.23),
    colorScheme: const ColorScheme(
      // For Primary TEXT Color
        primary: Color.fromRGBO(255, 255, 255, 0.70),

        // For Secondary TEXT COLOR
        primaryContainer: Color(0xFF496563),

        // Orange TEXT Color
        secondary: Color(0xFFF98010),

        // For Form Hint TEXT
        secondaryContainer: Color(0xFF99929A),

        // For Disable ICONS
        surface: Color.fromRGBO(255, 255, 255, 0.04),
        onSurface: Colors.white,

        // For Active ICONS
        onPrimary: Color.fromRGBO(255, 255, 255, 0.04),
        onSecondary: Color(0xFF52AFAB),

        // Background
        background: Color(0xFF92CECD),
        onBackground: Color(0xFFFFD396),

        // For Error TEXT/ICON Color
        error: Color(0xFFF25A50),
        onError: Color(0xFFF25A50),

        outline: Color(0xFFA6B9B8),
        brightness: Brightness.dark),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: Color(0xFF01605F),
    ),
    // Text Font Theme
    textTheme: const TextTheme(
      // For Large TEXT
      displayLarge: TextStyle(fontSize: 28.0, color: Color(0xFFF7F8F8), height: 1.4, fontWeight: FontWeight.w400),
      displayMedium: TextStyle(fontSize: 24.0, color: Color(0xFFF7F8F8), fontWeight: FontWeight.w400),
      displaySmall: TextStyle(fontSize: 16.0, color: Color(0xFFF7F8F8), fontWeight: FontWeight.w300),

      // For Primary Theme Color TEXT
      headlineLarge:
      TextStyle(fontSize: 25.078, color: Color(0xFFFAA42D), fontWeight: FontWeight.w400),
      headlineMedium: TextStyle(fontSize: 18.0, color: Colors.white, fontWeight: FontWeight.w700),
      headlineSmall:
      TextStyle(fontSize: 14, color: Color(0xFFFAA42D), fontWeight: FontWeight.w700),

      bodyLarge:
      TextStyle(fontSize: 14.0, color: Color(0xFFF98010), fontWeight: FontWeight.w400), // replaced
      bodyMedium:
      TextStyle(fontSize: 16.0, color: Color.fromRGBO(255, 255, 255, 0.70)),
      bodySmall:
      TextStyle(fontSize: 14, color: Color.fromRGBO(255, 255, 255, 0.70), fontWeight: FontWeight.w400),

      // labelLarge Text
      labelLarge: TextStyle(
        fontSize: 18,
        color: Colors.white,
        fontWeight: FontWeight.w700,),
      labelMedium: TextStyle(
          fontSize: 14,
          color: Color.fromRGBO(255, 255, 255, 0.70),
          fontWeight: FontWeight.w400
      ),
      // For Error
      labelSmall:
      TextStyle(fontSize: 12, color: Color(0xFFF25A50), fontWeight: FontWeight.w400),

    )
);