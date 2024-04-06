import 'dart:io';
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
}