import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:wahaj/Controller/StudentExamController.dart';
import 'package:wahaj/Theme/constant.dart';

class LastExamResult extends StatefulWidget {
  const LastExamResult({super.key});

  @override
  State<LastExamResult> createState() => _LastExamResultState();
}

class _LastExamResultState extends State<LastExamResult> {
  final StudentExamController studentExamController = Get.find();
  Future? _result;

  getLastExam() async => await studentExamController.lastExam();

  @override
  void initState() {
    _result = getLastExam();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: _result,
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 15.0),
                  child: SizedBox()),
            );
          } else if (snapshot.hasError) {
            print(snapshot.error);
            return const SizedBox();
          }
          return studentExamController.lastResult == null
              ? const SizedBox()
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "lastExamResult".tr,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    Container(
                      padding: const EdgeInsets.all(24),
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [kBoxShadow]),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          "${"subject".tr}: ",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall,
                                        ),
                                        Expanded(
                                          child: Text(
                                            Get.locale!.languageCode == "ar"
                                                ? studentExamController
                                                    .lastResult!.subjectNameAR
                                                : studentExamController
                                                    .lastResult!.subjectNameEN,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 15,
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          "${"chapter".tr}: ",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall,
                                        ),
                                        Expanded(
                                          child: Text(
                                            Get.locale!.languageCode == "ar"
                                                ? studentExamController
                                                    .lastResult!.chapterNameAR
                                                : studentExamController
                                                    .lastResult!.chapterNameEN,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              CircularPercentIndicator(
                                  radius: 38.0,
                                  lineWidth: 4.0,
                                  backgroundWidth: 6.0,
                                  backgroundColor:
                                      Theme.of(context).brightness ==
                                              Brightness.light
                                          ? const Color(0xFFF4F4F4)
                                          : Colors.grey.shade700,
                                  percent: (int.parse(studentExamController
                                              .lastResult!.studentScore) /
                                          int.parse(studentExamController
                                              .lastResult!.examScore)) *
                                      1.0,
                                  center: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      SvgPicture.asset("assets/svg/test2.svg"),
                                      Container(
                                        padding: const EdgeInsets.only(
                                            top: 3,
                                            right: 8,
                                            left: 8,
                                            bottom: 3),
                                        decoration: BoxDecoration(
                                            color: Theme.of(context).brightness == Brightness.light ? const Color(
                                                        0xFFF4F4F4) : Colors.grey.shade700,
                                            borderRadius: const BorderRadius.only(
                                              topLeft: Radius.circular(20),
                                              topRight: Radius.circular(20),
                                              bottomRight: Radius.circular(20),
                                              bottomLeft: Radius.circular(20),
                                            )),
                                        child: Text(
                                          "${studentExamController.lastResult!.examScore}%",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge!
                                              .copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 13),
                                        ),
                                      ),
                                    ],
                                  ),
                                  progressColor: const Color(0xFFFAA42D))
                            ],
                          ),
                          // const SizedBox(
                          //   height: 30,
                          // ),
                          // PrimaryButton(
                          //     title: "seeTestResult",
                          //     onTapFun: () {
                          //       Navigator.of(context, rootNavigator: true)
                          //           .pushNamed("/examResult");
                          //     })
                        ],
                      ),
                    ),
                  ],
                );
        });
  }
}
