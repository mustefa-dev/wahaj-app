import 'package:wahaj/Models/ExamQuestion.dart';
import 'package:wahaj/Models/MatchExam.dart';
import 'package:wahaj/Models/Services.dart';

class StudentExam {
  final MatchExam match;
  final List<ExamQuestion> multiChoice;
  final List<ExamQuestion> fillDash;

  StudentExam(
      {
        required this.match,
        required this.multiChoice,
        required this.fillDash,
      });

  factory StudentExam.fromJson(Map<String, dynamic> json) {
    return StudentExam(
      match: MatchExam.fromJson({
        'questions': json['match'][0]['questions'],
        'choices': json['match'][0]['choices'],
      }),
      multiChoice: getQuestionList(json['multi_choice']),
      fillDash: getQuestionList(json['fill_the_dash']),
    );
  }
}
