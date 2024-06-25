import 'package:dio/dio.dart';
import 'package:wahaj/Services/API/DIO/client.dart';

class UserSessionAPI {
  DioClient dioClient = DioClient();

  Future sessions() async {
    return await dioClient.dio.get('user-sessions/for-auth-user');
  }

  Future create(String? platform, String? device, String? location, String? token) async {
    FormData form = FormData();
    if(platform != null) form.fields.add(MapEntry('platform', platform));
    if(device != null) form.fields.add(MapEntry('device', device));
    if(location != null) form.fields.add(MapEntry('location', location));
    if(token != null) form.fields.add(MapEntry('device_token', token));
    return await dioClient.dio.post('user-sessions/update-or-create', data: form);
  }

  Future delete(String id) async {
    return await dioClient.dio.delete('user-sessions/$id');
  }
}