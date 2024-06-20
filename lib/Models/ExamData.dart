import 'package:wahaj/Models/StudentExam.dart';

class ExamData {
  final String examID;
  final String studentExamID;
  final String examNameAR;
  final String examNameEN;
  final int examScore;
  final StudentExam questions;

  ExamData(
      {
        required this.examID,
        required this.studentExamID,
        required this.examNameAR,
        required this.examNameEN,
        required this.examScore,
        required this.questions
      });

  factory ExamData.fromJson(Map<String, dynamic> json) {
    return ExamData(
      examID: json['exam_data']['exam_id'].toString(),
      studentExamID: json['exam_data']['student_exam_id'].toString(),
      examNameEN: json['exam_data']['exam_name_en'],
      examNameAR: json['exam_data']['exam_name_ar'],
      examScore: json['exam_data']['exam_score'],
      questions: StudentExam.fromJson(json['questions']),
    );
  }
}
