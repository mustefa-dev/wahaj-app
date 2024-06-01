import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Services/API/profile.dart';

class ProfileController extends GetxController {
  ProfileAPI profileAPI = ProfileAPI();

  updateName(String name) async {
    await profileAPI.update(name).then((response) {

    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}