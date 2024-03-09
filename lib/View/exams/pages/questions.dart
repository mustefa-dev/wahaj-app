import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:wahaj/View/exams/widget/exit.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';

class ExamQuestions extends StatefulWidget {
  const ExamQuestions({super.key});

  @override
  State<ExamQuestions> createState() => _ExamQuestionsState();
}

class _ExamQuestionsState extends State<ExamQuestions> {
  int currentStep = 0;
  int? answer;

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
                              child: const Icon(Icons.clear, color: Colors.grey,)
                            ),
                          ),
                          Text("فصل الاول (درس کیمیاء)", textAlign: TextAlign.center, style: Theme.of(context).textTheme.displayMedium),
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
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: List.generate(
                        5,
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
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 15),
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
            ],
          ),

          // STEPPER BODY
          Container(
            width: MediaQuery.of(context).size.width,
            height: size.height - 200,
            padding:
                const EdgeInsets.symmetric(vertical: 40.0, horizontal: 16.0),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(36),
                          border: Border.all(width: 1, color: Theme.of(context).disabledColor)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset("assets/svg/report.svg"),
                            const SizedBox(width: 10,),
                            Text("report".tr, style: Theme.of(context).textTheme.labelSmall!.copyWith(fontWeight: FontWeight.w600, fontSize: 14),)
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10,),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                        decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(36),
                            border: Border.all(width: 1, color: Theme.of(context).disabledColor)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset("assets/svg/archive.svg"),
                            const SizedBox(width: 10,),
                            Text("save".tr, style: Theme.of(context).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.w600),)
                          ],
                        ),
                      ),
                    )
                  ],
                ),

                Column(
                  children: [
                    Text("الأستفهام هو التسائل عن شيء ما", style: Theme.of(context).textTheme.displayMedium,),
                    const SizedBox(height: 20,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: List.generate(3, (index) => GestureDetector(
                        onTap: () {
                          setState(() {
                            answer = index;
                          });
                        },
                        child: Container(
                          alignment: Alignment.center,
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                          margin: const EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(26),
                              border: Border.all(width: 1, color: answer == index ? Theme.of(context).primaryColor : Theme.of(context).disabledColor)
                          ),
                          child: Text("OPTION", style: Theme.of(context).textTheme.displaySmall,),
                        ),
                      )),
                    ),
                    const SizedBox(height: 20,),
                    Text("displayAnswer".tr, style: Theme.of(context).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.w600)),
                  ],
                ),

                PrimaryButton(title: "nextQuestion", onTapFun: () {
                  if(currentStep != 4) {
                    setState(() {
                      currentStep++;
                    });
                  } else {
                    Navigator.of(context, rootNavigator: true).pushNamed("/examResult");
                  }
                })
              ],
            ),
          )
        ],
      ),
    );
  }
}
