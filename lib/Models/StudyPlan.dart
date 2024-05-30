class StudyPlanModal {
  final String id;
  final String title;
  final String image;
  final String text;
  final String language;

  StudyPlanModal(
      {required this.id,
        required this.title,
        required this.image,
        required this.text,
        required this.language});

  factory StudyPlanModal.fromJson(Map<String, dynamic> parsedJson) {
    return StudyPlanModal(
        id: parsedJson['id'].toString(),
        title: parsedJson['title'],
        image: parsedJson['image'],
        text: parsedJson['text'],
        language: parsedJson['language'],);
  }
}

