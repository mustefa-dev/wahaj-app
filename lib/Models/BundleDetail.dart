import 'package:wahaj/Models/BundleSubject.dart';

class BundleDetails {
  final String teacherName;
  final String teacherImage;
  final String studentStageEN;
  final String studentStageAR;
  final String teacherDescriptionAR;
  final String teacherDescriptionEN;
  final String bundleDuration;
  final String bundleDescription;
  final String videoCount;
  final BundleSubject subject;
  String isFavored;

  BundleDetails({
    required this.teacherName,
    required this.teacherImage,
    required this.studentStageEN,
    required this.studentStageAR,
    required this.teacherDescriptionAR,
    required this.teacherDescriptionEN,
    required this.bundleDuration,
    required this.bundleDescription,
    required this.videoCount,
    required this.subject,
    required this.isFavored
  });

  factory BundleDetails.fromJson(Map<String, dynamic> json) {

    return BundleDetails(
        teacherName: json['teacher_name'],
        teacherImage: json['teacher_image'],
        studentStageEN: json['student_stage_en'],
        studentStageAR: json['student_stage_ar'],
        teacherDescriptionAR: json['teacher_description_ar'],
        teacherDescriptionEN: json['teacher_description_en'],
        bundleDuration: json['course_duration'],
        bundleDescription: json['course_description'],
        videoCount: json['videos_count'].toString(),
        subject: BundleSubject.fromJson(json['subject']),
      isFavored: json['is_favored'].toString()
    );
  }
}
