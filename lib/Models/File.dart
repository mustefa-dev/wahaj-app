class File {
  final String id;
  final String name;
  final String? url;
  final String descriptionAR;
  final String descriptionEN;
  final String type;
  final String? isFree;
  String isFavorite;

  File({
    required this.id,
    required this.name,
    required this.url,
    required this.descriptionAR,
    required this.descriptionEN,
    required this.type,
    required this.isFree,
    required this.isFavorite
  });

  factory File.fromJson(Map<String, dynamic> json) {
    return File(
      id: json['id'].toString(),
      name: json['name'],
      url: json['url'],
      descriptionEN: json['description_en'],
      descriptionAR: json['description_ar'],
      type: json['type'],
      isFree: json['is_free'].toString(),
      isFavorite: json['is_favorite'].toString(),
    );
  }

}