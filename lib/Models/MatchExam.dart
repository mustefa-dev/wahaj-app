import 'package:wahaj/Models/ExamChoice.dart';
import 'package:wahaj/Models/MatchQuestion.dart';
import 'package:wahaj/Models/Services.dart';

class MatchExam {
  final List<MatchQuestion> question;
  final List<ExamChoice> choices;

  MatchExam({required this.question, required this.choices});

  factory MatchExam.fromJson(Map<String, dynamic> json) {
    return MatchExam(
        question: getMatchQuestionList(json['questions']),
        choices: getExamChoiceList(json['choices']));
  }
}
