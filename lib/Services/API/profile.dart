import 'package:dio/dio.dart';
import 'package:wahaj/Services/API/DIO/client.dart';

class ProfileAPI {
  DioClient dioClient = DioClient();

  Future update(String name) async {
    FormData form = FormData();
    form.fields.add(MapEntry('name', name));
    return await dioClient.dio.post('my-profile', data: form);
  }
}