
class Video {
  final String id;
  final String? title;
  final String? duration;
  final String isFree;
  final String? descriptionEN;
  final String? descriptionAR;
  final String likeCount;
  final String viewCount;
  final int? percentage;

  Video({
    required this.id,
    required this.title,
    required this.duration,
    required this.isFree,
    required this.descriptionEN,
    required this.descriptionAR,
    required this.likeCount,
    required this.viewCount,
    required this.percentage,
  });

  factory Video.fromJson(Map<String, dynamic> json) {
    return Video(
      id: json['id'].toString(),
      title: json['title'],
      duration: json['duration'],
      descriptionEN: json['description_en'],
      descriptionAR: json['description_ar'],
      isFree: json['is_free'].toString(),
      likeCount: json['like_count'].toString(),
      viewCount: json['view_count'].toString(),
      percentage: json['percentage'] != null ? json['percentage'].round() : json['percentage'],
    );
  }

}
