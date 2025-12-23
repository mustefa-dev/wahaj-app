import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Services/API/profile.dart';

class ProfileController extends GetxController {
  ProfileAPI profileAPI = ProfileAPI();

  /// Update user's full name
  updateName(String name) async {
    await profileAPI.updateName(name).then((response) {
      // Name updated successfully
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  /// Update user profile with multiple fields
  updateProfile({
    String? fullName,
    String? phoneNumber,
    String? imageUrl,
    String? stageId,
    String? governorateId,
    String? cityId,
    String? schoolId,
  }) async {
    await profileAPI.updateProfile(
      fullName: fullName,
      phoneNumber: phoneNumber,
      imageUrl: imageUrl,
      stageId: stageId,
      governorateId: governorateId,
      cityId: cityId,
      schoolId: schoolId,
    ).then((response) {
      // Profile updated successfully
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }
}