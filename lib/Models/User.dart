class User {
  final String id;
  final String? name;
  final String phone;
  final String? email;
  final bool? isEmailVerified;
  final DateTime? createdAt;
  final bool? status;
  final String? password;
  final String? image;

  User(
      {required this.id,
      this.name,
      required this.phone,
      this.email,
      this.isEmailVerified,
      this.createdAt,
      this.status,
      this.password,
      this.image});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
        id: json['id'].toString(),
        name: json['name'],
        phone: json['phone'],
        email: json['email'],
        isEmailVerified: json['is_email_verified'],
        createdAt: DateTime.parse(json['created_at']),
        status: json['status'],
        password: json['password'],
        image: json['image']);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'is_email_verified': isEmailVerified,
      'created_at': createdAt,
      'status': status,
      'password': password,
      'image': image
    };
  }
}
