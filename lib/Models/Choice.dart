
class Choice {
  final String id;
  final String choice;
  final String isTrue;

  Choice({
  required this.id,
  required this.choice,
  required this.isTrue,
  });

  factory Choice.fromJson(Map<String, dynamic> json) {
    return Choice(
      id: json['id'],
      choice: json['choice'],
      isTrue: json['is_true'],
    );
  }
}