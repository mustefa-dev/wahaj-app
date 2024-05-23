class Information {
  final String id;
  final String title;
  final String? description;

  Information({required this.id, required this.title, this.description});

  factory Information.fromJson(Map<String, dynamic> parsedJson) {
    return Information(
        id: parsedJson['id'].toString(),
        title: parsedJson['name'],
        description: parsedJson['description']
    );
  }

}


