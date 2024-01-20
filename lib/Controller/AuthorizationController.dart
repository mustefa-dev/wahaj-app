import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';
import 'package:wahaj/Services/API/auth.dart';
import 'package:wahaj/models/CustomErrorException.dart';

class AuthorizationController extends GetxController {
  AuthorizationAPI authorizationAPI = AuthorizationAPI();
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController otp = TextEditingController();
  String? _token;

  String get mobile => phone.text.substring(phone.text.indexOf('7'), phone.text.length);
  bool get logged => (_token != null && _token!.isNotEmpty);

  initialPreferencesValue() async {
    await StreamingSharedPreferences.instance.then((prefs) {
      _token = prefs.getString('token', defaultValue: '').getValue();
    });
  }

  login() async {
    await authorizationAPI.login(mobile, password.text).then((response) async {
      await StreamingSharedPreferences.instance.then((prefs) {
      prefs.setInt("id", response.data["id"]);
      prefs.setString("name", response.data["name"]);
      prefs.setString("phone_number", response.data["phone_number"]);
      prefs.setString("email", response.data["email"]);
      prefs.setString(
      "is_email_verified", response.data["is_email_verified"]);
      prefs.setString("status", response.data["status"]);
      prefs.setString("image", response.data["image"]);
      prefs.setString("city_id", response.data["city_id"]);
      prefs.setString("governorate_id", response.data["governorate_id"]);
      prefs.setString("auth_token", response.data["auth_token"]);
      _token = response.data["auth_token"];
      });
      clearAccount();
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {
    });
  }

  pre_register() async {
    await authorizationAPI.pre_register(mobile, otp.text).then((response) async {
      _token = response.data["auth_token"];
      await StreamingSharedPreferences.instance.then((prefs) {
        prefs.setString("token", response.data["auth_token"]);
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {
    });
  }

  send_whatsapp_otp() async {
    await authorizationAPI.send_whatsapp_otp(mobile).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {
    });
  }

  send_sms_otp() async {
    await authorizationAPI.send_sms_otp(mobile).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {
    });
  }

  logout() async {
    await authorizationAPI.logout(mobile, otp.text).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {
    });
  }

  clearAccount() {
    phone.clear();
    password.clear();
    otp.clear();
    _token = null;
  }
}
