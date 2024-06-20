import 'package:wahaj/Models/Question.dart';
import 'package:wahaj/Models/Services.dart';

class IBStoryExamModal {
  final String id;
  final String language;
  final String title;
  final String body;
  final String image;
  final String categoryID;
  final List<Question> questions;

  IBStoryExamModal(
      {required this.id, required this.language, required this.title, required this.body, required this.image, required this.categoryID,
       required this.questions});

  factory IBStoryExamModal.fromJson(Map<String, dynamic> json) {
    return IBStoryExamModal(
      id: json['id'].toString(),
      language: json['language'],
      title: json['title'],
      body: json['body'],
      image: json['image'],
      categoryID: json['category_id'].toString(),
      questions: getChallengeQuestionList(json['questions']),
    );
  }
}
