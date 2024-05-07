import 'package:wahaj/Services/API/DIO/client.dart';

class StudentVideoExamAPI {
  DioClient dioClient = DioClient();

  Future startExam(String id) async {
    return await dioClient.dio.post('student-video-exam/start-exam', data: {
      "video-id": id
    });
  }

  Future checkExam(String id, String question, String option) async {
    return await dioClient.dio.post('student-video-exam/check-exam', data:{
      "video_id": id,
      "question_id": question,
      "option_id": option
    });
  }

}