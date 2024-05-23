class RolePermission {
  final String id;
  final int roleId;
  final int permissionId;

  RolePermission(
      {required this.id, required this.roleId, required this.permissionId});

  factory RolePermission.fromJson(Map<String, dynamic> json) {
    return RolePermission(
        id: json['id'].toString(),
        roleId: json['role_id'],
        permissionId: json['permission_id']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'role_id': roleId, 'permission_id': permissionId};
  }
}
