class NotificationModal {
  final String id;
  final String titleAR;
  final String titleEN;
  final String bodyAR;
  final String bodyEN;
  final String createdAt;
  final String updatedAt;

  NotificationModal(
      {required this.id,
      required this.titleAR,
      required this.titleEN,
      required this.bodyAR,
      required this.bodyEN,
      required this.createdAt,
      required this.updatedAt});

  factory NotificationModal.fromJson(Map<String, dynamic> parsedJson) {
    return NotificationModal(
        id: parsedJson['id'].toString(),
        titleAR: parsedJson['title_ar'],
        titleEN: parsedJson['title_en'],
        bodyAR: parsedJson['body_ar'],
        bodyEN: parsedJson['body_en'],
        createdAt: parsedJson['created_at'],
        updatedAt: parsedJson['updated_at']);
  }
}
