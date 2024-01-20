import 'package:wahaj/Services/Localization/Languages/ar.dart';
import 'package:wahaj/Services/Localization/Languages/en.dart';

abstract class AppTranslation {
  static Map<String, Map<String, String>> translationsKeys = {
    "en": enUS,
    "ar": arIQ,
  };
}