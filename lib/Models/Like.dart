class Like {
  final String id;
  final int userId;
  final String relatedTo;
  final int relatedId;

  Like(
      {required this.id,
      required this.userId,
      required this.relatedTo,
      required this.relatedId});

  factory Like.fromJson(Map<String, dynamic> json) {
    return Like(
        id: json['id'].toString(),
        userId: json['user_id'],
        relatedTo: json['related_to'],
        relatedId: json['related_to_id']);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'related_to': relatedTo,
      'related_to_id': relatedId
    };
  }
}
