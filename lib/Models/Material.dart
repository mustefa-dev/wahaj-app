class Material {
  final String id;
  final String nameEN;
  final String nameAR;
  final String stageID;
  final String descriptionEN;
  final String descriptionAR;

  Material({
    required this.id,
    required this.nameAR,
    required this.nameEN,
    required this.stageID,
    required this.descriptionAR,
    required this.descriptionEN,
  });

  factory Material.fromJson(Map<String, dynamic> json) {
    return Material(
      id: json['id'].toString(),
      nameEN: json['name_en'],
      nameAR: json['name_ar'],
      stageID: json['stage_id'],
      descriptionEN: json['description_en'],
      descriptionAR: json['description_ar'],
    );
  }
}