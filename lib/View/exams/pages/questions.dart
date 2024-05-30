import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudentExamController.dart';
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
                              showDialog(context: context, builder: (builder) {
                                return const ExitExamDialog();
                              });
                            },
                            child: Container(
                              width: 44,
                              height: 44,
                              margin: const EdgeInsets.symmetric(horizontal: 16),
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.transparent,
                                  border: Border.all(
                                      width: 0.7,
                                      color: Theme.of(context).colorScheme.secondaryContainer)),
                              child: Icon(Icons.clear, color: Colors.grey.shade300,)
                            ),
                          ),
                          Expanded(child: Text(Get.locale!.languageCode == 'ar' ? studentExamController.exam!.nameAR : studentExamController.exam!.nameEN,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.displaySmall)),
                          const SizedBox()
                        ],
                      ),
                      const SizedBox(height: 40,),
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
                          studentExamController.list.length,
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
                                  margin: EdgeInsets.symmetric(horizontal: (size.width / studentExamController.list.length) * 0.3),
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
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
            ),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SingleChoiceQuestion(question: studentExamController.list[currentStep], updated: () {
                          setState(() {
                            studentExamController.result.add({
                              "exam_question_id":  studentExamController.list[currentStep].id,
                              "student_exam_id": studentExamController.studentExam!.id,
                              "choice_id": studentExamController.choiceID,
                              "score": studentExamController.list[currentStep].score
                            });
                          });
                        }),
                        const SizedBox(height: 20,),
                        if(studentExamController.answer != null && studentExamController.answer == studentExamController.list[currentStep].answer) Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.check, color: Theme.of(context).primaryColor,),
                            const SizedBox(width: 5,),
                            Text("correctAnswer".tr, style: Theme.of(context).textTheme.headlineSmall!.copyWith(fontSize: 15),)
                          ],
                        ),

                        if(studentExamController.answer != null && studentExamController.answer != studentExamController.list[currentStep].answer) Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.clear, color: Theme.of(context).colorScheme.error,),
                                const SizedBox(width: 5,),
                                Text("wrongAnswer".tr, style: Theme.of(context).textTheme.labelSmall!.copyWith(fontSize: 15),),
                              ],
                            ),

                            const SizedBox(height: 50,),
                            Text("${"questionAnswer".tr} : ", style: Theme.of(context).textTheme.displaySmall ,),
                            const SizedBox(height: 10,),
                            Text(studentExamController.list[currentStep].answer!, style: Theme.of(context).textTheme.displaySmall!.copyWith(
                              fontWeight: FontWeight.w800
                            ),),
                          ],
                        )
                      ],
                    ),
                  ),
                ),

                loading ? const CircularProgressIndicator.adaptive() : Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: PrimaryButton(title: "nextQuestion", onTapFun: () async {
                    if(studentExamController.answer == null) return;

                    if(currentStep < (studentExamController.list.length - 1)) {
                      setState(() {
                        currentStep++;
                        studentExamController.answer = null;
                      });
                    } else {
                      setState(() {
                        loading = true;
                      });

                      await studentExamController.checkExam().then((response) {
                        Navigator.of(context, rootNavigator: true).pushNamedAndRemoveUntil("/examResult", (r) => false);
                      }).catchError((e) {
                        print(e);
                      })
                          .whenComplete(() {
                        setState(() {
                          loading = false;
                        });
                      });
                    }
                  }),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
