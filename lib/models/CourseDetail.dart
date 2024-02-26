import 'package:wahaj/models/CourseSubject.dart';

class CourseDetails {
  final String teacherName;
  final String teacherDescriptionAR;
  final String teacherDescriptionEN;
  final String courseDuration;
  final String courseDescription;
  final String videoCount;
  final CourseSubject subject;

  CourseDetails({
    required this.teacherName,
    required this.teacherDescriptionAR,
    required this.teacherDescriptionEN,
    required this.courseDuration,
    required this.courseDescription,
    required this.videoCount,
    required this.subject,
  });

  factory CourseDetails.fromJson(Map<String, dynamic> json) {

    return CourseDetails(
        teacherName: json['teacher_name'],
        teacherDescriptionAR: json['teacher_description_ar'],
        teacherDescriptionEN: json['teacher_description_en'],
        courseDuration: json['course_duration'],
        courseDescription: json['course_description'],
        videoCount: json['videos_count'].toString(),
        subject: CourseSubject.fromJson(json['subject'])
    );
  }
}
