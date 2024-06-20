import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:wahaj/Controller/StudentExamController.dart';
import 'package:wahaj/Theme/constant.dart';
import 'package:wahaj/View/exams/pages/notes.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/customTabBar.dart';
import 'package:wahaj/View/widget/custom/noData.dart';
import 'package:wahaj/View/widget/custom/record.dart';

class SubjectExamResult extends StatefulWidget {
  const SubjectExamResult({super.key});

  @override
  State<SubjectExamResult> createState() => _SubjectExamResultState();
}

class _SubjectExamResultState extends State<SubjectExamResult> {
  final StudentExamController studentExamController = Get.find();
  Future? _future;

  getExamList() async => await studentExamController.examList();

  @override
  void initState() {
    _future = getExamList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: CustomAppBar(title: 'exam',),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            children: [
              // Container(
              //   padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 24),
              //   margin: const EdgeInsets.symmetric(vertical: 10),
              //   decoration: BoxDecoration(
              //       color: Theme.of(context).cardColor,
              //       borderRadius: BorderRadius.circular(16),
              //       boxShadow: [kBoxShadow]),
              //   child: Column(
              //     children: [
              //       Row(
              //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //         children: [
              //           Column(
              //             crossAxisAlignment: CrossAxisAlignment.start,
              //             children: [
              //               Row(
              //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                 children: [
              //                   Container(
              //                     width: 8,
              //                     height: 8,
              //                     decoration: const BoxDecoration(
              //                         shape: BoxShape.circle,
              //                         color: Colors.black
              //                     ),
              //                   ),
              //                   Padding(
              //                     padding: const EdgeInsets.symmetric(horizontal: 8.0),
              //                     child: Text(
              //                       "testNumber".tr,
              //                       style: Theme.of(context).textTheme.bodySmall,
              //                     ),
              //                   ),
              //                   Text(
              //                     "2/20",
              //                     style:
              //                     Theme.of(context).textTheme.displaySmall!.copyWith(
              //                         fontWeight: FontWeight.w600
              //                     ),
              //                   ),
              //                 ],
              //               ),
              //               const SizedBox(height: 15,),
              //               Row(
              //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                 children: [
              //                   Container(
              //                     width: 8,
              //                     height: 8,
              //                     decoration: const BoxDecoration(
              //                         shape: BoxShape.circle,
              //                         color: Color(0xFF099997)
              //                     ),
              //                   ),
              //                   Padding(
              //                     padding: const EdgeInsets.symmetric(horizontal: 8.0),
              //                     child: Text(
              //                       "correctAnswers".tr,
              //                       style: Theme.of(context).textTheme.bodySmall,
              //                     ),
              //                   ),
              //                   Text(
              //                     "2/20",
              //                     style:
              //                     Theme.of(context).textTheme.displaySmall!.copyWith(
              //                         fontWeight: FontWeight.w600
              //                     ),
              //                   ),
              //                 ],
              //               ),
              //               const SizedBox(height: 15,),
              //               Row(
              //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                 children: [
              //                   Container(
              //                     width: 8,
              //                     height: 8,
              //                     decoration: const BoxDecoration(
              //                         shape: BoxShape.circle,
              //                         color: Color(0xFFFAA42D)
              //                     ),
              //                   ),
              //                   Padding(
              //                     padding: const EdgeInsets.symmetric(horizontal: 8.0),
              //                     child: Text(
              //                       "wrongAnswers".tr,
              //                       style: Theme.of(context).textTheme.bodySmall,
              //                     ),
              //                   ),
              //                   Text(
              //                     "2/20",
              //                     style:
              //                     Theme.of(context).textTheme.displaySmall!.copyWith(
              //                         fontWeight: FontWeight.w600
              //                     ),
              //                   ),
              //                 ],
              //               ),
              //             ],
              //           ),
              //           CircularPercentIndicator(
              //             radius: 45.0,
              //             lineWidth: 17.0,
              //             backgroundWidth: 12.0,
              //             backgroundColor: const Color(0xffF4F4F4),
              //             percent: 0.65,
              //             linearGradient: const LinearGradient(
              //                 colors: [Color(0xFFFAA42D), Color(0xFF099997)],
              //                 stops: [0.5, 0.7]
              //             ),
              //             rotateLinearGradient: true,
              //             center: Text(
              //                 "73%",
              //                 style: Theme.of(context)
              //                     .textTheme
              //                     .displaySmall!
              //                     .copyWith(
              //                     fontWeight: FontWeight.w800,
              //                     fontSize: 16
              //                 )),
              //             // progressColor: const Color(0xFFFAA42D)
              //           )
              //         ],
              //       ),
              //     ],
              //   ),
              // ),
              FutureBuilder(
                future: _future,
                builder: (context, snapshot) {
                  if(snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator.adaptive(),);
                  } else if(snapshot.hasError) {
                    return const NoDataErrorException();
                  }
                  return studentExamController.exams.isEmpty ? const NoDataErrorException() : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    Padding(
                        padding: const EdgeInsets.only(bottom: 15),
                        child: Text(
                          "subjectTests".tr,
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                      ),
                      CustomTabBar(
                          height: MediaQuery.of(context).size.height,
                          tabs: studentExamController.exams.map((e) => Get.locale!.languageCode == 'ar' ? e.nameAR : e.nameEN).toList(),
                          onTapClicked: (index) {
                            final StudentExamController studentExamController = Get.find();
                            studentExamController.examType = index + 1;
                          },
                          children: List.generate(studentExamController.exams.length, (index) => Column(
                            children: studentExamController.exams[index].exams.map((e) => TabRecord(title: e.nameEN, description: "${e.questionCount} ${"question".tr}", icon: Icon(Icons.arrow_forward_ios, color: Colors.grey.shade300,), initiallyExpanded: false, children: [], onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (builder) => ExamNotes(exam: e,)));
                            },)).toList(),
                          )).toList()),
                    ],
                  );
                },
              ),
            ],
          ),
        )
      ),
    );
  }
}
