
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
      id: json['id'].toString(),
      choice: json['choice'],
      isTrue: json['is_true'].toString(),
    );
  }
}
// {
// "id": 1066,
// "is_true": 1,
// "answer": "التخمر اللبني"
// },