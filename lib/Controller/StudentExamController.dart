import 'package:get/get.dart';
import 'package:wahaj/Models/ExamData.dart';
import 'package:wahaj/Models/ExamResult.dart';
import 'package:wahaj/Models/SubjectExams.dart';
import 'package:wahaj/Services/API/studentExam.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class StudentExamController extends GetxController {
  StudentExamAPI studentExamAPI = StudentExamAPI();
  List<SubjectExam> exams = [];
  ExamResultModal? lastResult;
  String? subjectID;
  int? examType;
  ExamData? studentExam;
  List<dynamic> result = [];

  lastExam() async {

    await studentExamAPI.lastExam().then((response) {
      lastResult = ExamResultModal.fromJson(response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  examList() async {
    exams = [];

    await studentExamAPI.examList(subjectID!).then((response) {
      response.data.forEach((item) {
        exams.add(SubjectExam.fromJson(item));
      });
      }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }


  startExam(String id) async {
    result = [];
    await studentExamAPI.startExam(examType ?? 1, subjectID!, id).then((response) {
      studentExam = ExamData.fromJson(response.data);
      print(response.data);
      print(studentExam!.questions.multiChoice.length);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

checkExam() async {
    return await studentExamAPI.checkExam(studentExam!.studentExamID, result).then((response) {
      return response;
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }
}
