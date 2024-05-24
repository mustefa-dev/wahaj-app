
class Video {
  final String id;
  final String? duration;
  final String isFree;
  final String likeCount;
  final String viewCount;
  final int percentage;

  Video({
    required this.id,
    required this.duration,
    required this.isFree,
    required this.likeCount,
    required this.viewCount,
    required this.percentage,
  });

  factory Video.fromJson(Map<String, dynamic> json) {
    return Video(
      id: json['id'].toString(),
      duration: json['duration'],
      isFree: json['is_free'],
      likeCount: json['like_count'],
      viewCount: json['view_count'],
      percentage: json['percentage'].round(),
    );
  }

}
