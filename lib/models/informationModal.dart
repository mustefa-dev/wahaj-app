class InformationModal {
  final String id;
  final String title;
  int? does;
  String? date;

  InformationModal({required this.id, required this.title, this.does, this.date});

  factory InformationModal.fromJson(Map<String, dynamic> parsedJson) {
    return InformationModal(
        id: parsedJson['id'],
        title: parsedJson['name']
    );
  }

}
