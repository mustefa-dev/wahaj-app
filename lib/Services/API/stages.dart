import 'package:wahaj/Services/API/DIO/client.dart';

class StagesAPI {
  DioClient dioClient = DioClient();

  Future stages() async {
    return await dioClient.dio.get('stages');
  }
}