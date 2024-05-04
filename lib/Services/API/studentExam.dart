import 'package:wahaj/Services/API/DIO/client.dart';

class StudentExamAPI {
  DioClient dioClient = DioClient();

  Future lastExam() async {
    return await dioClient.dio.get('student-exam/last');
  }

  Future startExam() async {
    return await dioClient.dio.get('student-exam/start-exam', data: {
      "exam_type": 1
    });
  }

  Future checkExam() async {
    return await dioClient.dio.get('student-exam/check-exam');
  }



}