import 'dart:convert';

import 'package:get/get.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';
import 'package:wahaj/Services/API/governorates.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Models/Governorate.dart';

class GovernoratesController extends GetxController {
  GovernoratesAPI governoratesAPI = GovernoratesAPI();
  List<Governorate> governorates = [];

  GovernoratesController() {
    if(governorates.isNotEmpty) return;
    getGovernoratesData();
  }

  getGovernoratesData() async {
    await StreamingSharedPreferences.instance.then((prefs) async {
      var data = prefs.getString('governorates', defaultValue: '').getValue();
      if(data.isNotEmpty) {
        var govList = jsonDecode(data);
        govList.forEach((item) {
          governorates.add(Governorate.fromJson(item));
        });
      } else {
        await governorate();
      }
    });
  }

  governorate() async {
    await governoratesAPI.governorates().then((response) async {
      await StreamingSharedPreferences.instance.then((prefs) async {
        prefs.setString('governorates', jsonEncode(response.data));
      });
      response.data.forEach((item) {
        governorates.add(Governorate.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}