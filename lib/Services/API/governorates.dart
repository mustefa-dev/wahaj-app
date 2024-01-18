import 'package:wahaj/Services/API/DIO/client.dart';

class GovernoratesAPI {
  DioClient dioClient = DioClient();

  Future governorates() async {
    return await dioClient.dio.get('governorates');
  }
}