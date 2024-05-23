class IBCategoryTypeModal {
  final String id;
  final String nameAR;
  final String nameEN;

  IBCategoryTypeModal(
      {required this.id, required this.nameEN, required this.nameAR});

  factory IBCategoryTypeModal.fromJson(Map<String, dynamic> json) {
    return IBCategoryTypeModal(
      id: json['id'].toString(),
      nameEN: json['name_en'],
      nameAR: json['name_ar'],
    );
  }
}
