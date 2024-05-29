import 'package:wahaj/Models/MinisterialQuestionSubject.dart';

class MinisterialQuestion {
  final String id;
  final String name;
  final String description;
  final String isCheckCenter;
  final String subjectID;
  final String from;
  final String to;
  final String path;
  final MinisterialQuestionSubject subject;

  MinisterialQuestion(
      {required this.id,
      required this.name,
      required this.description,
      required this.isCheckCenter,
      required this.subjectID,
      required this.from,
      required this.to,
      required this.path,
      required this.subject});

  factory MinisterialQuestion.fromJson(Map<String, dynamic> json) {
    return MinisterialQuestion(
      id: json['id'].toString(),
      name: json['name'],
      description: json['description'],
      isCheckCenter: json['is_check_center'].toString(),
      subjectID: json['subject_id'].toString(),
      from: json['from'],
      to: json['to'],
      path: json['path'],
      subject: MinisterialQuestionSubject.fromJson(json['subject']),
    );
  }
}
