import 'dart:async';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudentExamController.dart';
import 'package:wahaj/Models/ExamResultMarks.dart';
import 'package:wahaj/View/exams/pages/result.dart';
import 'package:wahaj/View/exams/widget/custom/exit.dart';
import 'package:wahaj/View/exams/widget/questions/singleChoice.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';

class ExamQuestions extends StatefulWidget {
  const ExamQuestions({super.key});

  @override
  State<ExamQuestions> createState() => _ExamQuestionsState();
}

class _ExamQuestionsState extends State<ExamQuestions> {
  final StudentExamController studentExamController = Get.find();
  int currentStep = 0;
  bool loading = false;
  ExamResultMark resultMark = ExamResultMark(correct: 0, wrong: 0, score: 0, subject: '', count: '', time: '');
  Duration duration = const Duration();
  Timer? timer;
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

  checkResult() async {
    setState(() {
      loading = true;
    });

    resultMark.time = "$hours:$minutes:$seconds";
    await studentExamController
        .checkExam()
        .then((response) {
      resultMark.score = response.data['score'];
      Navigator.push(context, MaterialPageRoute(builder: (builder) => ExamResult(result: resultMark,)));
    }).catchError((e) {
    }).whenComplete(() {
      setState(() {
        loading = false;
      });
    });
  }

  @override
  void initState() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) => addTime());
    resultMark.count = studentExamController.studentExam!.questions.multiChoice.length.toString();
    resultMark.subject = Get.locale!.languageCode == 'ar' ? studentExamController.studentExam!.examNameAR : studentExamController.studentExam!.examNameEN;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.light
          ? Theme.of(context).primaryColorLight
          : Theme.of(context).primaryColorDark,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // STEPPER
          Stack(
            children: [
              Container(
                  width: size.width,
                  height: 200,
                  alignment: Alignment.bottomCenter,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                        image:
                            AssetImage("assets/images/forget_password_bg.png"),
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              showDialog(
                                  context: context,
                                  builder: (builder) {
                                    return const ExitExamDialog();
                                  });
                            },
                            child: Container(
                                width: 44,
                                height: 44,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Theme.of(context).disabledColor.withOpacity(0.3),
                                    border: Border.all(
                                        width: 0.7,
                                        color: Theme.of(context)
                                            .disabledColor
                                            )),
                                child: Icon(
                                  Icons.clear,
                                  color: Theme.of(context).disabledColor,
                                )),
                          ),
                          Expanded(child: Text(Get.locale!.languageCode == 'ar' ? studentExamController.studentExam!.examNameAR : studentExamController.studentExam!.examNameEN,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.displaySmall)),
                          const SizedBox()
                        ],
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: 50.0,
                        padding: const EdgeInsets.symmetric(
                            vertical: 40.0, horizontal: 16.0),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                        ),
                      ),
                    ],
                  )),
              Positioned(
                top: 125,
                child: SizedBox(
                  width: size.width,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: List.generate(
                          (studentExamController.studentExam!.questions.multiChoice.length),
                          (index) => DottedBorder(
                                color: Theme.of(context).primaryColor,
                                borderType: BorderType.Circle,
                                dashPattern: const [5, 2],
                                borderPadding: EdgeInsets.zero,
                                padding: EdgeInsets.zero,
                                strokeWidth: 1,
                                child: Container(
                                  width: 45,
                                  height: 45,
                                  alignment: Alignment.center,
                                  margin: EdgeInsets.symmetric(
                                      horizontal: (size.width /
                                          (studentExamController.studentExam!.questions.multiChoice.length)) *
                                          0.3),
                                  padding: const EdgeInsets.only(top: 2),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: currentStep >= index
                                        ? Theme.of(context).primaryColor
                                        : Theme.of(context).cardColor,
                                  ),
                                  child: currentStep > index
                                      ? const Icon(
                                          Icons.check,
                                          color: Colors.white,
                                        )
                                      : Text(
                                          (index + 1).toString(),
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall!
                                              .copyWith(
                                                  fontWeight: FontWeight.w800,
                                                  color: currentStep >= index
                                                      ? Colors.white
                                                      : Theme.of(context)
                                                          .colorScheme
                                                          .primary),
                                        ),
                                ),
                              )),
                    ),
                  ),
                ),
              ),
            ],
          ),

          // STEPPER BODY
          Container(
            width: MediaQuery.of(context).size.width,
            height: size.height - 200,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
            ),
            child: Column(
              children: [
                Expanded(
                  child: SingleChoiceQuestion(
                      index: currentStep,
                      update: (value) {
                        if(value) {
                          resultMark.correct++;
                        } else {
                          resultMark.wrong++;
                        }

                        if(currentStep < (studentExamController.studentExam!.questions.multiChoice.length - 1)) {
                          setState(() {
                            currentStep++;
                          });
                        } else {
                          checkResult();
                        }
                      }),
                ),
                if((currentStep ==
                    (studentExamController.studentExam!.questions.multiChoice.length - 1))) loading
                    ? const CircularProgressIndicator.adaptive()
                    : Padding(
                        padding: const EdgeInsets.only(bottom: 24.0),
                        child: PrimaryButton(
                            title: "done",
                            onTapFun: () => checkResult()),
                      )
              ],
            ),
          )
        ],
      ),
    );
  }
}
