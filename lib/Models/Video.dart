
class Video {
  final String id;
  final String? duration;
  final String isFree;
  final String? descriptionEN;
  final String? descriptionAR;
  final String likeCount;
  final String viewCount;
  final int? percentage;

  // {id: 75, duration: null, is_free: 1, like_count: 0, view_count: 0, percentage: 0}]
  // {id: 85, url: https://test.wepback.com/videos/vjSGbQz6GvARYBgQ4b1S/manifest.mpd, duration: 00:00:05, is_free: 1,
  // description_en: تجربة: تأثير الضوء على معدل التمثيل الضوئي في النبات, description_ar: تجربة: تأثير الضوء على معدل التمثيل الضوئي في النبات, like_count: 0, view_count: 0}

  Video({
    required this.id,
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
