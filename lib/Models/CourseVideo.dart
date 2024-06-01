
class CourseVideo {
  final String id;
  final String title;
  final String url;
  final String duration;
  final String isFree;
  final String descriptionEN;
  final String descriptionAR;
  final String likeCount;
  final String viewCount;

  CourseVideo({
    required this.id,
    required this.title,
    required this.url,
    required this.duration,
    required this.isFree,
    required this.descriptionEN,
    required this.descriptionAR,
    required this.likeCount,
    required this.viewCount,
  });

  factory CourseVideo.fromJson(Map<String, dynamic> json) {
    return CourseVideo(
      id: json['id'].toString(),
      url: json['url'],
      title: json['title'],
      duration: json['duration'],
      descriptionAR: json['description_ar'],
      descriptionEN: json['description_en'],
      isFree: json['is_free'].toString(),
      likeCount: json['like_count'].toString(),
      viewCount: json['view_count'].toString(),
    );
  }

}
