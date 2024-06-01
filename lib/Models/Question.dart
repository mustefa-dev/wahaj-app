import 'package:wahaj/Models/Choice.dart';
import 'package:wahaj/Models/Services.dart';

class Question {
  final String id;
  final String question;
  final String? type;
  final String? answer;
  final String score;
  final String duration;
  final List<Choice> choices;

  Question({
    required this.id,
    required this.question,
    required this.type,
    required this.answer,
    required this.score,
    required this.duration,
    required this.choices
});

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'].toString(),
      question: json['question'],
      type: json['type'],
      answer: json['answer'],
      score: json['score'].toString(),
      duration: json['duration'],
      choices: getChoicesList(json['choices'])
    );
  }

}