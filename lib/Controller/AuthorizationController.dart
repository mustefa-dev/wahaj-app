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
  TextEditingController fullName = TextEditingController();
  TextEditingController emailController = TextEditingController();

  String? _token;
  String? _refreshToken;
  String? id;
  String? email;
  String? name;
  String? _phone;
  String? image;
  String? stageId;

  String get mobile {
    String data = phone.text.isEmpty ? (_phone ?? '') : phone.text;
    if (data.isEmpty) return '';
    int idx = data.indexOf('7');
    if (idx == -1) idx = data.indexOf('٧');
    if (idx == -1) return data;
    return data.substring(idx, data.length);
  }

  bool get logged => (_token != null && _token!.isNotEmpty);

  initialPreferencesValue() async {
    await StreamingSharedPreferences.instance.then((prefs) {
      _token = prefs.getString('token', defaultValue: '').getValue();
      _refreshToken = prefs.getString('refresh_token', defaultValue: '').getValue();
      name = prefs.getString('name', defaultValue: '').getValue();
      _phone = prefs.getString('phone_number', defaultValue: '').getValue();
      email = prefs.getString('email', defaultValue: '').getValue();
      id = prefs.getString('id', defaultValue: "").getValue();
      image = prefs.getString('image', defaultValue: '').getValue();
      stageId = prefs.getString('stage_id', defaultValue: '').getValue();
      if (stageId?.isEmpty ?? true) stageId = null;
    });
  }

  changeName(String newName) async {
    await StreamingSharedPreferences.instance.then((prefs) {
      prefs.setString("name", newName);
      name = newName;
    });
  }

  changePhoneNumber(String newPhone) async {
    await StreamingSharedPreferences.instance.then((prefs) {
      prefs.setString("phone_number", newPhone);
      _phone = newPhone;
    });
  }

  changeEmail(String value) async {
    await StreamingSharedPreferences.instance.then((prefs) {
      prefs.setString("email", value);
      email = value;
    });
  }

  // Save auth response to preferences
  Future<void> _saveAuthResponse(Map<String, dynamic> data) async {
    final user = data["user"];
    await StreamingSharedPreferences.instance.then((prefs) {
      prefs.setString("id", user["id"].toString());
      prefs.setString("name", user["fullName"] ?? '');
      prefs.setString("phone_number", user["phoneNumber"] ?? '');
      prefs.setString("email", user["email"] ?? '');
      prefs.setString("image", user["imageUrl"] ?? '');
      prefs.setString("stage_id", user["stageId"]?.toString() ?? '');
      prefs.setString("token", data["accessToken"]);
      prefs.setString("refresh_token", data["refreshToken"]);

      _token = data["accessToken"];
      _refreshToken = data["refreshToken"];
      name = user["fullName"];
      _phone = user["phoneNumber"];
      email = user["email"];
      id = user["id"].toString();
      image = user["imageUrl"];
      stageId = user["stageId"]?.toString();
    });
  }

  // Login with phone/email and password
  login() async {
    await authorizationAPI.login(mobile, password.text).then((response) async {
      await _saveAuthResponse(response.data);

      final UserSessionController userSessionController = Get.find();
      await userSessionController.create();
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  // Register new account
  register() async {
    await authorizationAPI.register(
      fullName: fullName.text,
      email: emailController.text,
      phone: mobile,
      password: password.text,
    ).then((response) async {
      await _saveAuthResponse(response.data);

      final UserSessionController userSessionController = Get.find();
      await userSessionController.create();
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  // Forgot password - request reset
  forgotPassword() async {
    await authorizationAPI.forgotPassword(emailController.text).then((response) async {
      // Reset email sent
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  // Change password (authenticated)
  changePassword(String currentPassword, String newPassword) async {
    await authorizationAPI.changePassword(currentPassword, newPassword).then((response) async {
      // Password changed
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  // Logout
  logout() async {
    try {
      if (_refreshToken != null && _refreshToken!.isNotEmpty) {
        await authorizationAPI.logout(_refreshToken!);
      }
    } catch (e) {
      // Ignore logout errors
    }
    await StreamingSharedPreferences.instance.then((prefs) {
      prefs.clear();
      _token = null;
      _refreshToken = null;
    });
  }

  // Delete account
  delete() async {
    await authorizationAPI.delete().then((response) async {
      await StreamingSharedPreferences.instance.then((prefs) {
        prefs.clear();
        _token = null;
        _refreshToken = null;
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  // Refresh token
  refreshAuthToken() async {
    if (_refreshToken == null || _refreshToken!.isEmpty) return;

    await authorizationAPI.refreshToken(_refreshToken!).then((response) async {
      await _saveAuthResponse(response.data);
    }).catchError((onError) {
      // Token refresh failed, logout
      logout();
    });
  }

  clearAccount() {
    phone.clear();
    password.clear();
    confirm.clear();
    fullName.clear();
    emailController.clear();
    _token = null;
    _refreshToken = null;
  }

  deleteData() async {
    await StreamingSharedPreferences.instance.then((value) {
      value.clear();
      _token = null;
      _refreshToken = null;
    });
  }
}
