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
      favoriteCount: json['favorite_count'],
      duration: json['duration'],
      lastUpdateDate: json['last_updated_at'],
    );
  }
}

// {id: 18, teacher_name: Maytham, teacher_image: https://via.placeholder.com/640x480.png/009933?text=explicabo,
// favorite_count: 0, duration: 00:00:50, last_updated_at: 2024-05-11T16:11:26.000000Z},