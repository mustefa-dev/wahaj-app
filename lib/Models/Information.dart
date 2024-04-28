class Information {
  final int id;
  final String title;
  final String? description;

  Information({required this.id, required this.title, this.description});

  factory Information.fromJson(Map<String, dynamic> parsedJson) {
    return Information(
        id: parsedJson['id'],
        title: parsedJson['name'],
        description: parsedJson['description']
    );
  }

}


