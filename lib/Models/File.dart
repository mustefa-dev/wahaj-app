class File {
  final String id;
  final String name;
  final String descriptionAR;
  final String descriptionEN;
  final String type;
  final String isFree;

File({
    required this.id,
    required this.name,
    required this.descriptionAR,
    required this.descriptionEN,
    required this.type,
    required this.isFree,
  });

  factory File.fromJson(Map<String, dynamic> json) {
    return File(
      id: json['id'].toString(),
      name: json['name'],
      descriptionEN: json['description_en'],
      descriptionAR: json['description_ar'],
      type: json['type'],
      isFree: json['is_free'].toString(),

    );
  }

}