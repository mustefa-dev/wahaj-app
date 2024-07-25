import 'package:wahaj/Services/API/DIO/client.dart';

class SubjectsAPI {
  DioClient dioClient = DioClient();

  Future subjects() async {
    return await dioClient.dio.get('subjects');
  }

  Future subjectsWithCourses() async {
    return await dioClient.dio.get('subjects/with-courses');
  }

  Future favoredVideos(String id) async {
    return await dioClient.dio.get('subjects/$id/favored-videos');
  }

  Future favoredFiles(String id) async {
    return await dioClient.dio.get('subjects/$id/favored-files');
  }

  Future favoredCourses(String id) async {
    return await dioClient.dio.get('subjects/$id/favored-courses');
  }
}