class ExamChoice {
  final String id;
  final String answer;
  final String isTrue;

  ExamChoice({
    required this.id,
    required this.answer,
    required this.isTrue,
  });

  factory ExamChoice.fromJson(Map<String, dynamic> json) {
    return ExamChoice(
      id: json['id'].toString(),
      answer: json['answer'],
      isTrue: json['is_true'].toString(),
    );
  }
}