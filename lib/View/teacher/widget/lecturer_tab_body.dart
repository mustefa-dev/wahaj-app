import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/CoursesController.dart';
import 'package:wahaj/View/lecturer/lecturerPage.dart';
import 'package:wahaj/View/widget/custom/noData.dart';
import 'package:wahaj/View/widget/custom/record.dart';

class LecturerExpandedTabBody extends StatelessWidget {
  final bool subscribed;
  const LecturerExpandedTabBody({super.key, required this.subscribed});

  @override
  Widget build(BuildContext context) {
    final CoursesController coursesController = Get.find();
    final platform = Theme.of(context).platform;
    return SingleChildScrollView(
      child: coursesController.courseDetails!.subject.chapters.isEmpty
          ? const NoDataErrorException()
          : Column(children: [
              // Subject Videos sections
              ...coursesController.courseDetails!.subject.videos
                  .map((video) => Container(
                        width: MediaQuery.of(context).size.width,
                        margin: EdgeInsets.only(
                            bottom: (coursesController
                                        .courseDetails!.subject.videos
                                        .indexOf(video) !=
                                    coursesController.courseDetails!.subject
                                            .videos.length -
                                        1)
                                ? 12
                                : 0),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 16),
                        decoration: BoxDecoration(
                            color: const Color(0xFFFFD396).withOpacity(0.3),
                            border: Border.all(
                                width: 1, color: const Color(0xFFFD8A02)),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(20))),
                        child: GestureDetector(
                          onTap: () {
                            if (subscribed && video.isFree == "1") {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (builder) => LecturerPage(
                                            id: video.id,
                                            platform: platform,
                                          )));
                            }
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 35,
                                      height: 35,
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              width: 1.2,
                                              color: const Color(0xFFFD8A02))),
                                      child: SvgPicture.asset(
                                        "assets/svg/${(subscribed && video.isFree == "1" )? 'play' : 'lock'}.svg",
                                        color: const Color(0xFFFD8A02),
                                        width: 17,
                                        height: 17,
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 14,
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          if (video.descriptionEN != null &&
                                              video.descriptionAR != null)
                                            Text(
                                              Get.locale!.languageCode == "ar"
                                                  ? video.descriptionAR!
                                                  : video.descriptionEN!,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall,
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
                        ),
                      )),

              // Chapters topics section
              ...coursesController.courseDetails!.subject.chapters.map(
                  (chapter) => TabRecord(
                      checkEnable: true,
                      title: "${"chapter".tr} ${chapter.sequence}",
                      description: Get.locale!.languageCode == "ar"
                          ? chapter.nameAR
                          : chapter.nameEN,
                      children: chapter.topics.where((element) => element.videos.isNotEmpty)
                          .map((topic) => Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  // Topics videos sections
                                  Align(
                                    alignment: Get.locale!.languageCode == 'ar'
                                        ? Alignment.centerRight
                                        : Alignment.centerLeft,
                                    child: Text(
                                      Get.locale!.languageCode == "ar"
                                          ? topic.nameAR
                                          : topic.nameEN,
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall,
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 3,
                                    ),
                                  ),
                                  ...topic.videos.map((video) =>
                                      GestureDetector(
                                        onTap: () {
                                          if (subscribed && video.isFree == "1") {
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (builder) =>
                                                        LecturerPage(
                                                          id: video.id,
                                                          platform: platform,
                                                        )));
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
                                                        width: 35,
                                                        height: 35,
                                                        padding:
                                                            const EdgeInsets
                                                                .all(7),
                                                        decoration: BoxDecoration(
                                                            shape:
                                                                BoxShape.circle,
                                                            border: Border.all(
                                                                width: 1.2,
                                                                color: Theme.of(
                                                                        context)
                                                                    .disabledColor)),
                                                        child: SvgPicture.asset(
                                                          "assets/svg/${(subscribed && video.isFree == "1" )? 'play' : 'lock'}.svg",
                                                          width: 17,
                                                          height: 17,
                                                        ),
                                                      ),
                                                      if (topic.videos
                                                              .indexOf(video) !=
                                                          (topic.videos.length -
                                                              1))
                                                        SizedBox(
                                                          width: 20,
                                                          height: 31,
                                                          child:
                                                              VerticalDivider(
                                                            width: 10,
                                                            thickness: 1,
                                                            color: Theme.of(
                                                                    context)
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
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        if (video.descriptionEN !=
                                                                null &&
                                                            video.descriptionAR !=
                                                                null)
                                                          Text(
                                                            Get.locale!.languageCode ==
                                                                    "ar"
                                                                ? video
                                                                    .descriptionAR!
                                                                : video
                                                                    .descriptionEN!,
                                                            style: Theme.of(
                                                                    context)
                                                                .textTheme
                                                                .bodySmall,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            maxLines: 3,
                                                          ),
                                                        Text(
                                                          "learnItWithMe".tr,
                                                          style:
                                                              Theme.of(context)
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
                                      )),
                                  if (chapter.topics.indexOf(topic) !=
                                      (chapter.topics.length - 1))
                                    Divider(
                                      height: 20,
                                      thickness: 0.7,
                                      color: Colors.grey.shade300,
                                    )
                                ],
                              ))
                          .toList())),
              const SizedBox(
                height: 150,
              ),
            ]),
    );
  }
}
