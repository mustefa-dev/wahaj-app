class SubjectCourse {
  final int id;
  final String teacherName;
  final String favoriteCount;
  final String duration;
  final String lastUpdateDate;

  SubjectCourse({
    required this.id,
    required this.teacherName,
    required this.favoriteCount,
    required this.duration,
    required this.lastUpdateDate,
  });

  factory SubjectCourse.fromJson(Map<String, dynamic> json) {
    return SubjectCourse(
      id: json['id'],
      teacherName: json['teacher_name'],
      favoriteCount: json['favorite_count'],
      duration: json['duration'],
      lastUpdateDate: json['last_updated_at'],
    );
  }
}
