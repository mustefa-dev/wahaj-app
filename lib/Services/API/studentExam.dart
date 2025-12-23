import 'package:wahaj/Services/API/DIO/client.dart';

class StudentExamAPI {
  DioClient dioClient = DioClient();

  Future lastExam() async {
    return await dioClient.dio.get('student-exam/last');
  }

  Future examList(String id) async {
    return await dioClient.dio.get('subjects/$id/exams/group-by-type');
  }

  Future startExam(int id, String subject, String exam) async {
    return await dioClient.dio.post('student-exam/start-exam', data: {
      "exam_type": id,
      "subject_id": subject,
      "exam_id": exam
    });
  }

  Future checkExam(String id, dynamic body) async {
    return await dioClient.dio.post('student-exam/check-exam', data: {
      "student_exam_id": id,
      "exam_questions": body
    });
  }



}