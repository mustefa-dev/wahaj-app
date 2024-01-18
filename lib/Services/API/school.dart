import 'package:wahaj/Services/API/DIO/client.dart';

class SchoolsAPI {
  DioClient dioClient = DioClient();

  Future schools() async {
    return await dioClient.dio.get('schools');
  }
}