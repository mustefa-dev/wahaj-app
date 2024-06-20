import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/CoursesController.dart';
import 'package:wahaj/View/lecturer/lecturerPage.dart';
import 'package:wahaj/View/widget/custom/noData.dart';
import 'package:wahaj/View/widget/custom/record.dart';

class LecturerExpandedTabBody extends StatelessWidget {
  const LecturerExpandedTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    final CoursesController coursesController = Get.find();
    final platform = Theme.of(context).platform;
    return SingleChildScrollView(
      child: coursesController.courseDetails!.subject.chapters.isEmpty
          ? const NoDataErrorException()
          : Column(
              children: coursesController.courseDetails!.subject.chapters
                  .map((chapter) => TabRecord(
                      title: "${"chapter".tr} ${chapter.sequence}",
                      description: Get.locale!.languageCode == "ar"
                          ? chapter.nameAR
                          : chapter.nameEN,
                      children: chapter.topics
                          .map((topic) => GestureDetector(
                                onTap: () {
                                  if(topic.videos.isNotEmpty && topic.videos[0].isFree == "1") {
                                    Navigator.push(context, MaterialPageRoute(builder: (builder) => LecturerPage(id:  topic.videos[0].id, platform: platform,)));
                                  }
                                },
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Column(
                                            children: [
                                              Container(
                                                width: 30,
                                                height: 30,
                                                padding: const EdgeInsets.all(7),
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    border: Border.all(
                                                        width: 1.2,
                                                        color: Theme.of(context)
                                                            .disabledColor)),
                                                child: SvgPicture.asset(
                                                  "assets/svg/${topic.videos.isNotEmpty && topic.videos[0].isFree == "0" ? 'lock' : 'play'}.svg",
                                                  width: 17,
                                                  height: 17,
                                                ),
                                              ),
                                              if (chapter.topics.indexOf(topic) !=
                                                  (chapter.topics.length - 1))
                                                SizedBox(
                                                  width: 20,
                                                  height: 31,
                                                  child: VerticalDivider(
                                                    width: 10,
                                                    thickness: 1,
                                                    color: Theme.of(context)
                                                        .disabledColor,
                                                  ),
                                                )
                                            ],
                                          ),
                                          const SizedBox(
                                            width: 14,
                                          ),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  Get.locale!.languageCode == "ar"
                                                      ? topic.nameAR
                                                      : topic.nameEN,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .displaySmall,
                                                  overflow: TextOverflow.ellipsis,
                                                  maxLines: 3,
                                                ),
                                                Text(
                                                  "learnItWithMe".tr,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodySmall,
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ))
                          .toList()))
                  .toList()),
    );
  }
}
