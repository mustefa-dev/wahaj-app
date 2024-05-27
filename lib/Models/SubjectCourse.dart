class SubjectCourse {
  final String id;
  final String teacherName;
  final String? teacherImage;
  final String favoriteCount;
  final String duration;
  final String lastUpdateDate;

  SubjectCourse({
    required this.id,
    required this.teacherName,
    required this.teacherImage,
    required this.favoriteCount,
    required this.duration,
    required this.lastUpdateDate,
  });

  factory SubjectCourse.fromJson(Map<String, dynamic> json) {
    return SubjectCourse(
      id: json['id'].toString(),
      teacherName: json['teacher_name'],
      teacherImage: json['teacher_image'],
      favoriteCount: json['favorite_count'].toString(),
      duration: json['duration'],
      lastUpdateDate: json['last_updated_at'],
    );
  }
}
