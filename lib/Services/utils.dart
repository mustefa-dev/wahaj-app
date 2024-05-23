import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

Duration parseDuration(String s) {
  int hours = 0;
  int minutes = 0;
  int micros;
  List<String> parts = s.split(':');
  if (parts.length > 2) {
    hours = int.parse(parts[parts.length - 3]);
  }
  if (parts.length > 1) {
    minutes = int.parse(parts[parts.length - 2]);
  }
  micros = (double.parse(parts[parts.length - 1]) * 1000000).round();
  return Duration(hours: hours, minutes: minutes, microseconds: micros);
}

String getLocalizeDuration(String durationST) {
  Duration duration = parseDuration(durationST);
  String localized = "";

  if(duration.inHours > 0) {
    localized += duration.inHours.toString() + (Get.locale!.languageCode == "ar" ? "س" : "h");
  }
  if(duration.inMinutes > 0) {
    localized += " ${duration.inHours}${Get.locale!.languageCode == "ar" ? "د" : "m"}";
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

Future<bool> checkPermission() async {
  if (Platform.isIOS) {
    return true;
  }

  if (Platform.isAndroid) {
    final info = await DeviceInfoPlugin().androidInfo;
    if (info.version.sdkInt > 28) {
      return true;
    }

    final status = await Permission.storage.status;
    if (status == PermissionStatus.granted) {
      return true;
    }

    final result = await Permission.storage.request();
    return result == PermissionStatus.granted;
  }

  throw StateError('unknown platform');
}