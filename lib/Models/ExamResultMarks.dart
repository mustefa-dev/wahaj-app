class ExamResultMark {
  int correct;
  int wrong;
  int score;
  String subject;
  String count;
  String time;

  ExamResultMark(
      {required this.correct,
        required this.wrong,
        required this.score,
        required this.subject,
        required this.count,
        required this.time
      }) {
    correct = 0;
    wrong = 0;
    score = 0;
    subject = "0";
    count = "";
    time = "";
  }
}