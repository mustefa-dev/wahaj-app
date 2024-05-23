import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/CoursesController.dart';
import 'package:wahaj/View/home/widget/course_statistics.dart';

class TeacherWidget extends StatefulWidget {
  const TeacherWidget({super.key});

  @override
  State<TeacherWidget> createState() => _TeacherWidgetState();
}

class _TeacherWidgetState extends State<TeacherWidget> {
  final CoursesController coursesController = Get.find();
  Future? _courseFuture;

  getTopRatedCourses() async => await coursesController.topRatedCoursesList();

  @override
  void initState() {
    _courseFuture = getTopRatedCourses();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: _courseFuture,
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

          return coursesController.courses.isEmpty
              ? Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Text(
                    "noInformationAddedYet".tr,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                )
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "ourTeacher".tr,
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context, rootNavigator: true)
                                  .pushNamed(
                                "/ourTeachersScreen",
                              );
                            },
                            child: Row(
                              children: [
                                Text(
                                  "viewAll".tr,
                                  style:
                                      Theme.of(context).textTheme.headlineSmall,
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                Transform.flip(
                                  flipX: (Get.locale!.languageCode == "en"),
                                  child:
                                      SvgPicture.asset("assets/svg/arrow.svg"),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: coursesController.courses
                            .map((item) => GestureDetector(
                                  onTap: () {
                                    Navigator.of(context, rootNavigator: true)
                                        .pushNamed("/teacher",
                                            arguments: {'id': item.id});
                                  },
                                  child: Container(
                                    width: 247,
                                    margin: const EdgeInsets.only(left: 16),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(32),
                                        border: Border.all(
                                            width: 1,
                                            color: const Color(0xFFF4F4F4))),
                                    child: Stack(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 8),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              // Teacher image
                                              Container(
                                                  width: 235.603,
                                                  height: 157.029,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            32),
                                                    image: (item.teacherImage !=
                                                            null)
                                                        ? DecorationImage(
                                                            image: NetworkImage(item
                                                                .teacherImage!),
                                                            alignment: Alignment
                                                                .center,
                                                            fit: BoxFit.fill)
                                                        : null,
                                                  ),
                                                  child: const SizedBox()),

                                              // Teacher information
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 8.0, bottom: 18),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                              "lectureTeacher"
                                                                  .tr,
                                                              style: Theme.of(
                                                                      context)
                                                                  .textTheme
                                                                  .bodySmall!
                                                                  .copyWith(
                                                                      fontSize:
                                                                          11)),
                                                          if (item.teacherName !=
                                                              null)
                                                            Text(
                                                                item
                                                                    .teacherName!,
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .displaySmall!
                                                                    .copyWith(
                                                                        fontSize:
                                                                            11))
                                                        ],
                                                      ),
                                                    ),
                                                    Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 4,
                                                          horizontal: 8),
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(32),
                                                          color: const Color
                                                              .fromRGBO(253,
                                                              138, 2, 0.08)),
                                                      child: Text(
                                                        Get.locale!.languageCode ==
                                                                "ar"
                                                            ? item.subjectNameAR
                                                            : item
                                                                .subjectNameEN,
                                                        textAlign:
                                                            TextAlign.center,
                                                        maxLines: 2,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .bodyLarge!
                                                            .copyWith(
                                                                fontSize: 10),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),

                                              // Lecture information
                                              CourseStatistics(
                                                favoriteCount:
                                                    item.favoriteCount,
                                                duration: item.duration,
                                                lastUpdateDate:
                                                    item.lastUpdateDate,
                                              ),

                                              // Subscribe Button
                                              Container(
                                                alignment: Alignment.center,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 8,
                                                        vertical: 6),
                                                margin:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 16),
                                                decoration: BoxDecoration(
                                                    color: Theme.of(context)
                                                        .primaryColor
                                                        .withOpacity(0.05),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            18),
                                                    border: Border.all(
                                                        width: 1,
                                                        color: Theme.of(context)
                                                            .primaryColor)),
                                                child: Text(
                                                  "subscribe".tr,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .headlineSmall!
                                                      .copyWith(
                                                          fontWeight: FontWeight
                                                              .normal),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),

                                        // Highest rate container
                                        Positioned(
                                          top: 0,
                                          left: 0,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 16),
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                    width: 1,
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .onError),
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .onError,
                                                borderRadius:
                                                    const BorderRadius.only(
                                                        topLeft:
                                                            Radius.circular(32),
                                                        bottomRight:
                                                            Radius.circular(
                                                                32))),
                                            child: Text(
                                              "higherRate".tr,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelLarge!
                                                  .copyWith(fontSize: 10),
                                            ),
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
                );
        });
  }
}
