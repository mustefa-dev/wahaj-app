import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wahaj/Controller/IBCategoryQuestions.dart';
import 'package:wahaj/Models/ChallengeResult.dart';
import 'package:wahaj/View/information/Pages/result.dart';
import 'package:wahaj/View/widget/appbars/appbarNoBG.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class ChallengeQuestions extends StatefulWidget {
  final String id;
  final String? level;
  final int? count;
  const ChallengeQuestions(
      {super.key, required this.id, this.level, this.count});

  @override
  State<ChallengeQuestions> createState() => _ChallengeQuestionsState();
}

class _ChallengeQuestionsState extends State<ChallengeQuestions> {
  final IBQuestionsController ibQuestionsController = Get.find();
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
  var startTime;

  getCategoryAndLevelQuestion() async => ibQuestionsController
      .categoryAndLevelQuestion(widget.id, widget.level!, widget.count!);

  getQuestionList() async => ibQuestionsController.questions(widget.id);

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

  getTimeOver(DateTime time1, String time) {
    DateFormat dateFormat = DateFormat("yyyy-MM-dd");
    var _date = dateFormat.format(DateTime.now());
    DateTime time2 = DateTime.parse('$_date $time');
    return getTimeDifference(time2, time1);
  }

  @override
  void initState() {
    startTime = DateTime.now();
    if (byLevel) {
      _future = getCategoryAndLevelQuestion();
    } else {
      _future = getQuestionList();
    }
    super.initState();
  }
  // Reloaded 0 libraries in 186ms ("compile": 23 ms, "reload": 0 ms, "reassemble": 127 ms).

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.light
          ? Theme.of(context).cardColor
          : Theme.of(context).primaryColorDark,
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: CustomAppBar(title: 'storiesChallenge'),
      ),
      body: FutureBuilder(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator.adaptive();
            } else if (snapshot.hasError) {
              print(snapshot.error);
              return const NoDataErrorException();
            }
            return SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 240,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        const Positioned(
                          top: 0,
                          child: CustomAppBarWithNoBackground(
                            title: 'generalCulture',
                          ),
                        ),
                        if (ibQuestionsController.list.isNotEmpty)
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
                                                  "${current + 1}/ ${ibQuestionsController.list.length}",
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
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Image.asset(
                                          "assets/images/avatar.png",
                                          width: 40,
                                        ),
                                        Text(
                                          "Student Name",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: (ibQuestionsController
                                            .list.isNotEmpty)
                                        ? Container(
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
                                                        ibQuestionsController
                                                            .list[current]
                                                            .duration,
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .bodyLarge!
                                                            .copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: 18,
                                                      height: 18,
                                                      margin: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 6),
                                                      alignment:
                                                          Alignment.center,
                                                      decoration: BoxDecoration(
                                                          shape:
                                                              BoxShape.circle,
                                                          color:
                                                              Theme.of(context)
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
                                          )
                                        : const SizedBox(),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  (ibQuestionsController.list.isEmpty)
                      ? const SafeArea(child: NoDataErrorException())
                      : Container(
                    width: MediaQuery.of(context).size.width,
                    height: size.height - 240,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                    ),
                    child: Column(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (byLevel &&
                                (current <
                                    ibQuestionsController
                                        .list.length))
                              GestureDetector(
                                onTap: () {
                                  // showDialog(
                                  //     context: context,
                                  //     builder: (builder) {
                                  //       return const ExitExamDialog();
                                  //     });
                                  setState(() {
                                    current++;
                                    result.skip++;
                                    answer = null;
                                  });
                                },
                                child: Container(
                                  width: 150,
                                  padding: const EdgeInsets
                                      .symmetric(
                                      horizontal: 10,
                                      vertical: 5),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.circular(
                                          23),
                                      border: Border.all(
                                          width: 1,
                                          color: Colors
                                              .grey.shade300)),
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment
                                        .spaceEvenly,
                                    children: [
                                      Text("skipQuestion".tr,
                                          style: Theme.of(
                                              context)
                                              .textTheme
                                              .headlineSmall!
                                              .copyWith(
                                              fontWeight:
                                              FontWeight
                                                  .normal)),
                                      Icon(
                                        Icons.arrow_forward,
                                        color: Colors
                                            .grey.shade300,
                                        size: 15,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: 15.0, bottom: 25),
                              child: Text(ibQuestionsController.list[current].question,
                                  textAlign: TextAlign.start,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium!
                                      .copyWith(fontSize: 19)),
                            ),
                            ...ibQuestionsController.list[current].choices.map((choice) =>
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      answer = choice.id;
                                    });

                                  },
                                  child: Container(
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets
                                        .symmetric(
                                        vertical: 10,
                                        horizontal: 14),
                                    margin:
                                    const EdgeInsets.only(
                                        bottom: 10),
                                    decoration: BoxDecoration(
                                        color: Theme.of(context)
                                            .cardColor,
                                        borderRadius:
                                        BorderRadius
                                            .circular(16),
                                        border: Border.all(
                                            width: 1.6,
                                            color: (answer ==
                                                choice
                                                    .id)
                                                ? Theme.of(
                                                context)
                                                .primaryColor
                                                : Theme.of(
                                                context)
                                                .disabledColor)),
                                    child: Text(
                                      choice.choice,
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall,
                                    ),
                                  ),
                                )),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              bottom: 16.0),
                          child: PrimaryButton(
                              title: (current <
                                  ibQuestionsController
                                      .list.length - 1)
                                  ? "next"
                                  : "done",
                              onTapFun: () {
                                if (current <
                                    ibQuestionsController
                                        .list.length - 1 && answer != null) {

                                  if (ibQuestionsController
                                      .list[current].choices.firstWhere((element) => element.id == answer) ==
                                      ibQuestionsController
                                          .list[current]
                                          .answer) {
                                    result.correct++;
                                    result.points = result
                                        .points +
                                        int.parse(
                                            ibQuestionsController
                                                .list[current]
                                                .score);
                                  } else {
                                    result.wrong++;
                                  }

                                  setState(() {
                                    current++;
                                    answer = null;
                                  });
                                } else {
                                  if (answer == null) return;

                                  result.time =
                                      getTimeDifference(
                                          DateTime.now(),
                                          startTime);
                                  result.timeOver = getTimeOver(
                                      DateTime.now(),
                                      ibQuestionsController
                                          .list[current]
                                          .duration);

                                  Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (builder) =>
                                              ChallengeResult(
                                                  result:
                                                  result)));
                                }
                              }),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
    );
  }
}
