import 'package:wahaj/Services/API/DIO/client.dart';

class StudentExamAPI {
  DioClient dioClient = DioClient();

  Future lastExam() async {
    return await dioClient.dio.get('student-exam/last');
  }

}