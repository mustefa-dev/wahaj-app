class Governorate {
  final String id;
  final String nameAR;
  final String nameEN;
  final List<Governorate>? cities;

  Governorate({
    required this.id,
    required this.nameAR,
    required this.nameEN,
    required this.cities
});

  factory Governorate.fromJson(Map<String, dynamic> json) {
    return Governorate(
        id: json['id'].toString(),
        nameEN: json['name_en'],
        nameAR: json['name_ar'],
        cities: json['cities'] != null ? getCitiesList(json['cities']) : null
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name_ar': nameAR,
      'name_en': nameEN,
    };
  }

  static getCitiesList(List<dynamic> items) {
    List<Governorate> cities = [];
    for (var element in items) {
      try {
        Governorate modal = Governorate.fromJson(element);
        cities.add(modal);
      } catch(e) {
        print(e);
      }
    }
    return cities;
  }

}