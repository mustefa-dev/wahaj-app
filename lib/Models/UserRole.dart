class UserRole {
  final int id;
  final int userId;
  final int roleId;

  UserRole({required this.id, required this.userId, required this.roleId});

  factory UserRole.fromJson(Map<String, dynamic> json) {
    return UserRole(
        id: json['id'], userId: json['user_id'], roleId: json['role_id']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'user_id': userId, 'role_id': roleId};
  }
}
