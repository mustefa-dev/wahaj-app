class GovernorateModal {
  final int id;
  final String name_ar;
  final String name_en;
  final List<GovernorateModal>? cities;

  GovernorateModal({
    required this.id,
    required this.name_ar,
    required this.name_en,
    required this.cities
});

  factory GovernorateModal.fromJson(Map<String, dynamic> json) {
    return GovernorateModal(
        id: json['id'],
        name_en: json['name_en'],
        name_ar: json['name_ar'],
        cities: json['cities'] != null ? getCitiesList(json['cities']) : null
    );
  }

  static getCitiesList(List<dynamic> items) {
    List<GovernorateModal> cities = [];
    for (var element in items) {
      try {
        GovernorateModal modal = GovernorateModal.fromJson(element);
        cities.add(modal);
      } catch(e) {
        print(e);
      }
    }
    return cities;
  }

}