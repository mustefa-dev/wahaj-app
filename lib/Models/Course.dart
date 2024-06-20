class Course {
  final String id;
  final String? teacherImage;
  final String? teacherName;
  final String subjectNameAR;
  final String subjectNameEN;
  final String favoriteCount;
  final String duration;
  final String lastUpdateDate;

  Course({
    required this.id,
    required this.teacherName,
    required this.teacherImage,
    required this.subjectNameAR,
    required this.subjectNameEN,
    required this.favoriteCount,
    required this.duration,
    required this.lastUpdateDate,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
        id: json['id'].toString(),
        teacherImage: json['teacher_image'],
        teacherName: json['teacher_name'],
        subjectNameEN: json['subject_name_en'],
        subjectNameAR: json['subject_name_ar'],
        favoriteCount: json['favorite_count'].toString(),
        duration: json['duration'],
      lastUpdateDate: json['last_update_date'],
    );
  }

}