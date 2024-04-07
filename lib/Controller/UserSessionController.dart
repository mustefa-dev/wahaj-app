import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:wahaj/Services/API/userSessions.dart';
import 'package:wahaj/models/CustomErrorException.dart';

class UserSessionController extends GetxController {
  UserSessionAPI userSessionAPI = UserSessionAPI();
  List<dynamic> list = [];

  getSessions() async {
    await userSessionAPI.sessions().then((response) async {
      list = response.data;
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}