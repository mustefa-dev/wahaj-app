import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/SubjectController.dart';
import 'package:wahaj/View/home/widget/course_statistics.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';

class OurTeachersScreen extends StatefulWidget {
  const OurTeachersScreen({super.key});

  @override
  State<OurTeachersScreen> createState() => _OurTeachersScreenState();
}

class _OurTeachersScreenState extends State<OurTeachersScreen> {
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
    return Scaffold(
        appBar: const PreferredSize(
          preferredSize: Size.fromHeight(50),
          child: CustomAppBar(
            title: "ourTeacher",
          ),
        ),
        body: SafeArea(
          child: FutureBuilder(
              future: _future,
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

                return subjectController.subjects.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(top: 20.0),
                        child: Text(
                          "noInformationAddedYet".tr,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      )
                    : SingleChildScrollView(
                        padding: EdgeInsets.only(right: Get.locale!.languageCode == 'ar' ? 14 : 0,
                            left: Get.locale!.languageCode == 'en' ? 14 : 0, top: 16, bottom: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: subjectController.subjects
                              .where((element) => element.courses.isNotEmpty)
                              .map((subject) => Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: 20.0, bottom: 10),
                                        child: Text(
                                          Get.locale!.languageCode == 'ar'
                                              ? subject.nameAR
                                              : subject.nameEN,
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall,
                                        ),
                                      ),
                                      SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: subject.courses
                                              .map((item) => GestureDetector(
                                                    onTap: () {
                                                      Navigator.of(context,
                                                              rootNavigator:
                                                                  true)
                                                          .pushNamed("/teacher",
                                                              arguments: {
                                                            'id': item.id
                                                          });
                                                    },
                                                    child: Container(
                                                      width: 247,
                                                      margin:
                                                          const EdgeInsets.only(
                                                              right: 16),
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(32),
                                                          border: Border.all(
                                                              width: 1,
                                                              color: const Color(
                                                                  0xFFF4F4F4))),
                                                      child: Stack(
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        12,
                                                                    vertical:
                                                                        8),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .center,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                // Teacher image
                                                                Container(
                                                                    width:
                                                                        235.603,
                                                                    height:
                                                                        157.029,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              32),
                                                                      image: (item.teacherImage !=
                                                                              null)
                                                                          ? DecorationImage(
                                                                              image: NetworkImage(item.teacherImage!),
                                                                              alignment: Alignment.center,
                                                                              fit: BoxFit.fill)
                                                                          : null,
                                                                    ),
                                                                    child:
                                                                        const SizedBox()),

                                                                // Teacher information
                                                                Padding(
                                                                  padding: const EdgeInsets
                                                                      .only(
                                                                      top: 8.0,
                                                                      bottom:
                                                                          18),
                                                                  child: Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Expanded(
                                                                        flex: 2,
                                                                        child:
                                                                            Column(
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children: [
                                                                            Text("lectureTeacher".tr,
                                                                                style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 11)),
                                                                            Text(item.teacherName,
                                                                                style: Theme.of(context).textTheme.displaySmall!.copyWith(fontSize: 11))
                                                                          ],
                                                                        ),
                                                                      ),
                                                                      Expanded(
                                                                        flex: 2,
                                                                        child: Container(
                                                                          padding: const EdgeInsets
                                                                              .symmetric(
                                                                              vertical:
                                                                                  4,
                                                                              horizontal:
                                                                                  8),
                                                                          decoration: BoxDecoration(
                                                                              borderRadius: BorderRadius.circular(
                                                                                  32),
                                                                              color: const Color.fromRGBO(
                                                                                  253,
                                                                                  138,
                                                                                  2,
                                                                                  0.08)),
                                                                          child:
                                                                              Text(
                                                                            Get.locale!.languageCode == "ar"
                                                                                ? subject.nameAR
                                                                                : subject.nameEN,
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            maxLines:
                                                                                2,
                                                                            overflow:
                                                                                TextOverflow.ellipsis,
                                                                            style: Theme.of(context)
                                                                                .textTheme
                                                                                .bodyLarge!
                                                                                .copyWith(fontSize: 10),
                                                                          ),
                                                                        ),
                                                                      )
                                                                    ],
                                                                  ),
                                                                ),

                                                                // Lecture information
                                                                CourseStatistics(
                                                                  favoriteCount:
                                                                      item.favoriteCount,
                                                                  duration: item
                                                                      .duration,
                                                                  lastUpdateDate:
                                                                      item.lastUpdateDate,
                                                                ),

                                                                // Subscribe Button
                                                                Container(
                                                                  alignment:
                                                                      Alignment
                                                                          .center,
                                                                  padding: const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          8,
                                                                      vertical:
                                                                          6),
                                                                  margin: const EdgeInsets
                                                                      .symmetric(
                                                                      vertical:
                                                                          16),
                                                                  decoration: BoxDecoration(
                                                                      color: Theme.of(
                                                                              context)
                                                                          .primaryColor
                                                                          .withOpacity(
                                                                              0.05),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              18),
                                                                      border: Border.all(
                                                                          width:
                                                                              1,
                                                                          color:
                                                                              Theme.of(context).primaryColor)),
                                                                  child: Text(
                                                                    "subscribe"
                                                                        .tr,
                                                                    style: Theme.of(
                                                                            context)
                                                                        .textTheme
                                                                        .headlineSmall!
                                                                        .copyWith(
                                                                            fontWeight:
                                                                                FontWeight.normal),
                                                                  ),
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ))
                                              .toList(),
                                        ),
                                      ),
                                    ],
                                  ))
                              .toList(),
                        ),
                      );
              }),
        ));
  }
}
