import 'package:get/get.dart';
import 'package:intl/intl.dart';

final _priceFormat = NumberFormat("#,##0", "en_US");

Duration parseDuration(String s) {
  int hours = 0;
  int minutes = 0;
  int micros = 0;

  // Handle "Xh Ym" format (e.g., "0h 0m", "2h 30m")
  if (s.contains('h') || s.contains('m')) {
    final hourMatch = RegExp(r'(\d+)h').firstMatch(s);
    final minMatch = RegExp(r'(\d+)m').firstMatch(s);
    if (hourMatch != null) {
      hours = int.tryParse(hourMatch.group(1) ?? '0') ?? 0;
    }
    if (minMatch != null) {
      minutes = int.tryParse(minMatch.group(1) ?? '0') ?? 0;
    }
    return Duration(hours: hours, minutes: minutes);
  }

  // Handle "HH:MM:SS" format
  List<String> parts = s.split(':');
  if (parts.length > 2) {
    hours = int.tryParse(parts[parts.length - 3]) ?? 0;
  }
  if (parts.length > 1) {
    minutes = int.tryParse(parts[parts.length - 2]) ?? 0;
  }
  if (parts.isNotEmpty) {
    micros = ((double.tryParse(parts[parts.length - 1]) ?? 0) * 1000000).round();
  }
  return Duration(hours: hours, minutes: minutes, microseconds: micros);
}

String getLocalizeDuration(String durationST) {
  if (durationST.isEmpty) return '';

  Duration duration = parseDuration(durationST);
  String localized = "";

  if(duration.inHours > 0) {
    localized += duration.inHours.toString() + (Get.locale!.languageCode == "ar" ? "س" : "h");
  }
  if(duration.inMinutes.remainder(60) > 0 || duration.inHours == 0) {
    localized += " ${duration.inMinutes.remainder(60)}${Get.locale!.languageCode == "ar" ? "د" : "m"}";
  }

  return localized.trim();

}

String getLocalizeLastDate(String lastDate) {
  String localized = lastDate;
  localized = localized.replaceAll('ago', '');

  if(Get.locale!.languageCode == 'ar') {
    localized = '${'ago'.tr} $localized';
  } else {
    localized = '$localized ${'ago'.tr} ';
  }
  if (localized.startsWith('in')) {
    localized = localized.replaceFirst('in', '');
  }

  if (localized.contains('few')) {
    localized = localized.replaceAll('few', 'few'.tr);
  }
  if (localized.contains('days')) {
    localized = localized.replaceAll('days', 'days'.tr);
  }
  if (localized.contains('day')) {
    localized = localized.replaceAll('day', 'day'.tr);
  }
  if (localized.contains('hours')) {
    localized = localized.replaceAll('hours', 'hours'.tr);
  }
  if (localized.contains('hour')) {
    localized = localized.replaceAll('hour', 'hour'.tr);
  }
  if (localized.contains('minutes')) {
    localized = localized.replaceAll('minutes', 'mins'.tr);
  }
  if (localized.contains('minute')) {
    localized = localized.replaceAll('minute', 'min'.tr);
  }
  if (localized.contains('seconds')) {
    localized = localized.replaceAll('seconds', 'seconds'.tr);
  }
  if (localized.contains('second')) {
    localized = localized.replaceAll('second', 'second'.tr);
  }
  if ((localized.contains('a ') || localized.contains('an ')) && Get.locale!.languageCode == 'ar') {
    localized = localized.replaceAll('a ', '');
    localized = localized.replaceAll('an ', '');
  }
  return localized;
}

String getFormattedPrice(int price) =>
    _priceFormat.format(price);
