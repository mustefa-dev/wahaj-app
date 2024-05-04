import 'package:get/get.dart';
import 'package:wahaj/Models/ExamResult.dart';
import 'package:wahaj/Services/API/studentExam.dart';
import 'package:wahaj/models/CustomErrorException.dart';

class StudentExamController extends GetxController {
  StudentExamAPI studentExamAPI = StudentExamAPI();
  ExamResultModal? lastResult;
  int? subjectID;
  String? examType;

  lastExam() async {
    await studentExamAPI.lastExam().then((response) {
      lastResult = ExamResultModal.fromJson(response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  startExam() async {
    await studentExamAPI.startExam().then((response) {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  checkExam() async {
    await studentExamAPI.checkExam().then((response) {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }
}