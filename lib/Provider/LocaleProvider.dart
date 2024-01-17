import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';

class LocaleProvider with ChangeNotifier {
  String? _language;

  String? get language => _language != null && _language!.isNotEmpty
      ? _language
      : Get.deviceLocale!.languageCode;
  Locale get locale => (_language != null && _language!.isNotEmpty)
      ? Locale(_language!)
      : Get.deviceLocale!;

  LocaleProvider() {
    getSavedLanguage();
  }

  getSavedLanguage() async {
    await StreamingSharedPreferences.instance.then((prefs) {
      _language = prefs.getString('language', defaultValue: '').getValue();
      _language = _language != null && _language!.isNotEmpty
          ? _language!
          : Get.deviceLocale!.languageCode;
      Locale locale = Locale(_language!);
      Get.updateLocale(locale);
      notifyListeners();
    });
  }

  changeLanguage() async {
    Locale locale = Locale(Get.locale!.languageCode == 'en' ? 'ar' : 'en');
    Get.updateLocale(locale);
    _language = Get.locale!.languageCode;
    await StreamingSharedPreferences.instance.then((prefs) {
      prefs.setString('language', Get.locale!.languageCode);
      notifyListeners();
    });
  }

}
