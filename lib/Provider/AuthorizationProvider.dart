import 'package:flutter/cupertino.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';
import 'package:wahaj/Services/API/auth.dart';
import 'package:wahaj/models/CustomErrorException.dart';

class AuthorizationProvider with ChangeNotifier {
  AuthorizationAPI authorizationAPI = AuthorizationAPI();
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController otp = TextEditingController();
  String? _token;

  String get mobile => phone.text.substring(phone.text.indexOf('7'), phone.text.length);

  initialPreferencesValue() async {
    await StreamingSharedPreferences.instance.then((prefs) {
      _token = prefs.getString('token', defaultValue: '').getValue();
    });
  }

  login() async {
    await authorizationAPI.login(mobile, password.text).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {
      notifyListeners();
    });
  }

  pre_register() async {
    await authorizationAPI.pre_register(mobile, otp.text).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {
      notifyListeners();
    });
  }

  send_whatsapp_otp() async {
    await authorizationAPI.send_whatsapp_otp(mobile).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {
      notifyListeners();
    });
  }

  send_sms_otp() async {
    await authorizationAPI.send_sms_otp(mobile).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {
      notifyListeners();
    });
  }

  logout() async {
    await authorizationAPI.logout(mobile, otp.text).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {
      notifyListeners();
    });
  }

  clearAccount() {
    phone.clear();
    password.clear();
    otp.clear();
    _token = null;
  }
}
