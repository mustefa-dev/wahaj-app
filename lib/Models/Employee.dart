class Employee {
  final String id;
  final int userId;
  final String? position;

  Employee({required this.id, required this.userId, this.position});

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
        id: json['id'].toString(), userId: json['user_id'], position: json['position']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'user_id': userId, 'position': position};
  }
}
