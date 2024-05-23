class Favorite {
  final String id;
  final int userId;
  final String relatedTo;
  final int relatedId;

  Favorite(
      {required this.id,
      required this.userId,
      required this.relatedTo,
      required this.relatedId});

  factory Favorite.fromJson(Map<String, dynamic> json) {
    return Favorite(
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
