import 'package:wahaj/Models/ExamChoice.dart';
import 'package:wahaj/Models/Services.dart';

class ExamQuestion {
  final String id;
  final int score;
  final String question;
  final List<ExamChoice> choices;

ExamQuestion({required this.id, required this.score, required this.question, required this.choices});

  factory ExamQuestion.fromJson(Map<String, dynamic> json) {
    return ExamQuestion(
        id: json['question_id'].toString(),
        score: json['score'],
        question: json['question'],
        choices:  getExamChoiceList(json['choices'])
    );
  }
}
