class Exam {
  final String id;
  final String nameAR;
  final String nameEN;
  final String? examTypeID;
  final String questionCount;

  Exam(
      {required this.id,
      required this.nameEN,
      required this.nameAR,
      required this.examTypeID,
      required this.questionCount});

  factory Exam.fromJson(Map<String, dynamic> json) {
    return Exam(
      id: json['id'].toString(),
      nameEN: json['name_en'],
      nameAR: json['name_ar'],
      examTypeID: json['exam_type_id'],
      questionCount: json['question_count'].toString(),
    );
  }
}