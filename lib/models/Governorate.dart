class Governorate {
  final int id;
  final String name_ar;
  final String name_en;
  final List<Governorate>? cities;

  Governorate({
    required this.id,
    required this.name_ar,
    required this.name_en,
    required this.cities
});

  factory Governorate.fromJson(Map<String, dynamic> json) {
    return Governorate(
        id: json['id'],
        name_en: json['name_en'],
        name_ar: json['name_ar'],
        cities: json['cities'] != null ? getCitiesList(json['cities']) : null
    );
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