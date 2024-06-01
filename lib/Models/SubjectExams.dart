import 'package:wahaj/Models/Exam.dart';
import 'package:wahaj/Models/Services.dart';

class SubjectExam {
  final String id;
  final String nameEN;
  final String nameAR;
  final List<Exam> exams;

  SubjectExam({
    required this.id,
    required this.nameEN,
    required this.nameAR,
    required this.exams,
  });

  factory SubjectExam.fromJson(Map<String, dynamic> json) {
    return SubjectExam(
        id: json['id'].toString(),
        nameAR: json['name_ar'],
        nameEN: json['name_en'],
        exams: getExamsList(json['exams'])
    );
  }
}