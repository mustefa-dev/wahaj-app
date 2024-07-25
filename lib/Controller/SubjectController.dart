import 'package:get/get.dart';
import 'package:wahaj/Services/API/subjects.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Models/Subject.dart';

class SubjectController extends GetxController {
  SubjectsAPI subjectsAPI = SubjectsAPI();
  List<Subject> subjects = [];
  int selected = 0;

  getSubjectsList() async {
    if(subjects.isNotEmpty) return;

    await subjectsAPI.subjectsWithCourses().then((response) {
      response.data.forEach((item) {
        subjects.add(Subject.fromJson(item));
      });
      selected = subjects.isNotEmpty ? subjects[0].id : 0;
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  getFavoriteFiles(int id) async {
    await subjectsAPI.favoredFiles(id.toString()).then((response) {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }



}