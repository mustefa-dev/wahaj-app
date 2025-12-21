import 'package:wahaj/Services/API/DIO/client.dart';

class UsersAPI {
  DioClient dioClient = DioClient();

  // Change password (authenticated user)
  Future changePassword(String currentPassword, String newPassword) async {
    return await dioClient.dio.post('auth/change-password', data: {
      "currentPassword": currentPassword,
      "newPassword": newPassword,
    });
  }

  // Update profile
  Future updateProfile({
    String? fullName,
    String? phoneNumber,
    String? imageUrl,
    String? stageId,
    String? governorateId,
    String? cityId,
    String? schoolId,
  }) async {
    final data = <String, dynamic>{};
    if (fullName != null) data["fullName"] = fullName;
    if (phoneNumber != null) data["phoneNumber"] = phoneNumber;
    if (imageUrl != null) data["imageUrl"] = imageUrl;
    if (stageId != null) data["stageId"] = stageId;
    if (governorateId != null) data["governorateId"] = governorateId;
    if (cityId != null) data["cityId"] = cityId;
    if (schoolId != null) data["schoolId"] = schoolId;

    return await dioClient.dio.put('auth/profile', data: data);
  }

  // Get profile
  Future getProfile() async {
    return await dioClient.dio.get('auth/profile');
  }
}
