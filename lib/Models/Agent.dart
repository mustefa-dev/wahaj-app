class Agent {
  final String id;
  final int userId;
  final String? officeName;
  final String? location;

  Agent(
      {required this.id, required this.userId, this.officeName, this.location});

  factory Agent.fromJson(Map<String, dynamic> json) {
    return Agent(
        id: json['id'].toString(),
        userId: json['user_id'],
        officeName: json['office_name'],
        location: json['location']);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'office_name': officeName,
      'location': location
    };
  }
}
