import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/Models/Course.dart';
import 'package:wahaj/View/home/widget/course_statistics.dart';
import 'package:wahaj/View/teacher/teacherProfile.dart';
import 'package:wahaj/View/widget/custom/image.dart';

class TeacherInformationWidget extends StatelessWidget {
  final Course item;
  const TeacherInformationWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final StudentsController studentsController = Get.find();
;    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (builder) =>
                    TeacherProfile(id: item.id)));
      },
      child: Container(
        width: 247,
        margin: EdgeInsets.only(left: Get.locale!.languageCode == 'en' ? 16 : 0, right: Get.locale!.languageCode == 'ar' ? 16 : 0),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            border: Border.all(
                width: 1,
                color: Theme.of(context).brightness == Brightness.light ? const Color(
                    0xFFF4F4F4) : Colors.grey.shade700 )),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 8, vertical: 8),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.center,
                mainAxisAlignment:
                MainAxisAlignment.center,
                children: [
                  // Teacher image
                  ImageWidget(
                    width: 235.603,
                    height: 157.029,
                    radius: 30,
                    image: item.teacherImage!,
                  ),

                  // Teacher information
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 10.0, bottom: 12),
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
                  if(!studentsController.subscribed(item.id)) GestureDetector(
                    onTap: () {
                      Navigator.of(context, rootNavigator: true).pushNamed("/subscriptions");
                    },
                    child: Container(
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
                    ),
                  ) else const SizedBox(height: 12,)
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
    );
  }
}
