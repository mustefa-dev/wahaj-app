import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:wahaj/Services/API/setting.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class SettingController extends GetxController {
  SettingAPI settingAPI = SettingAPI();
  TextEditingController name = TextEditingController();
  TextEditingController mobile = TextEditingController();
  TextEditingController email = TextEditingController();
  List<dynamic> list = [];

  getSetting() async {
    if(list.isNotEmpty) return;

    await settingAPI.setting().then((response) async {
      list = response.data;
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  // {id: 1, key: about_us_en, value: sssss}
  clearAccount() {
    name.clear();
    email.clear();
    mobile.clear();
  }
}
