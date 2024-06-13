import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:wahaj/Models/Session.dart';
import 'package:wahaj/Services/API/userSessions.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Services/geolocator.dart';
import 'package:wahaj/Services/permission.dart';

class UserSessionController extends GetxController {
  UserSessionAPI userSessionAPI = UserSessionAPI();
  List<Session> list = [];

  getSessions() async {
    await userSessionAPI.sessions().then((response) async {
      response.data.forEach((element) {
        list.add(Session.fromJson(element));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  create() async {
    await requestLocationPermissions();
    final position = await determinePosition();
    String? location = await getAddressName(position.latitude, position.longitude);
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    final deviceInfoData = await deviceInfo.deviceInfo;
    final allInfo = deviceInfoData.data;
    print(allInfo['systemName']);
    print(allInfo['name']);
    String? token = await FirebaseMessaging.instance.getToken();
    print(token);

    await userSessionAPI.create(allInfo['systemName'], allInfo['name'], location, token).then((response) {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  delete(String id) async {
    await userSessionAPI.delete(id).then((response) async {
      list.removeWhere((element) => element.id == id);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}