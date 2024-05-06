import 'package:wahaj/Services/API/DIO/client.dart';

class StudentExamAPI {
  DioClient dioClient = DioClient();

  Future lastExam() async {
    return await dioClient.dio.get('student-exam/last');
  }

  Future startExam(int id, int subject) async {
    return await dioClient.dio.get('student-exam/start-exam', data: {
      "exam_type": id,
      "subject_id": subject,
    });
  }

  Future checkExam(dynamic body) async {
    return await dioClient.dio.post('student-exam/check-exam', data: {
      "exam_questions": body
    });
  }



}