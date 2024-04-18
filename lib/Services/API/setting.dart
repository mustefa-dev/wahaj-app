import 'package:wahaj/Services/API/DIO/client.dart';

class SettingAPI {
  DioClient dioClient = DioClient();

  Future setting() async {
    return await dioClient.dio.get('settings/');
  }
}