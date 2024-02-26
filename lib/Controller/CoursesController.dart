import 'package:get/get.dart';
import 'package:wahaj/Services/API/courses.dart';
import 'package:wahaj/models/Course.dart';
import 'package:wahaj/models/CourseDetail.dart';
import 'package:wahaj/models/CustomErrorException.dart';

class CoursesController extends GetxController {
  CoursesAPI coursesAPI = CoursesAPI();
  List<Course> courses = [];
  CourseDetails? courseDetails;

  topRatedCoursesList() async {
    if(courses.isNotEmpty) return;

    await coursesAPI.topRated().then((response) {
      response.data.forEach((item) {
        courses.add(Course.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  courseWithDetails(int id) async {
    await coursesAPI.courseWithDetails(id).then((response) {
      courseDetails = CourseDetails.fromJson(response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }
}