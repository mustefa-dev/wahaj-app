import 'package:get/get.dart';
import 'package:wahaj/Models/CourseDetail.dart';
import 'package:wahaj/Services/API/courses.dart';
import 'package:wahaj/Models/Course.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class CoursesController extends GetxController {
  CoursesAPI coursesAPI = CoursesAPI();
  List<Course> courses = [];
  CourseDetails? courseDetails;

  topRatedCoursesList() async {
    if(courses.isNotEmpty) return;

    await coursesAPI.topRated().then((response) {
      print("---------------");
      response.data.forEach((item) {
        courses.add(Course.fromJson(item));
      });
      print(response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  courseWithDetails(String id) async {
    await coursesAPI.courseWithDetails(id).then((response) {
      courseDetails = CourseDetails.fromJson(response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }
}