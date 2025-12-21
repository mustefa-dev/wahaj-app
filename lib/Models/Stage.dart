class Stage {
  final String id;
  final String nameAR;
  final String nameEN;
  final String sequence;

  Stage({
    required this.id,
    String? name,
    String? nameAR,
    String? nameEN,
    String? sequence,
  })  : nameAR = nameAR ?? name ?? '',
        nameEN = nameEN ?? name ?? '',
        sequence = sequence ?? '';

  factory Stage.fromJson(Map<String, dynamic> json) {
    return Stage(
      id: json['id']?.toString() ?? '',
      nameAR: json['name_ar'] ?? json['nameAr'] ?? json['name'] ?? '',
      nameEN: json['name_en'] ?? json['nameEn'] ?? json['name'] ?? '',
      sequence: json['sequence']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name_ar': nameAR,
      'name_en': nameEN,
      'sequence': sequence,
    };
  }
}
