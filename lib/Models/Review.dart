class Review {
  final String id;
  final String videoId;
  final String title;
  final String descriptionAR;
  final String descriptionEN;

  Review({
    required this.id,
    required this.videoId,
    required this.title,
    required this.descriptionEN,
    required this.descriptionAR
});

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'].toString(),
      videoId: json['video_id'],
      title: json['video_title'],
      descriptionAR: json['description_ar'],
      descriptionEN: json['description_en'],
    );
  }
}
