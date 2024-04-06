import 'package:dio/dio.dart';
import 'package:wahaj/Services/API/DIO/client.dart';

class UsersAPI {
  DioClient dioClient = DioClient();

  Future changePassword(String previous, String password) async {
    FormData form = FormData();
    form.fields.add(MapEntry('new_password', password));
    form.fields.add(MapEntry('old_password', previous));
    return await dioClient.dio.post('users/change-password', data: form);
  }

  Future changeEmail(String email) async {
    FormData form = FormData();
    form.fields.add(MapEntry('email', email));
    return await dioClient.dio.post('users/change-email', data: form);
  }

  Future changePhoneNumber(String mobile) async {
    FormData form = FormData();
    form.fields.add(MapEntry('phone_number', mobile));
    return await dioClient.dio.post('change-phone-number/send-whatsapp-otp', data: form);
  }

  Future verifyChangedPhoneNumber(String mobile, String otp) async {
    FormData form = FormData();
    form.fields.add(MapEntry('phone_number', mobile));
    form.fields.add(MapEntry('otp', otp));
    return await dioClient.dio.post('change-phone-number/verify-and-change-phone-number', data: form);
  }


}

