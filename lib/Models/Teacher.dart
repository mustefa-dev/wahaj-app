class Teacher {
  final String id;
  final int userId;
  final String? description;

  Teacher({required this.id, required this.userId, this.description});

  factory Teacher.fromJson(Map<String, dynamic> json) {
    return Teacher(
        id: json['id'].toString(),
        userId: json['user_id'],
        description: json['description']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'user_id': userId, 'description': description};
  }
}
