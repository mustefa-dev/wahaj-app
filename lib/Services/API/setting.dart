import 'package:wahaj/Services/API/DIO/client.dart';

class SettingAPI {
  DioClient dioClient = DioClient();

  Future setting(String key) async {
    return await dioClient.dio.get('settings/find-by-key/$key');
  }
}