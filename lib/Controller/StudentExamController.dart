import 'package:get/get.dart';
import 'package:wahaj/Models/Exam.dart';
import 'package:wahaj/Models/ExamResult.dart';
import 'package:wahaj/Models/Question.dart';
import 'package:wahaj/Models/StudentExam.dart';
import 'package:wahaj/Models/SubjectExams.dart';
import 'package:wahaj/Services/API/studentExam.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class StudentExamController extends GetxController {
  StudentExamAPI studentExamAPI = StudentExamAPI();
  ExamResultModal? lastResult;
  List<Question> list = [];
  List<dynamic> result = [];
  List<SubjectExam> exams = [];
  Exam? exam;
  StudentExam? studentExam;
  int? subjectID;
  int? examType;
  String? answer;
  String? choiceID;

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
    await studentExamAPI.startExam(examType ?? 1, subjectID!, id).then((response) {
      exam = Exam.fromJson(response.data['exam']);
      studentExam = StudentExam.fromJson(response.data['student_exam']);
      response.data['questions'].forEach((item) {
        list.add(Question.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

checkExam() async {
    await studentExamAPI.checkExam(result).then((response) {}).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }
}
