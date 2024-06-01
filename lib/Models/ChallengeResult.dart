class ChallengeResultModal {
  final String correct;
  final String wrong;
  final String points;
  final String? skip;
  final String? falseAns;
  final String? correctAns;
  final String? timeOver;
  final String? continuingCorrect;
  final String? time;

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
      });
}
