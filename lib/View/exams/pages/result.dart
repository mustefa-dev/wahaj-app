import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:wahaj/Controller/StudentExamController.dart';
import 'package:wahaj/Models/ExamResultMarks.dart';
import 'package:wahaj/Theme/constant.dart';
import 'package:wahaj/View/exams/pages/questions.dart';
import 'package:wahaj/View/exams/widget/custom/answerNumber.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';

class ExamResult extends StatefulWidget {
  final ExamResultMark result;
  const ExamResult({super.key, required this.result});

  @override
  State<ExamResult> createState() => _ExamResultState();
}

class _ExamResultState extends State<ExamResult> {
  bool loading = false;
  String? message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF034A49),
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: CustomAppBar(
          title: 'exam',
          bgDefault: false,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 70, horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Text(
                      "subject".tr,
                      style: kCustomWhiteStyle2,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      widget.result.subject,
                      style: kCustomWhiteStyle1,
                    )
                  ],
                ),
                Column(
                  children: [
                    Text(
                      "time".tr,
                      style: kCustomWhiteStyle2,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(widget.result.time, style: kCustomWhiteStyle1)
                  ],
                ),
                Column(
                  children: [
                    Text(
                      "questionNumber".tr,
                      style: kCustomWhiteStyle2,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      widget.result.count,
                      style: kCustomWhiteStyle1,
                    )
                  ],
                )
              ],
            ),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 20),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(26)),
              child: Column(
                children: [
                  CircularPercentIndicator(
                    radius: 70.0,
                    lineWidth: 50.0,
                    percent: 0.35,
                    arcBackgroundColor: const Color(0xFF099997),
                    arcType: ArcType.HALF,
                    progressColor: const Color(0xFFFAA42D),
                    rotateLinearGradient: true,
                    center: Container(
                      height: 90,
                      width: 80,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: Text("${widget.result.score}%",
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium!
                              .copyWith(fontWeight: FontWeight.w600)),
                    ),
                    // progressColor: const Color(0xFFFAA42D)
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Correct Answer
                      AnswerNumber(
                        type: "correctAnswer",
                        number: widget.result.correct.toString(),
                        color: const Color(0xFF099997),
                      ),
                      // Wrong Answer
                      AnswerNumber(
                        type: "wrongAnswers",
                        number: widget.result.wrong.toString(),
                        color: const Color(0xFFFAA42D),
                      ),
                    ],
                  )
                ],
              ),
            ),
            if(widget.result.score < 80) Column(
              children: [
                const SizedBox(height: 30,),
                Text("reviewYourLesson".tr, style: Theme.of(context).textTheme.labelLarge,),
                const SizedBox(height: 10,),
                Text("increaseEffort".tr, style: kCustomWhiteStyle1,),
              ],
            ),
            Column(
              children: [
                const SizedBox(height: 30,),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context, rootNavigator: true).pushNamedAndRemoveUntil("/layout", (r)=> false);
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    padding: buttonPadding,
                    margin: const EdgeInsets.symmetric(vertical: 15),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        border: Border.all(width: 1, color: Theme.of(context).disabledColor),
                        borderRadius: BorderRadius.circular(46)
                    ),
                    child: Text("back".tr, style: Theme.of(context).textTheme.labelLarge ,),
                  ),
                ),
                if (message != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15.0),
                    child: Text(
                      message!.tr,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),
                loading ? const CircularProgressIndicator.adaptive() : GestureDetector(
                    onTap: () async {
                      final StudentExamController studentExamController = Get.find();

                      setState(() {
                        loading = true;
                      });

                      await studentExamController.startExam(studentExamController.studentExam!.examID).then((value) {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (builder) => const ExamQuestions()));

                      }).catchError((e) {
                        setState(() {
                          message = e;
                        });
                      }).whenComplete(() {
                        setState(() {
                          loading = false;
                        });
                      });
                    },
                    child: Text("restartExam".tr, style: Theme.of(context).textTheme.labelLarge,))
              ],
            )
          ],
        ),
      ),
    );
  }
}
