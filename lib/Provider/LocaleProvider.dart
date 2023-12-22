import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider with ChangeNotifier {
  Locale locale = const Locale('ar');

  void getLang(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isEng = prefs.getBool('isEng') ?? false;
    isEng ? locale = const Locale('en') : locale = const Locale('ar');

    print('languageCode loaded isEng = $isEng');
    notifyListeners();
  }

  Future<void> _saveLocale(bool isEng) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isEng', isEng);
  }

  void toggleLocale() async {
    locale = locale == const Locale('en') ? const Locale('ar') : const Locale('en');
    notifyListeners();
    _saveLocale(locale == const Locale('en') ? true : false);
  }
}
