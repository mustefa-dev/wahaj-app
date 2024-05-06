class MinisterialQuestionSubject {
  final String nameEN;
  final String nameAR;

  MinisterialQuestionSubject({
    required this.nameAR,
    required this.nameEN,
  });

  factory MinisterialQuestionSubject.fromJson(Map<String, dynamic> json) {
    return MinisterialQuestionSubject(
      nameEN: json['name_en'],
      nameAR: json['name_ar'],
    );
  }
}