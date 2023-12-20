import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider with ChangeNotifier {
  bool isEng = false;

  void getLang(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isEng = prefs.getBool('isEng') ?? false;
    isEng
        ? context.setLocale(const Locale('en'))
        : context.setLocale(const Locale('ar'));

    print('languageCode loaded isEng = $isEng');
    notifyListeners();
  }

  Future<void> _saveLocale(bool isEng) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isEng', isEng);
  }

  void toggleLocale(BuildContext context) async {
    isEng = !isEng;
    isEng
        ? context.setLocale(const Locale('en'))
        : context.setLocale(const Locale('ar'));

    notifyListeners();
    _saveLocale(isEng);
  }
}
