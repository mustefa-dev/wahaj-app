import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:wahaj/Controller/StudentExamController.dart';
import 'package:wahaj/Theme/constant.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/customTabBar.dart';
import 'package:wahaj/View/widget/custom/record.dart';

class SubjectExamResult extends StatelessWidget {
  const SubjectExamResult({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: CustomAppBar(title: 'اختباراتي',),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 24),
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
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.black
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                  child: Text(
                                    "testNumber".tr,
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ),
                                Text(
                                  "2/20",
                                  style:
                                  Theme.of(context).textTheme.displaySmall!.copyWith(
                                    fontWeight: FontWeight.w600
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Color(0xFF099997)
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                  child: Text(
                                    "correctAnswers".tr,
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ),
                                Text(
                                  "2/20",
                                  style:
                                  Theme.of(context).textTheme.displaySmall!.copyWith(
                                      fontWeight: FontWeight.w600
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Color(0xFFFAA42D)
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                  child: Text(
                                    "wrongAnswers".tr,
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ),
                                Text(
                                  "2/20",
                                  style:
                                  Theme.of(context).textTheme.displaySmall!.copyWith(
                                      fontWeight: FontWeight.w600
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        CircularPercentIndicator(
                            radius: 45.0,
                            lineWidth: 17.0,
                            backgroundWidth: 12.0,
                            backgroundColor: const Color(0xffF4F4F4),
                            percent: 0.65,
                            linearGradient: const LinearGradient(
                                colors: [Color(0xFFFAA42D), Color(0xFF099997)],
                              stops: [0.5, 0.7]
                            ),
                            rotateLinearGradient: true,
                            center: Text(
                                "73%",
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall!
                                    .copyWith(
                                    fontWeight: FontWeight.w800,
                                  fontSize: 16
                                )),
                            // progressColor: const Color(0xFFFAA42D)
                        )
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 25.0, bottom: 15),
                child: Text(
                  "subjectTests".tr,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ),
              CustomTabBar(
                  tabs: const ["daily", "monthly", "all"],
                  onTapClicked: (index) {
                      final StudentExamController studentExamController = Get.find();
                      studentExamController.examType = index + 1;
                  },
                  children: List.generate(3, (index) => Column(
                children: List.generate(4, (index) => TabRecord(title: "الإستفهام", description: "۴ اسئلة", icon: Icon(Icons.arrow_forward_ios, color: Colors.grey.shade300,), initiallyExpanded: false, children: [], onPressed: () {
                Navigator.of(context, rootNavigator: true).pushNamed("/examNotes");
                },)),
              )).toList()),
            ],
          ),
        ),
      ),
    );
  }
}
