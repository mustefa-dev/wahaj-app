import 'package:flutter/material.dart';
import 'package:wahaj/Theme/constant.dart';

// Implement The light them constant
ThemeData lightTheme = ThemeData(
    fontFamily: fontFamily,
    cardColor: Colors.white,
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,

    // Primary and Secondary Color
    primaryColor: const Color(0xFF1CA29F),
    primaryColorLight: const Color(0xFFBCE3E2),
    secondaryHeaderColor: const Color(0xFF01605F),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: Color(0xFF01605F),
    ),
    shadowColor: const Color.fromRGBO(9, 153, 151, 0.20),
    disabledColor: const Color(0xFFEDEDED),
    colorScheme: const ColorScheme(
        // For Primary TEXT Color
        primary: Color(0xFF27272A),
        // For Secondary TEXT COLOR
        primaryContainer: Color(0xFF496563),
        // Orange TEXT Color
        secondary: Color(0xFFF98010),
        // For Form Hint TEXT
        secondaryContainer: Color(0xFF99929A),
        // For Disable ICONS
        surface: Color(0xFFF7F7F7),
        onSurface: Color(0xFF736B74),
        // For Active ICONS
        onPrimary: Color(0xFFD1FADF),
        onSecondary: Color(0xFF52AFAB),
        // Background
        background: Color(0xFF92CECD),
        onBackground: Color(0xFFFFD396),
        // For Error TEXT/ICON Color
        error: Color(0xFFF25A50),
        onError: Color(0xFFD13306),
        outline: Color(0xFFA6B9B8),
        brightness: Brightness.light),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: Color(0xFF01605F),
    ),

    // Text Font Theme
    textTheme: const TextTheme(
      // For Large TEXT
      displayLarge: TextStyle(fontSize: 26.0, color: Color(0xFF27272A), height: 1.4, fontWeight: FontWeight.w400),
      displayMedium: TextStyle(fontSize: 22.0, color: Color(0xFF27272A), fontWeight: FontWeight.w400),
      displaySmall: TextStyle(fontSize: 16.0, color: Color(0xFF27272A), fontWeight: FontWeight.w300),
      // For Primary Theme Color TEXT
      headlineLarge:
      TextStyle(fontSize: 25.078, color: Color(0xFF38ADAA), fontWeight: FontWeight.w400),
      headlineMedium: TextStyle(fontSize: 18.0, color: Color(0xFF099997), fontWeight: FontWeight.w700),
      headlineSmall:
      TextStyle(fontSize: 14, color: Color(0xFF099997), fontWeight: FontWeight.w700),
      // For Primary Theme Color TEXT
      bodyLarge:
      TextStyle(fontSize: 14.0, color: Color(0xFFF98010), fontWeight: FontWeight.w400), // replaced
      bodyMedium:
      TextStyle(fontSize: 16.0, color: Color(0xFF496563)),
      bodySmall:
      TextStyle(fontSize: 14, color: Color(0xFF736B74), fontWeight: FontWeight.w400),
      // labelLarge Text
      labelLarge: TextStyle(
        fontSize: 18,
        color: Colors.white,
        fontWeight: FontWeight.w700,),
      labelMedium: TextStyle(
        fontSize: 14,
        color: Color(0xFF55555E),
        fontWeight: FontWeight.w400
      ),
      // For Error
      labelSmall:
      TextStyle(fontSize: 12, color: Color(0xFFF25A50), fontWeight: FontWeight.w400),
    )
);