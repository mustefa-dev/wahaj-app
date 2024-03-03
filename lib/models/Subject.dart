import 'package:wahaj/models/SubjectCourse.dart';
import 'package:wahaj/models/services.dart';

class Subject {
  final int id;
  final String nameEN;
  final String nameAR;
  final List<SubjectCourse> courses;

  Subject({
    required this.id,
    required this.nameAR,
    required this.nameEN,
    required this.courses,
  });

  factory Subject.fromJson(Map<String, dynamic> json) {
    print(getCoursesList(json['courses']));
    return Subject(
      id: json['subject_id'],
      nameEN: json['name_en'],
      nameAR: json['name_ar'],
      courses: getCoursesList(json['courses']),
    );
  }
}
