import 'package:flutter/cupertino.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:wahaj/Services/API/users.dart';
import 'package:wahaj/models/CustomErrorException.dart';

class UsersController extends GetxController {
  UsersAPI usersAPI = UsersAPI();
  TextEditingController previous = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirm = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController mobile = TextEditingController();

  changePassword() async {
    await usersAPI.changePassword(previous.text, password.text).then((response) {
      clear();
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  changeEmail() async {
    await usersAPI.changeEmail(email.text).then((response) {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  changeMobile() async {
    await usersAPI.changePhoneNumber(mobile.text).then((response) {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  clear() {
    previous.clear();
    password.clear();
    confirm.clear();
    email.clear();
  }
}