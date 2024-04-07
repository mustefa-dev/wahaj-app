import 'package:wahaj/Services/API/DIO/client.dart';

class ExamsAPI {
  DioClient dioClient = DioClient();

  Future exams() async {
    return await dioClient.dio.get('exams/');
  }
}