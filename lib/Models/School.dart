class School {
  final String id;
  final String nameAR;
  final String nameEN;
  final String address;
  final String cityId;

  School({
    required this.id,
    required this.nameAR,
    required this.nameEN,
    required this.address,
    required this.cityId
});

  factory School.fromJson(Map<String, dynamic> json) {
    return School(
        id: json['id'].toString(),
        nameAR: json['name_ar'],
        nameEN: json['name_en'],
        address: json['address'],
        cityId: json['city_id'].toString());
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