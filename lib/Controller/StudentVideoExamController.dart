import 'package:get/get.dart';
import 'package:wahaj/Services/API/StudentVideoExam.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class StudentVideoExamController extends GetxController {
  StudentVideoExamAPI studentVideoExamAPI = StudentVideoExamAPI();

  startExam() async {
    await studentVideoExamAPI.startExam("0").then((response) {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  checkExam() async {
    await studentVideoExamAPI.checkExam("", "", "").then((response) {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }
}