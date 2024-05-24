class StudentExam {
  final String id;
  final int studentID;
  final int examID;
  final String studentName;
  final int score;
  final bool status;

  StudentExam(
      {required this.id,
        required this.studentID,
        required this.examID,
        required this.studentName,
        required this.score,
        required this.status
      });

  factory StudentExam.fromJson(Map<String, dynamic> json) {
    return StudentExam(
      id: json['id'].toString(),
      studentID: json['student_id'],
      studentName: json['student_name'],
      examID: json['exam_id'],
      score: json['score'],
      status: json['status'],
    );
  }
}