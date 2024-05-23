class CommentReply {
  final String id;
  final int userId;
  final int commentId;
  final String text;
  final String createdAt;
  final String updatedAt;

  CommentReply(
      {required this.id,
      required this.userId,
      required this.commentId,
      required this.text,
      required this.createdAt,
      required this.updatedAt});

  factory CommentReply.fromJson(Map<String, dynamic> json) {
    return CommentReply(
        id: json['id'].toString(),
        userId: json['user_id'],
        commentId: json['comment_id'],
        text: json['text'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at']);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'comment_id': commentId,
      'text': text,
      'created_at': createdAt,
      'updated_at': updatedAt
    };
  }
}
