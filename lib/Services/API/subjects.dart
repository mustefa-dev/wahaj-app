import 'package:wahaj/Services/API/DIO/client.dart';

class SubjectsAPI {
  DioClient dioClient = DioClient();

  Future subjects() async {
    return await dioClient.dio.get('subjects');
  }

  Future subjectsWithCourses() async {
    return await dioClient.dio.get('subjects/with-courses');
  }
}