import 'package:wahaj/Services/API/DIO/client.dart';

class CoursesAPI {
  DioClient dioClient = DioClient();

  Future topRated() async {
    return await dioClient.dio.get('courses/top-rated');
  }

  Future courseWithDetails(int id) async {
    return await dioClient.dio.get('courses/$id/course-with-details');
  }
}