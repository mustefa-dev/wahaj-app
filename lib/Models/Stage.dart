class Stage {
  final String id;
  final String nameAR;
  final String nameEN;
  final String sequence;

  Stage({
    required this.id,
    required this.nameAR,
    required this.nameEN,
    required this.sequence,
  });

  factory Stage.fromJson(Map<String, dynamic> json) {
    return Stage(
        id: json['id'].toString(),
        nameAR: json['name_ar'],
        nameEN: json['name_en'],
        sequence: json['sequence'].toString(),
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