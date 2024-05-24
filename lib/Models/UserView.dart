class UserView {
  final String id;
  final int userId;
  final int videoId;
  final int watchTime;

  UserView(
      {required this.id,
      required this.userId,
      required this.videoId,
      required this.watchTime});

  factory UserView.fromJson(Map<String, dynamic> json) {
    return UserView(
        id: json['id'].toString(),
        userId: json['user_id'],
        videoId: json['video_id'],
        watchTime: json['watch_time']);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'video_id': videoId,
      'watch_time': watchTime
    };
  }
}
