import 'package:wahaj/Models/Course.dart';
import 'package:wahaj/Models/Services.dart';

class Subject {
  final int id;
  final String nameEN;
  final String nameAR;
  final List<Course> courses;

  Subject({
    required this.id,
    required this.nameAR,
    required this.nameEN,
    required this.courses,
  });

  factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject(
      id: json['subject_id'],
      nameEN: json['name_en'],
      nameAR: json['name_ar'],
      courses: getCoursesList(json['courses'], json['name_en'], json['name_ar']),
    );
  }
}