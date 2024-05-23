class Comment {
  final String id;
  final int userId;
  final int videoId;
  final String text;
  final String createdAt;
  final String updatedAt;

  Comment(
      {required this.id,
      required this.userId,
      required this.videoId,
      required this.text,
      required this.createdAt,
      required this.updatedAt});

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
        id: json['id'].toString(),
        userId: json['user_id'],
        videoId: json['video_id'],
        text: json['text'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at']);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'video_id': videoId,
      'text': text,
      'created_at': createdAt,
      'updated_at': updatedAt
    };
  }
}
