class Favorite {
  final String id;
  final String title;
  final String thumbnail;
  final String? courseTitle;
  final String? courseID;


  Favorite(
      {required this.id,
      required this.title,
        required this.thumbnail,
        required this.courseID,
        required this.courseTitle,});

  factory Favorite.fromJson(Map<String, dynamic> json) {
    return Favorite(
        id: json['id'].toString(),
        title: json['title'],
      thumbnail: json['thumbnail'],
      courseTitle: json['course_title'],
        courseID: json['course_id'] != null ? json['course_id'].toString() : json['course_id'],);
  }

}
