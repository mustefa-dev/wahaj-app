class School {
  final String id;
  final String nameAR;
  final String nameEN;
  final String address;
  final String cityId;

  // Simple constructor for creating with just name
  School({
    required this.id,
    String? name,
    String? nameAR,
    String? nameEN,
    String? address,
    String? cityId,
  })  : nameAR = nameAR ?? name ?? '',
        nameEN = nameEN ?? name ?? '',
        address = address ?? '',
        cityId = cityId ?? '';

  factory School.fromJson(Map<String, dynamic> json) {
    return School(
      id: json['id']?.toString() ?? '',
      nameAR: json['name_ar'] ?? json['nameAr'] ?? json['name'] ?? '',
      nameEN: json['name_en'] ?? json['nameEn'] ?? json['name'] ?? '',
      address: json['address'] ?? '',
      cityId: json['city_id']?.toString() ?? json['cityId']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name_ar': nameAR,
      'name_en': nameEN,
      'address': address,
      'city_id': cityId
    };
  }
}
