import 'package:wahaj/Services/API/DIO/client.dart';

class MinisterialQuestionsAPI {
  DioClient dioClient = DioClient();

  Future questions() async {
    return await dioClient.dio.get('ministerial-question');
  }

  Future question(int id) async {
    return await dioClient.dio.get('ministerial-question/$id');
  }

}