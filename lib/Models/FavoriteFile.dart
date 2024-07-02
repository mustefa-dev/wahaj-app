class FavoriteFile {
  final String id;
  final String name;
  final String url;
  final String descriptionEN;
  final String descriptionAR;

  FavoriteFile(
      {required this.id,
        required this.name,
        required this.url,
        required this.descriptionEN,
        required this.descriptionAR,});

  factory FavoriteFile.fromJson(Map<String, dynamic> json) {
    return FavoriteFile(
      id: json['id'].toString(),
      name: json['name'],
      url: json['url'],
      descriptionEN: json['description_en'],
      descriptionAR: json['description_ar']
    );
  }

}
