import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:wahaj/Controller/StudentExamController.dart';
import 'package:wahaj/Controller/SubjectController.dart';
import 'package:wahaj/Theme/constant.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';

class ExamsScreen extends StatefulWidget {
  const ExamsScreen({super.key});

  @override
  State<ExamsScreen> createState() => _ExamsScreenState();
}

class _ExamsScreenState extends State<ExamsScreen> {
  final StudentExamController studentExamController = Get.find();
  final SubjectController subjectController = Get.find();
  Future? _future;
  Future? _subject;
  List<Color> colors = [
    const Color(0xFFE6624E),
    const Color(0xFF99B6FF),
    const Color(0xFF6ECED5),
    const Color(0xFFFBBD67),
  ];

  getLastExam() async => await studentExamController.lastExam();
  getSubjects() async => await subjectController.getSubjectsList();

  @override
  void initState() {
    _future = getLastExam();
    _subject = getSubjects();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FutureBuilder(future: _future, builder: (ctx, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 15.0),
                      child: CircularProgressIndicator.adaptive(),
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      snapshot.error.toString(),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  );
                }
                return studentExamController.lastResult == null ? const SizedBox() : Column(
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
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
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
                                            Get.locale!.languageCode == "ar"? studentExamController.lastResult!.subjectNameAR : studentExamController.lastResult!.subjectNameEN,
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
                                            Get.locale!.languageCode == "ar"? studentExamController.lastResult!.chapterNameAR : studentExamController.lastResult!.chapterNameEN,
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
                                  backgroundColor: const Color(0xffF4F4F4),
                                  percent: 0.25,
                                  center: Column(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      SvgPicture.asset(
                                          "assets/svg/test2.svg"),
                                      Container(
                                        padding: const EdgeInsets.only(
                                            top: 6,
                                            right: 8,
                                            left: 8,
                                            bottom: 2),
                                        margin: const EdgeInsets.only(
                                            bottom: 5),
                                        decoration: const BoxDecoration(
                                            color: Color(0xFFF4F4F4),
                                            borderRadius: BorderRadius.only(
                                                topLeft:
                                                Radius.circular(20),
                                                topRight:
                                                Radius.circular(20))),
                                        child: Text(
                                          "${studentExamController.lastResult!.examScore}%",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge!
                                              .copyWith(
                                              fontWeight:
                                              FontWeight.w600,
                                              fontSize: 13),
                                        ),
                                      ),
                                    ],
                                  ),
                                  progressColor: const Color(0xFFFAA42D))
                            ],
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          PrimaryButton(
                              title: "seeTestResult",
                              onTapFun: () {
                                Navigator.of(context, rootNavigator: true)
                                    .pushNamed("/examResult");
                              })
                        ],
                      ),
                    ),
                  ],
                );
              }),
              const SizedBox(height: 20,),
              FutureBuilder(
                  future: _subject,
                  builder: (ctx, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 15.0),
                          child: CircularProgressIndicator.adaptive(),
                        ),
                      );
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text(
                          snapshot.error.toString(),
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      );
                    }
                    return subjectController.subjects.isEmpty ? const SizedBox() : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 15.0, bottom: 10),
                          child: Text(
                            "subjects".tr,
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ),
                        SizedBox(
                          height: 156 * 2 + 16,
                          child: GridView.count(
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 10,
                            crossAxisCount: 2,
                            childAspectRatio: 190 / 156,
                            children: subjectController.subjects.map((e) => GestureDetector(
                              onTap: () {
                                studentExamController.subjectID = e.id;
                                Navigator.of(context, rootNavigator: true)
                                    .pushNamed("/subjectExamResult");
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
                                decoration: BoxDecoration(
                                    color: Theme.of(context).cardColor,
                                    borderRadius: BorderRadius.circular(34),
                                    border: Border.all(
                                        width: 1,
                                        color:
                                        Theme.of(context).disabledColor)),
                                child: Column(
                                  children: [
                                    Container(
                                      width: 68,
                                      height: 68,
                                      margin:
                                      const EdgeInsets.only(bottom: 12),
                                      decoration: BoxDecoration(
                                          borderRadius:
                                          BorderRadius.circular(26),
                                          color: colors[Random().nextInt(4)],
                                          image: const DecorationImage(
                                              image: AssetImage(
                                                  "assets/images/subject-vector.png"),
                                              alignment:
                                              Alignment.bottomRight)),
                                      child: SvgPicture.asset(
                                        "assets/svg/test2.svg",
                                        width: 20,
                                        height: 20,
                                        fit: BoxFit.scaleDown,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Expanded(
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              Get.locale!.languageCode == 'ar' ? e.nameAR : e.nameEN,
                                              maxLines: 2,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall!
                                                  .copyWith(fontSize: 12),
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Text(
                                            "${e.courses.length} ${"chapters".tr}",
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall!
                                                .copyWith(fontSize: 12),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            )).toList()
                          ),
                        )
                      ],
                    );
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
