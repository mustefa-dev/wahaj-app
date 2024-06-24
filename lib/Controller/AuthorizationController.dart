import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';
import 'package:wahaj/Controller/UserSessionController.dart';
import 'package:wahaj/Services/API/auth.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class AuthorizationController extends GetxController {
  AuthorizationAPI authorizationAPI = AuthorizationAPI();
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirm = TextEditingController();
  TextEditingController otp = TextEditingController();
  String? _token;
  String? id;
  String? email;
  String? name;
  String? _phone;
  String? image;

  String get mobile {
    String data = phone.text.isEmpty ? _phone! : phone.text;
    return (data.substring( (!data.contains('7') ? data.indexOf('٧') : data.indexOf('7')), data.length));
  }

  bool get logged => (_token != null && _token!.isNotEmpty);

  initialPreferencesValue() async {
    await StreamingSharedPreferences.instance.then((prefs) {
      _token = prefs.getString('token', defaultValue: '').getValue();
      name = prefs.getString('name', defaultValue: '').getValue();
      _phone = prefs.getString('phone_number', defaultValue: '').getValue();
      email = prefs.getString('email', defaultValue: '').getValue();
      id = prefs.getString('id', defaultValue: "0").getValue();
      image = prefs.getString('image', defaultValue: '').getValue();
    });
  }

  changeName(String name) async {
    await StreamingSharedPreferences.instance.then((prefs) {
      prefs.setString("name", name);
      name = name;
    });
  }

  changePhoneNumber(String phone) async {
    await StreamingSharedPreferences.instance.then((prefs) {
      prefs.setString("phone_number", phone);
      _phone = phone;
    });
  }

  changeEmail(String value) async {
    await StreamingSharedPreferences.instance.then((prefs) {
      prefs.setString("name", value);
      name = value;
    });
  }

  login() async {
    await authorizationAPI.login(mobile, password.text).then((response) async {
      await StreamingSharedPreferences.instance.then((prefs) {
          prefs.setString("id", response.data["id"].toString());
          prefs.setString("name", response.data["name"]);
          prefs.setString("phone_number", response.data["phone_number"]);
          prefs.setString("email", response.data["email"]);
          prefs.setString(
              "is_email_verified", response.data["is_email_verified"].toString());
          prefs.setString("status", response.data["status"].toString());
          prefs.setString("image", response.data["image"]);
          prefs.setString("city_id", response.data["city_id"].toString());
          prefs.setString("governorate_id", response.data["governorate_id"].toString());
          prefs.setString("token", response.data["auth_token"]);
          _token = response.data["auth_token"];
          name = response.data["name"];
          _phone = response.data["phone_number"];
          email = response.data["email"];
          id = response.data["id"].toString();
      });

      final UserSessionController userSessionController = Get.find();
      await userSessionController.create();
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

  requestWhatsappPasswordReset() async {
    await authorizationAPI.password_send_whatsapp_otp(mobile).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {
    });
  }

  requestSMSPasswordReset() async {
    await authorizationAPI.password_send_sms_otp(mobile).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {
    });
  }

  passwordResetPre() async {
    await authorizationAPI.password_reset_pre(mobile, otp.text).then((response) async {
      _token = response.data["auth_token"];
      _phone = response.data["phone_number"];
      await StreamingSharedPreferences.instance.then((prefs) {
        prefs.setString("token", response.data["auth_token"]);
        prefs.setString("phone_number", response.data["phone_number"]);
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {
    });
  }

  updatePassword() async {
    await authorizationAPI.update_password(password.text).then((response) async {
      // _token = response.data["auth_token"];
      // _phone = response.data["phone_number"];
      await StreamingSharedPreferences.instance.then((prefs) {
        // prefs.setString("token", response.data["auth_token"]);
        // prefs.setString("phone_number", response.data["phone_number"]);
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {
    });
  }

  logout() async {
    await authorizationAPI.logout().then((response) async {
      await StreamingSharedPreferences.instance.then((prefs) {
        prefs.clear();
        _token = null;
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {
    });
  }

  delete(String reason) async {
    await authorizationAPI.delete(reason).then((response) async {
      await StreamingSharedPreferences.instance.then((prefs) {
        prefs.clear();
        _token = null;
      });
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
