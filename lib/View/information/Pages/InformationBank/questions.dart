import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/IBCategoryQuestions.dart';
import 'package:wahaj/Models/Question.dart';
import 'package:wahaj/View/exams/widget/custom/exit.dart';
import 'package:wahaj/View/widget/appbars/appbarNoBG.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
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
  Future? _future;
  bool get byLevel => (widget.level != null && widget.count != null);
  Question? _current;
  String? answer;

  getCategoryAndLevelQuestion() async => ibQuestionsController.categoryAndLevelQuestion(
      widget.id, widget.level!, widget.count!);

  getQuestionList() async => ibQuestionsController.questions(
      widget.id).then((v) {
        setState(() {
          _current = ibQuestionsController.question;
        });
  });

  @override
  void initState() {
    if(byLevel) {
      _future = getCategoryAndLevelQuestion();
    } else {
      _future = getQuestionList();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.light
          ? Theme.of(context).cardColor
          : Theme.of(context).primaryColorDark,
      body: FutureBuilder(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator.adaptive();
            } else if (snapshot.hasError) {
              print(snapshot.error);
              return const NoDataErrorException();
            }
            return Column(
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
                      Positioned(
                        top: 90,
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                      borderRadius: BorderRadius.circular(12)),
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
                                      const SizedBox(height: 5,),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            byLevel ? ibQuestionsController.list.length.toString() : "1",
                                            style: Theme.of(context)
                                                .textTheme
                                                .headlineSmall!
                                                .copyWith(
                                                    fontWeight:
                                                        FontWeight.w600),
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Container(
                                            width: 18,
                                            height: 18,
                                            margin: const EdgeInsets.symmetric(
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
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Image.asset(
                                      "assets/images/avatar.png",
                                      width: 40,
                                    ),
                                    Text(
                                      "Student Name",
                                      style:
                                          Theme.of(context).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .primaryColor
                                          .withOpacity(0.10),
                                      borderRadius: BorderRadius.circular(12)),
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
                                      const SizedBox(height: 5,),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              _current!.duration,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyLarge!
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.w600),
                                            ),
                                          ),
                                          Container(
                                            width: 18,
                                            height: 18,
                                            margin: const EdgeInsets.symmetric(
                                                vertical: 6),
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
                Container(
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
                          if(byLevel) GestureDetector(
                            onTap: () {
                              showDialog(
                                  context: context,
                                  builder: (builder) {
                                    return const ExitExamDialog();
                                  });
                            },
                            child: Container(
                              width: 150,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(23),
                                  border: Border.all(
                                      width: 1, color: Colors.grey.shade300)),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text("skipQuestion".tr,
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineSmall!
                                          .copyWith(
                                              fontWeight: FontWeight.normal)),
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
                            padding:
                                const EdgeInsets.only(top: 15.0, bottom: 25),
                            child: Text(_current!.question,
                                textAlign: TextAlign.start,
                                style: Theme.of(context)
                                    .textTheme
                                    .displayMedium!
                                    .copyWith(fontSize: 19)),
                          ),
                          ..._current!.choices.map((choice) => GestureDetector(
                            onTap: () {
                              setState(() {
                                answer = choice.id;
                              });
                            },
                            child: Container(
                              alignment: Alignment.center,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 14),
                              margin: const EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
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
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall,
                              ),
                            ),
                          )).toList(),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 100.0),
                        child: PrimaryButton(
                            title: "done",
                            onTapFun: () {
                              // Navigator.of(context, rootNavigator: true)
                              //     .pushNamed("/challengeResult");
                            }),
                      )
                    ],
                  ),
                )
              ],
            );
          }),
    );
  }
}
