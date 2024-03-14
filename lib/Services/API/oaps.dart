import 'package:wahaj/Services/API/DIO/client.dart';

class OapsAPI {
  DioClient dioClient = DioClient();

  Future oaps() async {
    return await dioClient.dio.get('oaps/active-oaps');
  }

}