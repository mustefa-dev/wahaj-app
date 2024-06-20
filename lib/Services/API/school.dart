import 'package:wahaj/Services/API/DIO/client.dart';

class SchoolsAPI {
  DioClient dioClient = DioClient();

  Future schools(String id) async {
    return await dioClient.dio.get('schools/by-city/$id');
  }
}