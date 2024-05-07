class StudentRank {
  final int id;
  final String name;
  final String studentImage;
  final String points;

  StudentRank(
      {required this.id,
        required this.name,
        required this.studentImage,
        required this.points,
      });

  factory StudentRank.fromJson(Map<String, dynamic> json) {
    return StudentRank(
      id: json['id'],
      name: json['name'],
      studentImage: json['student_image'],
      points: json['points'],
    );
  }
}