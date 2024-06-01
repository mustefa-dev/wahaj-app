import 'package:flutter/material.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light;
  bool get isDarkMode => themeMode == ThemeMode.dark;

  ThemeProvider() {
    getThemeSetup();
  }

  getThemeSetup() async {
    await StreamingSharedPreferences.instance.then((prefs) {
      themeMode = prefs.getBool('dark', defaultValue: false).getValue() ? ThemeMode.dark : ThemeMode.light;
    });
  }

  toggleTheme(bool isOn) async {
    await StreamingSharedPreferences.instance.then((prefs) {
      prefs.setBool('dark', isOn);
      themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    });
    notifyListeners();
  }

}