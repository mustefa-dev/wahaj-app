class Replay {
  final String id;
  final String userId;
  final String userName;
  final String userImage;
  final String videoTitle;
  final String commentId;
  final String text;
  final String updateAt;

  Replay(
      {required this.id,
      required this.userId,
      required this.userName,
      required this.userImage,
      required this.commentId,
      required this.videoTitle,
      required this.text,
      required this.updateAt});

  factory Replay.fromJson(Map<String, dynamic> json) {
    return Replay(
        id: json['id'].toString(),
        userId: json['user_id'].toString(),
        userName: json['user_name'],
        userImage: json['user_image'],
        text: json['text'],
        commentId: json['user_comment_id'].toString(),
        videoTitle: json['video_title'],
        updateAt: json['updated_at']);
  }
}
