import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/IBCategoryQuestions.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/Models/ChallengeResult.dart';
import 'package:wahaj/Models/Question.dart';
import 'package:wahaj/Models/enum.dart';
import 'package:wahaj/View/information/Pages/result.dart';
import 'package:wahaj/View/widget/appbars/appbarNoBG.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/custom/image.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class ChallengeQuestions extends StatefulWidget {
  final Challenge? challenge;
  final String title;
  final String id;
  final String? level;
  final int? count;
  final List<Question>? list;
  const ChallengeQuestions(
      {super.key,
      this.challenge,
      required this.id,
      required this.title,
      this.level,
      this.count,
      this.list});

  @override
  State<ChallengeQuestions> createState() => _ChallengeQuestionsState();
}

class _ChallengeQuestionsState extends State<ChallengeQuestions> {
  final StudentsController studentsController = Get.find();
  final IBQuestionsController ibQuestionsController = Get.find();
  List<bool?> answers = [];
  Duration duration = const Duration();
  Timer? timer;
  ChallengeResultModal result = ChallengeResultModal(
      correct: 0,
      wrong: 0,
      points: 0,
      skip: 0,
      falseAns: 0,
      timeOver: "",
      continuingCorrect: 0,
      correctAns: 0,
      time: "");
  Future? _future;
  bool get byLevel => (widget.level != null && widget.count != null);
  String? answer;
  int current = 0;
  List<Question> questions = [];
  String twoDigit(int n) => n.toString().padLeft(2, '0');
  String get seconds => twoDigit(duration.inSeconds.remainder(60));
  String get minutes => twoDigit(duration.inMinutes.remainder(60));
  String get hours => twoDigit(duration.inHours);

  addTime() {
    if (!mounted) return;

    setState(() {
      int seconds = duration.inSeconds + 1;
      duration = Duration(seconds: seconds);
    });
  }

  getCategoryAndLevelQuestion() async => ibQuestionsController
          .categoryAndLevelQuestion(widget.id, widget.level!, widget.count!)
          .then((list) {
        setState(() {
          questions = list;
        });
      });

  getTimeDifference(DateTime time1, DateTime time2) {
    final diff_hr = time1.difference(time2).inHours > -1
        ? time1.difference(time2).inHours
        : "00";
    final diff_mn = time1.difference(time2).inMinutes > -1
        ? time1.difference(time2).inMinutes
        : "00";
    final diff_sc = time1.difference(time2).inSeconds > -1
        ? time1.difference(time2).inSeconds
        : "00";

    return "$diff_hr:$diff_mn:$diff_sc";
  }

  void checkResult() async {
    if(answer == null) {
      result.skip++;
      answers.add(null);
    } else if (questions[current]
        .choices
        .firstWhere((element) => element.id == answer)
        .isTrue == "1") {
      result.correct++;
      answers.add(true);
      result.points = result.points + int.parse(questions[current].score);
    } else {
      result.wrong++;
      answers.add(false);
    }


    if (current == questions.length - 1) {
      result.time = questions[current].duration;
      result.timeOver = "$hours:$minutes:$seconds";

      for (int i = 0; i < answers.length; i++) {
        if ((i+1 < answers.length) && answers[i] == true && answers[i + 1] == true) {
          result.continuingCorrect++;
        }
      }

      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (builder) => ChallengeResult(result: result)));
    } else {
      setState(() {
        current++;
        answer = null;
      });
    }
  }



  @override
  void initState() {
    if (widget.challenge != null) {
      _future = getCategoryAndLevelQuestion();
    } else {
      setState(() {
        questions = widget.list!;
      });
    }
    timer = Timer.periodic(const Duration(seconds: 1), (_) => addTime());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.light
          ? Theme.of(context).cardColor
          : Theme.of(context).primaryColorDark,
      body: SingleChildScrollView(
        child: FutureBuilder(
            future: _future,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const CircularProgressIndicator.adaptive();
              } else if (snapshot.hasError) {
                return const NoDataErrorException();
              }
              return Column(
                children: [
                  SizedBox(
                    height: 240,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Positioned(
                          top: 0,
                          child:
                              CustomAppBarWithNoBackground(title: widget.title),
                        ),
                        if (questions.isNotEmpty)
                          Positioned(
                            top: size.width > 415 ? 120 : 90,
                            right: 12,
                            left: 12,
                            child: Container(
                              width: size.width,
                              height: 100,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 12),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: Theme.of(context).cardColor,
                                  border: Border.all(
                                      width: 1, color: Colors.grey.shade300)),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 4),
                                      decoration: BoxDecoration(
                                          color: Theme.of(context)
                                              .primaryColor
                                              .withOpacity(0.10),
                                          borderRadius:
                                              BorderRadius.circular(12)),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Text(
                                            "questions".tr,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                          const SizedBox(
                                            height: 5,
                                          ),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  "${current + 1}/ ${questions.length}",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .headlineSmall!
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.w600),
                                                ),
                                              ),
                                              const SizedBox(
                                                width: 10,
                                              ),
                                              Container(
                                                width: 18,
                                                height: 18,
                                                margin:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 6),
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Theme.of(context)
                                                        .primaryColor),
                                                child: const Icon(
                                                  Icons.question_mark_outlined,
                                                  size: 12,
                                                  color: Colors.white,
                                                  weight: 0.3,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          ImageWidget(
                                            image: studentsController
                                                .student!.image,
                                            width: 50,
                                            height: 50,
                                            shape: BoxShape.circle,
                                          ),
                                          Text(
                                            studentsController.student!.name,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (widget.challenge != null &&
                                      widget.challenge ==
                                          Challenge.timeChallenge)
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 4),
                                        decoration: BoxDecoration(
                                            color: Theme.of(context)
                                                .primaryColor
                                                .withOpacity(0.10),
                                            borderRadius:
                                                BorderRadius.circular(12)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Text(
                                              "time".tr,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall,
                                            ),
                                            const SizedBox(
                                              height: 5,
                                            ),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                      "$hours:$minutes:$seconds",
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .bodyLarge!
                                                          .copyWith(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          )),
                                                ),
                                                Container(
                                                  width: 18,
                                                  height: 18,
                                                  margin: const EdgeInsets
                                                      .symmetric(vertical: 6),
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: Theme.of(context)
                                                          .colorScheme
                                                          .secondary),
                                                  child: const Icon(
                                                    Icons.timelapse,
                                                    size: 12,
                                                    color: Colors.white,
                                                    weight: 0.3,
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  (questions.isEmpty)
                      ? const SafeArea(child: NoDataErrorException())
                      : Container(
                          width: MediaQuery.of(context).size.width,
                          height: size.height - 240,
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (byLevel && (current < questions.length))
                                    GestureDetector(
                                      onTap: () {
                                        if ((byLevel &&
                                            (current < questions.length - 1))) {
                                          setState(() {
                                            answer = null;
                                            current++;
                                            result.skip++;
                                            answers.add(null);
                                          });
                                        } else {
                                          checkResult();
                                        }
                                      },
                                      child: Container(
                                        width: 150,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 5),
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(23),
                                            border: Border.all(
                                                width: 1,
                                                color: Colors.grey.shade300)),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Text("skipQuestion".tr,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .headlineSmall!
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.normal)),
                                            Icon(
                                              Icons.arrow_forward,
                                              color: Colors.grey.shade300,
                                              size: 15,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        top: 15.0, bottom: 25),
                                    child: Text(questions[current].question,
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium!
                                            .copyWith(fontSize: 19)),
                                  ),
                                  ...questions[current].choices.map((choice) =>
                                      GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            answer = choice.id;
                                          });
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 10, horizontal: 14),
                                          margin:
                                              const EdgeInsets.only(bottom: 10),
                                          decoration: BoxDecoration(
                                              color:
                                                  Theme.of(context).cardColor,
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              border: Border.all(
                                                  width: 1.6,
                                                  color: (answer == choice.id)
                                                      ? Theme.of(context)
                                                          .primaryColor
                                                      : Theme.of(context)
                                                          .disabledColor)),
                                          child: Text(
                                            choice.choice,
                                            textAlign: TextAlign.center,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall,
                                          ),
                                        ),
                                      )),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 85.0),
                                child: PrimaryButton(
                                    title: (current < (questions.length - 1))
                                        ? "next"
                                        : "done",
                                    onTapFun: () => checkResult()),
                              )
                            ],
                          ),
                        ),
                ],
              );
            }),
      ),
    );
  }
}
