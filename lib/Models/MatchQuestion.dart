class MatchQuestion {
  final String id;
  final String question;
  final String answerID;

  MatchQuestion({required this.id, required this.question,required this.answerID});

  factory MatchQuestion.fromJson(Map<String, dynamic> json) {
    return MatchQuestion(
        id: json['question_id'].toString(),
        question: json['question'],
        answerID: json['answer_id'].toString(),
    );
  }
}
