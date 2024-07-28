import 'package:wahaj/Services/API/DIO/client.dart';

class CoursesAPI {
  DioClient dioClient = DioClient();

  Future topRated() async {
    return await dioClient.dio.get('courses/with-filters?filters=top');
  }

  Future courseWithDetails(String id) async {
    return await dioClient.dio.get('courses/$id/course-with-details');
  }

  Future courseFavorite(String id) async {
    return await dioClient.dio.post('courses/$id/toggle-favorite');
  }
}

