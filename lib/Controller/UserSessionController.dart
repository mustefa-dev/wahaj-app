import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:wahaj/Models/Session.dart';
import 'package:wahaj/Services/API/userSessions.dart';
import 'package:wahaj/Services/geolocator.dart';
import 'package:wahaj/Services/permission.dart';

class UserSessionController extends GetxController {
  UserSessionAPI userSessionAPI = UserSessionAPI();
  List<Session> list = [];

  getSessions() async {
    try {
      await userSessionAPI.sessions().then((response) async {
        list.clear();
        response.data.forEach((element) {
          list.add(Session.fromJson(element));
        });
      });
    } catch (e) {
      // Session tracking is optional - fail silently
      print('UserSession getSessions error: $e');
    }
  }

  create() async {
    try {
      await requestLocationPermissions();
      final position = await determinePosition();
      String? location =
          await getAddressName(position.latitude, position.longitude);

      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      String? name, platform;
      if (Platform.isIOS) {
        final deviceInfoData = await deviceInfo.deviceInfo;
        final allInfo = deviceInfoData.data;
        platform = allInfo['systemName'];
        name = allInfo['name'];
      } else {
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        name = androidInfo.device;
        platform = androidInfo.manufacturer;
      }

      final FirebaseMessaging messaging = FirebaseMessaging.instance;

      await messaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );

      await messaging.requestPermission(
        alert: true,
        announcement: true,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      String? fcmToken = await messaging.getToken();
      await userSessionAPI.create(platform, name, location, fcmToken);
    } catch (e) {
      // Session tracking is optional - fail silently
      print('UserSession create error: $e');
    }
  }

  delete(String id) async {
    try {
      await userSessionAPI.delete(id).then((response) async {
        list.removeWhere((element) => element.id == id);
      });
    } catch (e) {
      // Session tracking is optional - fail silently
      print('UserSession delete error: $e');
    }
  }
}
