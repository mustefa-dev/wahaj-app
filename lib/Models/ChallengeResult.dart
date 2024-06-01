class ChallengeResultModal {
  int correct;
  int wrong;
  int points;
  int skip;
  int falseAns;
  int correctAns;
  String time;
  String timeOver;
  int continuingCorrect;

  ChallengeResultModal(
      {required this.correct,
      required this.wrong,
      required this.points,
      required this.skip,
      required this.falseAns,
      required this.timeOver,
      required this.continuingCorrect,
      required this.correctAns,
        required this.time
      }) {
    correct = 0;
    wrong = 0;
    points = 0;
    skip = 0;
    correctAns = 0;
    falseAns = 0;
    continuingCorrect = 0;
    timeOver = "";
    time = "";
  }
}
