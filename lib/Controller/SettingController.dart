import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:wahaj/Services/API/setting.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class SettingController extends GetxController {
  SettingAPI settingAPI = SettingAPI();
  TextEditingController name = TextEditingController();
  TextEditingController mobile = TextEditingController();
  TextEditingController email = TextEditingController();
  List<dynamic> list = [];

  getSetting(String key) async {
    if(list.firstWhereOrNull((element) => element['key'] == key) != null) return;

    await settingAPI.setting(key).then((response) async {
      list.add(response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  clearAccount() {
    name.clear();
    email.clear();
    mobile.clear();
  }
}
