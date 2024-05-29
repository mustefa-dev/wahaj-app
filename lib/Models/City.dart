class City {
  final String id;
  final String nameAR;
  final String nameEN;
  final String governorateId;

  City({
    required this.id,
    required this.nameAR,
    required this.nameEN,
    required this.governorateId
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
        id: json['id'].toString(),
        nameAR: json['name_ar'],
        nameEN: json['name_en'],
        governorateId: json['governorate_id'].toString()
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name_ar': nameAR,
      'name_en': nameEN,
      'governorate_id': governorateId,
    };
  }
}