class City {
  final String id;
  final String nameAR;
  final String nameEN;
  final String governorateId;

  City({
    required this.id,
    String? name,
    String? nameAR,
    String? nameEN,
    String? governorateID,
    String? governorateId,
  })  : nameAR = nameAR ?? name ?? '',
        nameEN = nameEN ?? name ?? '',
        governorateId = governorateId ?? governorateID ?? '';

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id']?.toString() ?? '',
      nameAR: json['name_ar'] ?? json['nameAr'] ?? json['name'] ?? '',
      nameEN: json['name_en'] ?? json['nameEn'] ?? json['name'] ?? '',
      governorateId: json['governorate_id']?.toString() ?? json['governorateId']?.toString() ?? '',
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
