import 'package:wahaj/Models/CourseSubject.dart';

class CourseDetails {
  final String teacherName;
  final String teacherImage;
  final String studentStageEN;
  final String studentStageAR;
  final String teacherDescriptionAR;
  final String teacherDescriptionEN;
  final String courseDuration;
  final String courseDescription;
  final String videoCount;
  final CourseSubject subject;
  String isFavored;

  CourseDetails({
    required this.teacherName,
    required this.teacherImage,
    required this.studentStageEN,
    required this.studentStageAR,
    required this.teacherDescriptionAR,
    required this.teacherDescriptionEN,
    required this.courseDuration,
    required this.courseDescription,
    required this.videoCount,
    required this.subject,
    required this.isFavored
  });

  factory CourseDetails.fromJson(Map<String, dynamic> json) {

    return CourseDetails(
        teacherName: json['teacher_name'],
        teacherImage: json['teacher_image'],
        studentStageEN: json['student_stage_en'],
        studentStageAR: json['student_stage_ar'],
        teacherDescriptionAR: json['teacher_description_ar'],
        teacherDescriptionEN: json['teacher_description_en'],
        courseDuration: json['course_duration'],
        courseDescription: json['course_description'],
        videoCount: json['videos_count'].toString(),
        subject: CourseSubject.fromJson(json['subject']),
      isFavored: json['is_favored'].toString()
    );
  }
}
