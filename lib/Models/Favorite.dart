class FavoriteVideo {
  final String id;
  final String title;
  final String thumbnail;
  final String? bundleTitle;
  final String? bundleID;

  FavoriteVideo(
      {required this.id,
      required this.title,
        required this.thumbnail,
        required this.bundleID,
        required this.bundleTitle,});

  factory FavoriteVideo.fromJson(Map<String, dynamic> json) {
    return FavoriteVideo(
        id: json['id'].toString(),
        title: json['title'],
      thumbnail: json['thumbnail'],
      bundleTitle: json['course_title'],
        bundleID: json['course_id'] != null ? json['course_id'].toString() : json['course_id'],);
  }

}
