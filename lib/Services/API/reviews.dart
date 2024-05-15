import 'package:wahaj/Services/API/DIO/client.dart';

class ReviewAPI {
  DioClient dioClient = DioClient();

  Future courses(int id) async {
    return await dioClient.dio.get('reviews/by-course-id?course_id=$id');
  }

  // Future courses(String id) async {
  //   return await dioClient.dio.get('reviews/by-course-id?course_id=$id');
  // }

}