class Favorite {
  final String id;
  final String title;
  final String? courseTitle;
  final String? courseID;


  Favorite(
      {required this.id,
      required this.title,
        required this.courseID,
        required this.courseTitle,});

  factory Favorite.fromJson(Map<String, dynamic> json) {
    return Favorite(
        id: json['id'].toString(),
        title: json['title'],
        courseTitle: json['course_title'],
        courseID: json['course_id'] != null ? json['course_id'].toString() : json['course_id'],);
  }

}
