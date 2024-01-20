class InformationModal {
  final int id;
  final String title;

  InformationModal({required this.id, required this.title});

  factory InformationModal.fromJson(Map<String, dynamic> parsedJson) {
    return InformationModal(
        id: parsedJson['id'],
        title: parsedJson['name']
    );
  }

}


