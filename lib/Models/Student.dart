class Student {
  final String id;
  final int userId;
  final String? schoolName;
  final int? stageId;
  final int? points;

  Student(
      {required this.id,
      required this.userId,
      this.schoolName,
      this.stageId,
      this.points});

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
        id: json['id'].toString(),
        userId: json['user_id'],
        schoolName: json['school_name'],
        stageId: json['stage_id'],
        points: json['points']);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'school_name': schoolName,
      'stage_id': stageId,
      'points': points
    };
  }
}
