class Comment {
  final String id;
  final String userId;
  final String userName;
  final String userImage;
  final String videoId;
  final String videoTitle;
  String repliesCount;
  final String text;
  final String updatedAt;

  Comment(
      {required this.id,
      required this.userId,
      required this.userName,
      required this.userImage,
      required this.videoId,
      required this.videoTitle,
      required this.text,
      required this.updatedAt,
      required this.repliesCount});

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
        id: json['id'].toString(),
        userId: json['user_id']?.toString() ?? '',
        userName: json['user_name'] ?? '',
        userImage: json['user_image'] ?? '',
        videoId: json['video_id']?.toString() ?? '',
        repliesCount: json['replies_count'] == null ? "0" : json['replies_count'].toString(),
        text: json['text'] ?? '',
        videoTitle: json['video_title'] ?? '',
        updatedAt: json['updated_at'] ?? '');
  }
}