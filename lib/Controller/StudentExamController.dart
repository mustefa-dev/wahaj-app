import 'package:get/get.dart';
import 'package:wahaj/Services/API/studentExam.dart';
import 'package:wahaj/models/CustomErrorException.dart';

class StudentExamController extends GetxController {
  StudentExamAPI studentExamAPI = StudentExamAPI();

  lastExam() async {
    await studentExamAPI.lastExam().then((response) {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}