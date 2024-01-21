class Information {
  final int id;
  final String title;

  Information({required this.id, required this.title});

  factory Information.fromJson(Map<String, dynamic> parsedJson) {
    return Information(
        id: parsedJson['id'],
        title: parsedJson['name']
    );
  }

}


