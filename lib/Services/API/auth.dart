import 'package:dio/dio.dart';
import 'package:wahaj/Services/API/DIO/client.dart';

class AuthorizationAPI {
  DioClient dioClient = DioClient();

  String replaceArabicNumber(String input) {
    const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];

    for (int i = 0; i < english.length; i++) {
      input = input.replaceAll(arabic[i], english[i]);
    }
    return input;
  }

  // Register new student account
  Future register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    String? stageId,
    String? governorateId,
    String? cityId,
    String? schoolId,
  }) async {
    final data = {
      "fullName": fullName,
      "email": email,
      "phoneNumber": replaceArabicNumber(phone),
      "password": password,
    };
    if (stageId != null) data["stageId"] = stageId;
    if (governorateId != null) data["governorateId"] = governorateId;
    if (cityId != null) data["cityId"] = cityId;
    if (schoolId != null) data["schoolId"] = schoolId;

    return await dioClient.dio.post('auth/register', data: data);
  }

  // Login with email or phone
  Future login(String emailOrPhone, String password) async {
    return await dioClient.dio.post('auth/login', data: {
      "emailOrPhone": replaceArabicNumber(emailOrPhone),
      "password": password,
    });
  }

  // Logout
  Future logout(String refreshToken) async {
    return await dioClient.dio.post('auth/logout', data: {
      "refreshToken": refreshToken,
    });
  }

  // Refresh token
  Future refreshToken(String refreshToken) async {
    return await dioClient.dio.post('auth/refresh', data: {
      "refreshToken": refreshToken,
    });
  }

  // Forgot password - sends reset token
  Future forgotPassword(String email) async {
    return await dioClient.dio.post('auth/forgot-password', data: {
      "email": email,
    });
  }

  // Reset password with token
  Future resetPassword(String email, String token, String newPassword) async {
    return await dioClient.dio.post('auth/reset-password', data: {
      "email": email,
      "token": token,
      "newPassword": newPassword,
    });
  }

  // Change password (authenticated)
  Future changePassword(String currentPassword, String newPassword) async {
    return await dioClient.dio.post('auth/change-password', data: {
      "currentPassword": currentPassword,
      "newPassword": newPassword,
    });
  }

  // Get user profile
  Future getProfile() async {
    return await dioClient.dio.get('auth/profile');
  }

  // Update user profile
  Future updateProfile(Map<String, dynamic> data) async {
    return await dioClient.dio.put('auth/profile', data: data);
  }

  // Delete account
  Future delete() async {
    return await dioClient.dio.delete('auth/profile');
  }
}
