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
      response.data.forEach((item) {
        courses.add(Course.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  addCourseToFavorite(String id) async {
    return await coursesAPI.courseFavorite(id).then((response) {
      return response.data['Favorite Count'].toString();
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