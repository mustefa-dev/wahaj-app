import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/SubjectController.dart';
import 'package:wahaj/View/home/widget/bundleStatistics.dart';
import 'package:wahaj/View/teacher/teacherProfile.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class SubjectWidget extends StatefulWidget {
  const SubjectWidget({super.key});

  @override
  State<SubjectWidget> createState() => _SubjectWidgetState();
}

class _SubjectWidgetState extends State<SubjectWidget> {
  final SubjectController subjectController = Get.find();
  Future? _future;

  getSubjects() async => await subjectController.getSubjectsList();

  @override
  void initState() {
    _future = getSubjects();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: _future,
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 15.0),
                child: SizedBox()
              ),
            );
          } else if (snapshot.hasError) {
            return const NoDataErrorException();
          }
          return subjectController.subjects.isEmpty
              ? const NoDataErrorException()
              : Column(
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 50,
                      margin: EdgeInsets.only(
                          left: Get.locale!.languageCode == "en" ? 15 : 0,
                          right: Get.locale!.languageCode == "ar" ? 15 : 0),
                      decoration: BoxDecoration(
                          color: Theme.of(context).brightness == Brightness.light ? Theme.of(context).disabledColor : Theme.of(context).cardColor,
                          borderRadius: BorderRadius.horizontal(
                            left: Get.locale!.languageCode == "en"
                                ? const Radius.circular(20)
                                : Radius.zero,
                            right: Get.locale!.languageCode == "ar"
                                ? const Radius.circular(20)
                                : Radius.zero,
                          )),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Row(
                          children: subjectController.subjects
                              .map((e) => GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        subjectController.selected = e.id;
                                      });
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 10),
                                      margin: const EdgeInsets.only(right: 10),
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          color:
                                              subjectController.selected == e.id
                                                  ? Theme.of(context)
                                                      .primaryColor
                                                      .withOpacity(0.1)
                                                  : Colors.transparent),
                                      child: Row(
                                        children: [
                                          SvgPicture.asset(
                                            "assets/svg/clipboard.svg",
                                            width: 15,
                                            color: subjectController.selected ==
                                                    e.id
                                                ? Theme.of(context).primaryColor
                                                : Colors.grey.shade600,
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Text(
                                            Get.locale!.languageCode == "ar"
                                                ? e.nameAR
                                                : e.nameEN,
                                            style: Theme.of(context)
                                                .textTheme
                                                .headlineSmall!
                                                .copyWith(
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    color: subjectController
                                                                .selected ==
                                                            e.id
                                                        ? Theme.of(context)
                                                            .primaryColor
                                                        : Colors.grey.shade600),
                                          )
                                        ],
                                      ),
                                    ),
                                  ))
                              .toList(),
                        ),
                      ),
                    ),
                    if (subjectController.subjects.isNotEmpty)
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: (subjectController.subjects
                                .firstWhere((element) =>
                                    element.id == subjectController.selected)
                                .bundles
                                .isEmpty)
                            ? Container(
                                width: MediaQuery.of(context).size.width - 32,
                                height: 200,
                                margin: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: Theme.of(context).dividerColor,
                                    width: 1,
                                  ),
                                ),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.school_outlined,
                                        size: 48,
                                        color: Colors.grey.shade400,
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        "noBundlesAvailable".tr,
                                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                          color: Colors.grey.shade500,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        "checkBackLater".tr,
                                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                          color: Colors.grey.shade400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            : Row(
                                children: subjectController.subjects
                                    .firstWhere((element) =>
                                        element.id ==
                                        subjectController.selected)
                                    .bundles
                                    .map((bundle) => GestureDetector(
                                          onTap: () {
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (builder) =>
                                                        TeacherProfile(
                                                            id: bundle.id)));
                                          },
                                          child: Container(
                                            width: 247,
                                            margin: EdgeInsets.only(top: 20, left: Get.locale!.languageCode == 'en' ? 16 : 0, right: Get.locale!.languageCode == 'ar' ? 16 : 0),
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(32),
                                                border: Border.all(
                                                    width: 1,
                                                    color: Theme.of(context).brightness == Brightness.light ? const Color(
                                                        0xFFF4F4F4) : Colors.grey.shade700 )),
                                            child: Stack(
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 12,
                                                      vertical: 45),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      // Teacher information
                                                      if(bundle.teacherName != null) Text(bundle.teacherName!,
                                                          style: Theme.of(
                                                                  context)
                                                              .textTheme
                                                              .displaySmall!
                                                              .copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600)) else const SizedBox(height: 10,),

                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                vertical: 8.0),
                                                        child: Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            SvgPicture.asset(
                                                                "assets/svg/graduated.svg"),
                                                            const SizedBox(
                                                              width: 5,
                                                            ),
                                                            Text(
                                                                "lectureTeacher"
                                                                    .tr,
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .bodySmall),
                                                          ],
                                                        ),
                                                      ),

                                                      Text(
                                                          "    ${bundle.teacherName}",
                                                          style: Theme.of(
                                                                  context)
                                                              .textTheme
                                                              .displaySmall!
                                                              .copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600)),

                                                      const SizedBox(
                                                        height: 30,
                                                      ),

                                                      // Lecture information
                                                      BundleStatistics(
                                                        favoriteCount: bundle
                                                            .favoriteCount,
                                                        duration:
                                                            bundle.duration,
                                                        lastUpdateDate: bundle
                                                            .lastUpdateDate,
                                                      )
                                                    ],
                                                  ),
                                                ),

                                                // Highest rate container
                                                Positioned(
                                                  top: 0,
                                                  left: 30,
                                                  child: SvgPicture.asset(
                                                    "assets/svg/achievement.svg",
                                                    height: 25,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ))
                                    .toList(),
                              ),
                      )
                  ],
                );
        });
  }
}
